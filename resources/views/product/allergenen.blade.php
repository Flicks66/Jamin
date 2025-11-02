<!doctype html>
<html lang="nl">
<head>
  <meta charset="utf-8">
  <title>Overzicht Allergenen</title>
  <style>
    body{font-family:system-ui,Segoe UI,Roboto,Arial,sans-serif;margin:2rem;}
    table{border-collapse:collapse;width:100%;max-width:900px}
    th,td{border:1px solid #ddd;padding:.7rem;text-align:left}
    th{background:#f5f5f5}
  </style>
</head>
<body>
  <h2>Overzicht Allergenen</h2>

  <div style="margin:.5rem 0 1rem;">
    <strong>Naam Product:</strong> {{ $product->Naam }} &nbsp; | &nbsp;
    <strong>Barcode:</strong> {{ $product->Barcode }}
  </div>

  <table>
    <thead>
      <tr><th>Naam</th><th>Omschrijving</th></tr>
    </thead>
    <tbody>
      @foreach($allergenen as $a)
        <tr>
          <td>{{ $a->Naam }}</td>
          <td>{{ $a->Omschrijving }}</td>
        </tr>
      @endforeach
    </tbody>
  </table>

  <p style="margin-top:1rem;"><a href="{{ route('product.index') }}">← Terug naar overzicht</a></p>
</body>
</html>
