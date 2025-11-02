<!doctype html>
<html lang="nl">
<head>
  <meta charset="utf-8">
  <title>{{ $title }}</title>
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <style>
    body{font-family:system-ui,Segoe UI,Roboto,Arial,sans-serif;margin:2rem;}
    table{border-collapse:collapse;width:100%;max-width:1100px}
    th,td{border:1px solid #ddd;padding:.7rem;text-align:left}
    th{background:#f5f5f5}
    .btn{display:inline-block;padding:.45rem .7rem;border-radius:.35rem;text-decoration:none}
    .btn-red{background:#dc3545;color:#fff}
    .btn-green{background:#198754;color:#fff}
  </style>
</head>
<body>
  <h1>{{ $title }}</h1>

  <table>
    <thead>
      <tr>
        <th>Barcode</th>
        <th>Naam</th>
        <th>Verpakkings­eenheid (kg)</th>
        <th>Aantal Aanwezig</th>
        <th>Allergenen Info</th>
        <th>Leverantie Info</th>
      </tr>
    </thead>
    <tbody>
      @foreach($products as $row)
        <tr>
          <td>{{ $row->Barcode }}</td>
          <td>{{ $row->Naam }}</td>
          <td>{{ number_format((float)($row->VerpakkingsEenheid ?? 0), 1, '.', '') }}</td>
          <td>{{ $row->AantalAanwezig ?? 0 }}</td>
          <td>
            <a class="btn btn-red"
               href="{{ route('product.allergenenInfo', ['barcode' => $row->Barcode]) }}">
              Allergenen Info
            </a>
          </td>
          <td>
            <a class="btn btn-green"
               href="{{ route('product.leverantieInfo', ['barcode' => $row->Barcode]) }}">
              Leverantie Info
            </a>
          </td>
        </tr>
      @endforeach
    </tbody>
  </table>

  <p style="margin-top:1rem;">
    <a href="{{ route('home') }}">← Terug naar home</a>
  </p>
</body>
</html>
