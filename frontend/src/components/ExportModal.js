import React, { useState } from 'react';
import { Download, FileText, Table, X, Check } from 'lucide-react';
import jsPDF from 'jspdf';
import 'jspdf-autotable';
import * as XLSX from 'xlsx';

const ExportModal = ({ horarios, carrera, anio, cuatrimestre, onClose }) => {
  const [exporting, setExporting] = useState(false);
  const [exportSuccess, setExportSuccess] = useState(false);

  const diasSemana = ['Lunes', 'Martes', 'Miércoles', 'Jueves', 'Viernes', 'Sábado'];
  const horasBase = ['07:00', '08:00', '09:00', '10:00', '11:00', '12:00', '13:00', '14:00', '15:00', '16:00', '17:00', '18:00', '19:00', '20:00', '21:00', '22:00'];

  const prepareDataForExport = () => {
    const data = [];
    
    horasBase.forEach(hora => {
      const row = { Hora: hora };
      diasSemana.forEach(dia => {
        const materia = horarios[dia]?.[hora];
        if (materia) {
          row[dia] = `${materia.materia} (${materia.codigo})\\n${materia.aula} - ${materia.profesor}\\n${materia.tipo}`;
        } else {
          row[dia] = '-';
        }
      });
      data.push(row);
    });
    
    return data;
  };

  const exportToPDF = async () => {
    setExporting(true);
    try {
      const doc = new jsPDF('landscape');
      
      // Título
      doc.setFontSize(18);
      doc.text('Sistema de Aulero Universitario', 20, 20);
      
      // Información del horario
      doc.setFontSize(12);
      doc.text(`Carrera: ${carrera}`, 20, 35);
      doc.text(`Año: ${anio}° - Cuatrimestre: ${cuatrimestre}°`, 20, 45);
      doc.text(`Fecha de exportación: ${new Date().toLocaleDateString('es-ES')}`, 20, 55);
      
      // Preparar datos para la tabla
      const tableData = [];
      horasBase.forEach(hora => {
        const row = [hora];
        diasSemana.forEach(dia => {
          const materia = horarios[dia]?.[hora];
          if (materia) {
            row.push(`${materia.materia}\\n${materia.aula}\\n${materia.profesor}`);
          } else {
            row.push('-');
          }
        });
        tableData.push(row);
      });
      
      // Crear tabla
      doc.autoTable({
        head: [['Hora', ...diasSemana]],
        body: tableData,
        startY: 65,
        styles: {
          fontSize: 8,
          cellPadding: 3,
        },
        headStyles: {
          fillColor: [59, 130, 246],
          textColor: 255,
          fontStyle: 'bold',
        },
        columnStyles: {
          0: { cellWidth: 20, halign: 'center' },
        },
        didParseCell: function(data) {
          if (data.section === 'body' && data.cell.raw !== '-' && data.column.index > 0) {
            data.cell.styles.fillColor = [239, 246, 255];
          }
        }
      });
      
      // Guardar PDF
      const fileName = `horarios_${carrera.replace(/\\s+/g, '_')}_${anio}año_${cuatrimestre}cuatrimestre.pdf`;
      doc.save(fileName);
      
      setExportSuccess(true);
      setTimeout(() => setExportSuccess(false), 3000);
    } catch (error) {
      console.error('Error al exportar PDF:', error);
      alert('Error al exportar PDF');
    } finally {
      setExporting(false);
    }
  };

  const exportToExcel = async () => {
    setExporting(true);
    try {
      const data = prepareDataForExport();
      
      // Crear workbook
      const wb = XLSX.utils.book_new();
      
      // Crear hoja principal con horarios
      const ws = XLSX.utils.json_to_sheet(data);
      
      // Configurar ancho de columnas
      const colWidths = [
        { wch: 8 }, // Hora
        ...diasSemana.map(() => ({ wch: 25 })) // Días
      ];
      ws['!cols'] = colWidths;
      
      // Agregar la hoja al workbook
      XLSX.utils.book_append_sheet(wb, ws, 'Horarios');
      
      // Crear hoja de información
      const infoData = [
        { Campo: 'Carrera', Valor: carrera },
        { Campo: 'Año', Valor: `${anio}°` },
        { Campo: 'Cuatrimestre', Valor: `${cuatrimestre}°` },
        { Campo: 'Fecha de exportación', Valor: new Date().toLocaleDateString('es-ES') },
        { Campo: 'Total de materias', Valor: new Set(Object.values(horarios).flatMap(dia => Object.values(dia).filter(Boolean).map(m => m.materia))).size },
        { Campo: 'Total de clases', Valor: Object.values(horarios).reduce((total, dia) => total + Object.values(dia).filter(Boolean).length, 0) }
      ];
      
      const wsInfo = XLSX.utils.json_to_sheet(infoData);
      wsInfo['!cols'] = [{ wch: 20 }, { wch: 30 }];
      XLSX.utils.book_append_sheet(wb, wsInfo, 'Información');
      
      // Guardar archivo
      const fileName = `horarios_${carrera.replace(/\\s+/g, '_')}_${anio}año_${cuatrimestre}cuatrimestre.xlsx`;
      XLSX.writeFile(wb, fileName);
      
      setExportSuccess(true);
      setTimeout(() => setExportSuccess(false), 3000);
    } catch (error) {
      console.error('Error al exportar Excel:', error);
      alert('Error al exportar Excel');
    } finally {
      setExporting(false);
    }
  };

  const exportToJSON = async () => {
    setExporting(true);
    try {
      const exportData = {
        metadata: {
          carrera,
          anio,
          cuatrimestre,
          fechaExportacion: new Date().toISOString(),
          totalClases: Object.values(horarios).reduce((total, dia) => total + Object.values(dia).filter(Boolean).length, 0),
          totalMaterias: new Set(Object.values(horarios).flatMap(dia => Object.values(dia).filter(Boolean).map(m => m.materia))).size
        },
        horarios
      };
      
      const dataStr = JSON.stringify(exportData, null, 2);
      const dataBlob = new Blob([dataStr], { type: 'application/json' });
      
      const link = document.createElement('a');
      link.href = URL.createObjectURL(dataBlob);
      link.download = `horarios_${carrera.replace(/\\s+/g, '_')}_${anio}año_${cuatrimestre}cuatrimestre.json`;
      link.click();
      
      setExportSuccess(true);
      setTimeout(() => setExportSuccess(false), 3000);
    } catch (error) {
      console.error('Error al exportar JSON:', error);
      alert('Error al exportar JSON');
    } finally {
      setExporting(false);
    }
  };

  return (
    <div className="fixed inset-0 bg-black bg-opacity-50 flex items-center justify-center z-50 p-4">
      <div className="bg-white dark:bg-gray-800 rounded-xl shadow-2xl w-full max-w-md">
        {/* Header */}
        <div className="p-6 border-b border-gray-200 dark:border-gray-700 flex justify-between items-center">
          <h2 className="text-xl font-semibold text-gray-900 dark:text-white flex items-center">
            <Download className="h-5 w-5 mr-2 text-primary-600" />
            Exportar Horarios
          </h2>
          <button
            onClick={onClose}
            className="p-2 hover:bg-gray-100 dark:hover:bg-gray-700 rounded-lg transition-colors"
          >
            <X className="h-5 w-5 text-gray-500" />
          </button>
        </div>

        {/* Content */}
        <div className="p-6">
          <div className="mb-4">
            <p className="text-sm text-gray-600 dark:text-gray-400">
              Exportando horarios de <span className="font-medium">{carrera}</span> - {anio}° Año - {cuatrimestre}° Cuatrimestre
            </p>
          </div>

          {exportSuccess && (
            <div className="mb-4 p-3 bg-green-50 dark:bg-green-900/20 border border-green-200 dark:border-green-800 rounded-lg flex items-center">
              <Check className="h-4 w-4 text-green-600 dark:text-green-400 mr-2" />
              <span className="text-green-700 dark:text-green-400 text-sm">
                ¡Archivo exportado exitosamente!
              </span>
            </div>
          )}

          <div className="space-y-3">
            {/* PDF Export */}
            <button
              onClick={exportToPDF}
              disabled={exporting}
              className="w-full p-4 border border-gray-200 dark:border-gray-700 rounded-lg hover:bg-gray-50 dark:hover:bg-gray-700 transition-colors flex items-center justify-between disabled:opacity-50"
            >
              <div className="flex items-center">
                <FileText className="h-8 w-8 text-red-500 mr-3" />
                <div className="text-left">
                  <div className="font-medium text-gray-900 dark:text-white">
                    Exportar como PDF
                  </div>
                  <div className="text-sm text-gray-600 dark:text-gray-400">
                    Formato ideal para imprimir
                  </div>
                </div>
              </div>
              {exporting && <div className="animate-spin rounded-full h-4 w-4 border-b-2 border-primary-600"></div>}
            </button>

            {/* Excel Export */}
            <button
              onClick={exportToExcel}
              disabled={exporting}
              className="w-full p-4 border border-gray-200 dark:border-gray-700 rounded-lg hover:bg-gray-50 dark:hover:bg-gray-700 transition-colors flex items-center justify-between disabled:opacity-50"
            >
              <div className="flex items-center">
                <Table className="h-8 w-8 text-green-500 mr-3" />
                <div className="text-left">
                  <div className="font-medium text-gray-900 dark:text-white">
                    Exportar como Excel
                  </div>
                  <div className="text-sm text-gray-600 dark:text-gray-400">
                    Para editar y analizar datos
                  </div>
                </div>
              </div>
              {exporting && <div className="animate-spin rounded-full h-4 w-4 border-b-2 border-primary-600"></div>}
            </button>

            {/* JSON Export */}
            <button
              onClick={exportToJSON}
              disabled={exporting}
              className="w-full p-4 border border-gray-200 dark:border-gray-700 rounded-lg hover:bg-gray-50 dark:hover:bg-gray-700 transition-colors flex items-center justify-between disabled:opacity-50"
            >
              <div className="flex items-center">
                <Download className="h-8 w-8 text-blue-500 mr-3" />
                <div className="text-left">
                  <div className="font-medium text-gray-900 dark:text-white">
                    Exportar como JSON
                  </div>
                  <div className="text-sm text-gray-600 dark:text-gray-400">
                    Para desarrolladores
                  </div>
                </div>
              </div>
              {exporting && <div className="animate-spin rounded-full h-4 w-4 border-b-2 border-primary-600"></div>}
            </button>
          </div>
        </div>

        {/* Footer */}
        <div className="p-6 border-t border-gray-200 dark:border-gray-700">
          <button
            onClick={onClose}
            className="w-full btn-secondary"
          >
            Cerrar
          </button>
        </div>
      </div>
    </div>
  );
};

export default ExportModal;