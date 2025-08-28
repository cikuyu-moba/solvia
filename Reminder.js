<script>

    function exportExcel() {
      const table = document.getElementById("tabelPenilaian");
      const wb = XLSX.utils.table_to_book(table, { sheet: "Penilaian Kinerja" });
      XLSX.writeFile(wb, "penilaian-kinerja.xlsx");
    }

    // Import data Excel ke tabel
    document.getElementById("inputExcel").addEventListener("change", function (e) {
      const file = e.target.files[0];
      const reader = new FileReader();

      reader.onload = function (e) {
        const data = new Uint8Array(e.target.result);
        const workbook = XLSX.read(data, { type: "array" });

        const sheetName = workbook.SheetNames[0];
        const sheet = workbook.Sheets[sheetName];
        const jsonData = XLSX.utils.sheet_to_json(sheet, { header: 1 });

        const tbody = document.querySelector("#tabelPenilaian tbody");
        tbody.innerHTML = ""; 

        jsonData.slice(1).forEach(row => {
          if (row.length === 0) return; 
          const tr = document.createElement("tr");
          row.forEach(cell => {
            const td = document.createElement("td");
            td.textContent = cell ?? "";
            tr.appendChild(td);
          });
          tbody.appendChild(tr);
        });
      };

      reader.readAsArrayBuffer(file);
    });
  </script>