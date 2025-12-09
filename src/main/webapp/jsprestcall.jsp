<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<html>
<head>
    <title>REST Add Calculator</title>

    <script>
        async function callRestAdd() {
            const a = document.getElementById("n1").value;
            const b = document.getElementById("n2").value;

            const url = "http://localhost:9081/CalculatorREST/api/hello/add/" + a + "/" + b;

            try {
                const response = await fetch(url);
                const result = await response.text(); // REST renvoie du text/plain

                document.getElementById("result").innerText = "Résultat = " + result;
            }
            catch (e) {
                document.getElementById("result").innerText = "Erreur lors de l'appel REST";
            }
        }
    </script>
</head>

<body>

<h2>REST Calculator (Add)</h2>

<label>Nombre 1 :</label>
<input type="number" id="n1" value="0"><br><br>

<label>Nombre 2 :</label>
<input type="number" id="n2" value="0"><br><br>

<button onclick="callRestAdd()">Calculer</button>

<h3 id="result"></h3>

</body>
</html>
