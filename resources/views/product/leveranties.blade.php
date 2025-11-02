<!doctype html>
<html lang="nl">
<head>
  <meta charset="utf-8">
  <title>Levering Informatie</title>
  <style>
    body{font-family:system-ui,Segoe UI,Roboto,Arial,sans-serif;margin:2rem;}
    table{border-collapse:collapse;width:100%;max-width:1100px}
    th,td{border:1px solid #ddd;padding:.7rem;text-align:left}
    th{background:#f5f5f5}
    .labels{margin-bottom:.6rem;color:#333}
  </style>
</head>
<body>
  <h2>Levering Informatie</h2>

  <div class="labels">
    <strong>Naam leverancier</strong> |
    <strong>Contactpersoon leverancier</strong> |
    <strong>Leveranciernummer</strong> |
    <strong>Mobiel</strong>
  </div>

  <p>
    Product: <strong>{{ $product->Naam }}</strong> — Barcode: <strong>{{ $product->Barcode }}</strong>
  </p>

  <table>
    <thead>
      <tr>
        <th>Datum levering</th>
        <th>Aantal</th>
        <th>Eerstvolgende levering</th>
        <th>Leverancier</th>
        <th>Contactpersoon</th>
        <th>Lev.nr</th>
        <th>Mobiel</th>
      </tr>
    </thead>
    <tbody>
      @foreach($leveranties as $l)
        <tr>
          <td>{{ \Carbon\Carbon::parse($l->DatumLevering)->format('d-m-Y') }}</td>
          <td>{{ $l->Aantal }}</td>
          <td>{{ $l->DatumEerstVolgendeLevering ? \Carbon\Carbon::parse($l->DatumEerstVolgendeLevering)->format('d-m-Y') : '-' }}</td>
          <td>{{ $l->LeverancierNaam }}</td>
          <td>{{ $l->ContactPersoon }}</td>
          <td>{{ $l->LeverancierNummer }}</td>
          <td>{{ $l->Mobiel }}</td>
        </tr>
      @endforeach
    </tbody>
  </table>

  <p style="margin-top:1rem;"><a href="{{ route('product.index') }}">← Terug naar overzicht</a></p>
</body>
</html>
