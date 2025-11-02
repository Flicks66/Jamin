<?php

namespace App\Http\Controllers;

use App\Models\ProductModel;

class ProductController extends Controller
{
    private ProductModel $productModel;

    public function __construct()
    {
        $this->productModel = new ProductModel();
    }

    // Overzicht
    public function index()
    {
        $products = $this->productModel->getOverviewProducts();

        return view('product.index', [
            'title'    => 'Overzicht Magazijn Jamin',
            'products' => $products,
        ]);
    }

    // User Story 2 — Allergenen Info
    public function allergenenInfo(string $barcode)
    {
        $product = $this->productModel->getProductByBarcode($barcode);
        abort_if(!$product, 404);

        $allergenen = $this->productModel->getAllergenenByProductId($product->Id);

        if (count($allergenen) === 0) {
            // Scenario_02 — geen allergenen → melding + 4s redirect
            return view('product.allergenen-empty', compact('product'));
        }

        // Scenario_01 — succes
        return view('product.allergenen', compact('product', 'allergenen'));
    }

    // User Story 1 — Leverantie Info
    public function leverantieInfo(string $barcode)
    {
        $product = $this->productModel->getProductByBarcode($barcode);
        abort_if(!$product, 404);

        $voorraad = $this->productModel->getVoorraadByProductId($product->Id);
        $aantal = $voorraad->AantalAanwezig ?? null;

        if (is_null($aantal) || (int)$aantal <= 0) {
            // Scenario_02 — geen voorraad → vaste tekst + 4s redirect
            return view('product.leveranties-empty', [
                'product' => $product,
                'verwachte_datum' => '30-04-2023',
            ]);
        }

        // Scenario_01 — succes
        $leveranties = $this->productModel->getLeverantiesByProductId($product->Id);

        return view('product.leveranties', compact('product', 'leveranties'));
    }
}
