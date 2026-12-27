/**
 * Dataset simulato per la verifica
 * dell'esportazione Excel - Issue #120.
 */

export const excelTestData = {
    columns: [
        { title: "ID", field: "id" },
        { title: "Canale", field: "canale" },
        { title: "Anno", field: "anno" },
        { title: "Fatturato (€)", field: "fatturato" },
        { title: "Data", field: "data" }
    ],

    rows: Array.from({ length: 25 }, (_, i) => ({
        id: i + 1,

        canale: [
            "Online",
            "Negozio",
            "Diretto",
            "E-commerce",
            "Città & Servizi"
        ][i % 5],

        anno: 2023 + (i % 3),

        fatturato: i === 4
            ? null
            : i === 8
                ? -150.50
                : i === 12
                    ? 0
                    : (i + 1) * 125.75,

        data: `${2023 + (i % 3)}-12-${String(i + 1).padStart(2, "0")}`
    }))
};