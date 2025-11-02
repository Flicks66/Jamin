<!doctype html>
<html lang="nl">
<head>
  <meta charset="utf-8">
  <title>Levering Informatie</title>
  <meta http-equiv="refresh" content="4;url={{ route('product.index') }}">
  <style>
    body{font-family:system-ui,Segoe UI,Roboto,Arial,sans-serif;margin:2rem;}
    table{border-collapse:collapse;width:100%;max-width:900px}
    td{border:1px solid #ddd;padding:.9rem;}
  </style>
</head>
<body>
  <h2>Levering Informatie</h2>

  <p>Product: <strong>{{ $product->Naam }}</strong> — Barcode: <strong>{{ $product->Barcode }}</strong></p>

  <table>
    <tbody>
      <tr>
        <td>Er is van dit product op dit moment geen voorraad aanwezig, de verwachte eerstvolgende levering is: {{ $verwachte_datum }}</td>
      </tr>
    </tbody>
  </table>
</body>
</html>
