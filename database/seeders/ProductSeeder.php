<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use App\Models\KategoriProduk;
use App\Models\Produk;
use App\Models\User;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Facades\DB;

class ProductSeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {
        // Ensure seller exists
        $seller = User::firstOrCreate(
            ['email' => 'seller@test.com'],
            [
                'name' => 'Test Seller',
                'password' => Hash::make('password123'),
                'role' => 'seller',
            ]
        );

        // Define Categories
        $categories = [
            'Living Room' => 'Kenyamanan maksimal untuk ruang keluarga Anda',
            'Dining Room' => 'Set meja makan dan kursi elegan',
            'Bedroom' => 'Tempat tidur dan lemari pakaian modern',
            'Office' => 'Meja dan kursi kerja ergonomis'
        ];

        $catIds = [];
        foreach ($categories as $name => $desc) {
            $cat = KategoriProduk::firstOrCreate(
                ['nama' => $name],
                ['deskripsi' => $desc]
            );
            $catIds[$name] = $cat->id;
        }

        // 10 Products Data
        $products = [
            [
                'nama' => 'Sofa Chesterfield Klasik',
                'deskripsi' => 'Sofa kulit asli bergaya klasik dengan detail kancing dalam. Cocok untuk ruang tamu mewah.',
                'sku' => 'SOFA-001',
                'harga' => 8500000,
                'stok' => 5,
                'berat_gram' => 65000,
                'dimensi' => '220x90x80 cm',
                'kategori' => 'Living Room'
            ],
            [
                'nama' => 'Meja Makan Jati 6 Kursi',
                'deskripsi' => 'Set meja makan dari kayu jati solid, tahan lama dan anti rayap. Termasuk 6 kursi.',
                'sku' => 'MEJA-002',
                'harga' => 4200000,
                'stok' => 3,
                'berat_gram' => 85000,
                'dimensi' => '180x100x75 cm',
                'kategori' => 'Dining Room'
            ],
            [
                'nama' => 'Tempat Tidur King Size Minimalis',
                'deskripsi' => 'Rangka tempat tidur modern dengan headboard empuk. Tidak termasuk kasur.',
                'sku' => 'BED-003',
                'harga' => 3800000,
                'stok' => 8,
                'berat_gram' => 55000,
                'dimensi' => '200x180x100 cm',
                'kategori' => 'Bedroom'
            ],
            [
                'nama' => 'Kursi Kerja Ergonomis Mesh',
                'deskripsi' => 'Kursi kantor dengan sandaran jaring breathable dan lumbar support. Nyaman dipakai seharian.',
                'sku' => 'OFFICE-004',
                'harga' => 1200000,
                'stok' => 20,
                'berat_gram' => 12000,
                'dimensi' => '60x60x110 cm',
                'kategori' => 'Office'
            ],
            [
                'nama' => 'Lemari Pakaian 3 Pintu Cermin',
                'deskripsi' => 'Lemari pakaian luas dengan cermin full body di pintu tengah. Bahan MDF premium.',
                'sku' => 'LEMARI-005',
                'harga' => 2500000,
                'stok' => 10,
                'berat_gram' => 95000,
                'dimensi' => '150x55x200 cm',
                'kategori' => 'Bedroom'
            ],
            [
                'nama' => 'Coffee Table Kaca Tempered',
                'deskripsi' => 'Meja tamu dengan kaca tempered tebal dan kaki besi gold. Tampilan modern dan mewah.',
                'sku' => 'TABLE-006',
                'harga' => 950000,
                'stok' => 15,
                'berat_gram' => 18000,
                'dimensi' => '100x60x45 cm',
                'kategori' => 'Living Room'
            ],
            [
                'nama' => 'Rak Buku Industrial 5 tingkat',
                'deskripsi' => 'Rak serbaguna dengan rangka besi hitam dan ambalan kayu rustic.',
                'sku' => 'RAK-007',
                'harga' => 850000,
                'stok' => 12,
                'berat_gram' => 22000,
                'dimensi' => '80x35x180 cm',
                'kategori' => 'Office'
            ],
            [
                'nama' => 'Lampu Lantai Standing Arc',
                'deskripsi' => 'Lampu hias berdiri dengan tiang melengkung. Memberikan nuansa hangat di sudut ruangan.',
                'sku' => 'LAMP-008',
                'harga' => 650000,
                'stok' => 25,
                'berat_gram' => 8000,
                'dimensi' => '40x40x160 cm',
                'kategori' => 'Living Room'
            ],
            [
                'nama' => 'Meja TV Minimalis Scandinavian',
                'deskripsi' => 'Meja TV pendek dengan kaki kayu solid khas skandinavian. Banyak ruang penyimpanan.',
                'sku' => 'TV-009',
                'harga' => 1400000,
                'stok' => 6,
                'berat_gram' => 30000,
                'dimensi' => '140x40x50 cm',
                'kategori' => 'Living Room'
            ],
            [
                'nama' => 'Kursi Makan Eames Style (Set 4)',
                'deskripsi' => 'Set 4 kursi makan modern gaya Eames. Kaki kayu beech kokoh.',
                'sku' => 'CHAIR-010',
                'harga' => 1100000,
                'stok' => 10,
                'berat_gram' => 16000,
                'dimensi' => '45x50x82 cm',
                'kategori' => 'Dining Room'
            ],
        ];

        foreach ($products as $p) {
            Produk::updateOrCreate(
                ['sku' => $p['sku']],
                [
                    'penambah_id' => $seller->id,
                    'kategori_id' => $catIds[$p['kategori']],
                    'nama' => $p['nama'],
                    'deskripsi' => $p['deskripsi'],
                    'harga' => $p['harga'],
                    'stok' => $p['stok'],
                    'berat_gram' => $p['berat_gram'],
                    'dimensi' => $p['dimensi'],
                    'gambar_utama' => 'products/default.jpg', // Use the placeholder we created
                    'status' => 'aktif',
                ]
            );
        }
    }
}
