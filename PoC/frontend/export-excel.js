/**
 * Esportazione Excel dei widget tabellari.
 * Issue #120 - SmartDashboard
 */

/**
 * Normalizza i valori prima dell'esportazione.
 * Mantiene i tipi numerici e converte i valori
 * nulli o non definiti in celle vuote.
 */
/**
 * Normalizza i valori prima dell'esportazione.
 * Gestisce valori nulli e date in formato ISO.
 */
function normalizeExcelValue(value) {
    if (value === null || value === undefined) {
        return null;
    }

    if (
        typeof value === "string" &&
        /^\d{4}-\d{2}-\d{2}$/.test(value)
    ) {
        const [year, month, day] = value.split("-").map(Number);

        const date = new Date(year, month - 1, day);

        if (
            date.getFullYear() === year &&
            date.getMonth() === month - 1 &&
            date.getDate() === day
        ) {
            return date;
        }
    }

    return value;
}
/**
 * Calcola la larghezza delle colonne
 * in funzione del contenuto delle celle.
 */
function calculateColumnWidths(data) {
    return data[0].map((_, columnIndex) => {
        let maxLength = 0;

        for (const row of data) {
            const value = row[columnIndex];
            const length = String(value ?? "").length;

            maxLength = Math.max(maxLength, length);
        }

        return {
            wch: Math.min(Math.max(maxLength + 3, 12), 60)
        };
    });
}

/**
 * Genera e scarica un file XLSX tramite SheetJS.
 */
export function exportToExcel(
    headers,
    rows,
    filename,
    sheetName = "Dati"
) {
    if (!window.XLSX) {
        throw new Error("Libreria SheetJS non disponibile.");
    }

    if (!headers.length) {
        throw new Error("Nessuna colonna da esportare.");
    }

    const data = [
        headers,
        ...rows.map(row => row.map(normalizeExcelValue))
    ];

    const worksheet = window.XLSX.utils.aoa_to_sheet(data, {
    cellDates: true,
    dateNF: "dd/mm/yyyy"
    });

    worksheet["!cols"] = calculateColumnWidths(data);

    const workbook = window.XLSX.utils.book_new();

    window.XLSX.utils.book_append_sheet(
        workbook,
        worksheet,
        sheetName
    );

    window.XLSX.writeFile(workbook, filename);
}

/**
 * Esporta i dati attivi di una tabella Tabulator,
 * rispettando filtri, ordinamento e colonne visibili.
 */
export function exportTabulatorExcel(table) {
    if (!table) {
        throw new Error("Tabella Tabulator non disponibile.");
    }

    const columns = table.getColumns().filter(column =>
        column.isVisible() && column.getField()
    );

    const headers = columns.map(column =>
        column.getDefinition().title
    );

    const activeRows = table.getRows("active");

    const rows = activeRows.map(row =>
        columns.map(column =>
            row.getCell(column.getField()).getValue()
        )
    );

    exportToExcel(
        headers,
        rows,
        "tabella-pivot.xlsx",
        "Pivot"
    );
}

/**
 * Esporta in formato XLSX i dati di Simple Table.
 * L'esportazione comprende l'intero risultato filtrato,
 * indipendentemente dalla pagina corrente.
 */
export function exportSimpleTableExcel(table) {
    if (!table || typeof table.getAPI !== "function") {
        throw new Error("Simple Table non disponibile.");
    }

    const api = table.getAPI();

    const columns = api.getHeaders().filter(column =>
        column.accessor &&
        column.hidden !== true &&
        column.visible !== false
    );

    if (columns.length === 0) {
        throw new Error("Nessuna colonna disponibile.");
    }

    const headers = columns.map(column =>
        column.label ?? column.accessor
    );

    const filteredRows = api.getAllRows();

    if (filteredRows.length === 0) {
        throw new Error("Nessun dato da esportare.");
    }

    const rows = filteredRows.map(item =>
        columns.map(column =>
            item.row[column.accessor]
        )
    );

    exportToExcel(
        headers,
        rows,
        "tabella-semplice.xlsx",
        "Dati"
    );
}