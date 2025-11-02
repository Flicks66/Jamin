<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Support\Facades\DB;

class ProductModel extends Model
{
    // Overzicht (gesorteerd op barcode)
   public function getOverviewProducts()
    {
    return DB::select("
        SELECT p.Id, p.Naam, p.Barcode,
               m.VerpakkingsEenheid AS VerpakkingsEenheid,
               m.AantalAanwezig
        FROM Product p
        LEFT JOIN Magazijn m ON m.ProductId = p.Id
        ORDER BY p.Barcode ASC
    ");
    }


    public function getProductByBarcode(string $barcode)
    {
        return DB::selectOne("
            SELECT p.Id, p.Naam, p.Barcode
            FROM Product p
            WHERE p.Barcode = ?
        ", [$barcode]);
    }

    public function getVoorraadByProductId(int $productId)
    {
        return DB::selectOne("
            SELECT AantalAanwezig
            FROM Magazijn
            WHERE ProductId = ?
        ", [$productId]);
    }

    // Allergenen (Naam oplopend)
    public function getAllergenenByProductId(int $productId)
    {
        return DB::select("
            SELECT a.Naam, a.Omschrijving
            FROM ProductPerAllergeen ppa
            JOIN Allergeen a ON a.Id = ppa.AllergeenId
            WHERE ppa.ProductId = ?
            ORDER BY a.Naam ASC
        ", [$productId]);
    }

    // Leveranties + leverancier info (DatumLevering oplopend)
    public function getLeverantiesByProductId(int $productId)
    {
        return DB::select("
            SELECT ppl.DatumLevering,
                   ppl.Aantal,
                   ppl.DatumEerstVolgendeLevering,
                   l.Naam AS LeverancierNaam,
                   l.ContactPersoon,
                   l.LeverancierNummer,
                   l.Mobiel
            FROM ProductPerLeverancier ppl
            JOIN Leverancier l ON l.Id = ppl.LeverancierId
            WHERE ppl.ProductId = ?
            ORDER BY ppl.DatumLevering ASC
        ", [$productId]);
    }
}
