<html>

<head>
	<title>Formularz</title>
	<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
</head>

<body>
	
	<center>
		<h3>Formularz</h3>
	
		<?
			if (isset($_POST['imie']))	// jest ustawione pole imie w post
			{
				$mysqli = mysqli_connect("localhost", "root", "", "osoby"); 	//połącz
		
				mysqli_set_charset($mysqli, 'utf8');		//wybór kodowania znaków
		
				$imie = $_POST['imie'];		//odczytanie zmiennych z tablicy post (formularza)
				$nazwisko = $_POST['nazwisko'];
				$plec = $_POST['plec'];
				$miasto = $_POST['miasto'];
				$wyksztalcenie = $_POST['wyksztalcenie'];
		
				$sql = "INSERT INTO osoby (imie, nazwisko, plec, miasto, wyksztalcenie) VALUES ('$imie', '$nazwisko', '$plec', '$miasto', '$wyksztalcenie')";	// skonstruowanie instrukcji sql
				$pyt = mysqli_query($mysqli, $sql) or die("Wstawianie nie powiodło się");		// wykonanie instrukcji sql -  zapisuje dane do bazy albo wyświetla tekst, że się nie udało i kończy wykonywanie skryptu
		
				echo "Zapisano osobę: $imie $nazwisko.<br>";	//jeżeli nie było problemów z zapisem to wyświetla stosowny komunikat
				
				mysqli_close($mysqli);
			}
		?>
	</center>
	
	<form action="index1.php" method="post">	
		
		<table cellpadding="5" cellspacing="0" align="center">
	    <tr> 
			<td align="right">Imię:</td>
			<td><input type="text" name="imie"></td>
    	</tr>
	    <tr> 
			<td align="right">Nazwisko:</td>
			<td><input type="text" name="nazwisko"></td>
	    </tr>
	    <tr> 
			<td align="right">Płeć:</td>
			<td>
				<p> 
				<label> 
					<input type="radio" name="plec" value="k">
					kobieta</label>
					<br>
				<label> 
					<input type="radio" name="plec" value="m">
					mężczyzna</label>
					<br>
				</p>
			</td>
    	</tr>
		<tr> 
			<td align="right">Miasto:</td>
			<td><input type="text" name="miasto"></td>
		</tr>
		<tr> 
			<td align="right">Wykształcenie:</td>
			<td>
				<select name="wyksztalcenie">
					<option value="podstawowe">Podstawowe</option>
					<option value="średnie">Średnie</option>
					<option value="licencjat">Licencjat</option>
					<option value="wyższe">Wyższe</option>
				</select>
			</td>
		</tr>
		</table>
  
		<center>
			<br>
			<input type="submit" value="Zapisz">
		</center>
		
	</form>
	
</body>
</html>