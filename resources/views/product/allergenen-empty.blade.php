<!doctype html>
<html lang="nl">
<head>
  <meta charset="utf-8">
  <title>Overzicht Allergenen</title>
  <meta http-equiv="refresh" content="4;url={{ route('product.index') }}">
  <style>
    body{font-family:system-ui,Segoe UI,Roboto,Arial,sans-serif;margin:2rem;}
    table{border-collapse:collapse;width:100%;max-width:900px}
    td{border:1px solid #ddd;padding:.9rem;}
  </style>
</head>
<body>
  <h2>Overzicht Allergenen</h2>

  <div style="margin:.5rem 0 1rem;">
    <strong>Naam Product:</strong> {{ $product->Naam }} &nbsp; | &nbsp;
    <strong>Barcode:</strong> {{ $product->Barcode }}
  </div>

  <table>
    <tbody>
      <tr>
        <td>In dit product zitten geen stoffen die een allergische reactie kunnen veroorzaken</td>
      </tr>
    </tbody>
  </table>
</body>
</html>
