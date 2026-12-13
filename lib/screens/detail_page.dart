import 'package:flutter/material.dart';
import 'package:uas_mobile_lanjut/widgets/highlight_text.dart';
import 'package:uas_mobile_lanjut/widgets/primary_button.dart';

class DetailPage extends StatelessWidget {
  const DetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(builder: (context, constraints) {
          return SingleChildScrollView(
            child: ConstrainedBox(
              constraints: BoxConstraints(
                minHeight: constraints.maxHeight,
              ),

              child: Padding(
                padding: EdgeInsetsGeometry.symmetric(horizontal: 24.0, vertical: 18),

                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    SizedBox(
                      width: double.infinity,

                      child: Stack(
                        alignment: Alignment.center,

                        children: [
                          Align(
                            alignment: Alignment.centerLeft,
                          
                            child: PrimaryButton(
                              icon: Icons.arrow_back,
                              padding: EdgeInsets.all(6.0),
                              onPressed: () {
                                Navigator.pop(context);
                              },
                            ),
                          ),

                          HighlightText(
                            text: 'Detail',
                          ),

                          Align(
                            alignment: Alignment.centerRight,
                            
                            child: Row(
                              mainAxisSize: MainAxisSize.min,

                              children: [
                                PrimaryButton(
                                  icon: Icons.favorite_outline,
                                  padding: EdgeInsets.all(6.0),
                                  onPressed: () {},
                                ),
                              
                                SizedBox(width: 6),

                                PrimaryButton(
                                  icon: Icons.share,
                                  padding: EdgeInsets.all(6.0),
                                  onPressed: () {},
                                )
                              ],
                            )
                          ),
                        ],
                      ), 
                    ),

                    SizedBox(height: 16.0),

                    Container(
                      height: 270,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(18.0),
                        color: Theme.of(context).colorScheme.surfaceContainerHighest,
                        border: Border.all(
                          color: Theme.of(context).colorScheme.onSurface,
                          width: 2.0,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Theme.of(context).colorScheme.onSurface,
                            offset: const Offset(3, 5),
                          ),
                        ],
                      ),

                        

                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(16.0),
                        child: Image.asset(
                          '',
                          fit: BoxFit.cover,
                          height: double.infinity,
                          width: double.infinity,
                        ),
                      ),
                    ),

                    SizedBox(height: 16.0),

                    Text(
                      'LAPTOP ASUS ROG STRIX G15',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontSize: 20,
                        fontWeight: FontWeight.w900,
                      ),
                    ),

                    SizedBox(height: 8.0),

                    Row(
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,

                          children: [
                            Icon(
                              Icons.star,
                              color: Colors.yellow,
                              size: 16,
                            ),

                            SizedBox(width: 4.0),

                            Text(
                              '4.5',
                              style: Theme.of(context).textTheme.labelLarge,
                            ),

                            SizedBox(width: 8.0),

                            Text(
                              '(200 Ulasan)',
                              style: Theme.of(context).textTheme.bodySmall,
                            )
                          ],
                        ),

                        SizedBox(
                          width: 16.0,
                          height: 16.0,
                          child: VerticalDivider(
                            color: const Color.fromARGB(58, 0, 0, 0),
                            thickness: 2,
                          ),
                        ),

                        Text(
                          'Stok: 100',
                          style: Theme.of(context).textTheme.labelLarge
                        )
                      ],
                    ),

                    SizedBox(height: 16.0),

                    HighlightText(
                      text: 'Rp 15.000.000',
                      style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                        fontSize: 20,
                      ),
                      highlightHeight: 10.0,
                    ),

                    SizedBox(height: 16.0),

                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(18.0),
                        color: Theme.of(context).colorScheme.surface,
                        border: Border.all(
                          color: Theme.of(context).colorScheme.onSurface,
                          width: 2.0,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Theme.of(context).colorScheme.onSurface,
                            offset: const Offset(3, 5),
                          ),
                        ],
                      ),
                    
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Deskripsi',
                            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          SizedBox(height: 6),

                          Text(
                            'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat.',
                            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: Theme.of(context).colorScheme.onSurfaceVariant,
                              height: 1.45,
                            ),
                          )
                        ],
                      )
                    ),

                    const SizedBox(height: 18.0),

                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Spesifikasi Singkat',
                                style: Theme.of(context).textTheme.labelLarge,
                              ),
                              const SizedBox(height: 8.0),
                              Container(
                                width: double.infinity,
                                padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 10.0),
                                decoration: BoxDecoration(
                                  color: Theme.of(context).colorScheme.surface,
                                  borderRadius: BorderRadius.circular(12.0),
                                  border: Border.all(
                                    color: Theme.of(context).colorScheme.onSurface,
                                    width: 1.5,
                                  ),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text('Kategori: Elektronik', style: Theme.of(context).textTheme.bodySmall?.copyWith(color: Theme.of(context).colorScheme.onSurface, fontWeight: FontWeight.bold)),
                                    SizedBox(height: 2),
                                    Text('SKU: SKU-0001', style: Theme.of(context).textTheme.bodySmall?.copyWith(color: Theme.of(context).colorScheme.onSurface, fontWeight: FontWeight.bold)),
                                    SizedBox(height: 2),
                                    Text('Berat: 1.450 gram', style: Theme.of(context).textTheme.bodySmall?.copyWith(color: Theme.of(context).colorScheme.onSurface, fontWeight: FontWeight.bold)),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),

                        SizedBox(width: 14.0),

                        Column(
                          children: [
                            Text('QTY', style: Theme.of(context).textTheme.labelLarge),
                            SizedBox(height: 10.0),
                            Row(
                              children: [
                                PrimaryButton(
                                  icon: Icons.remove,
                                  width: 38,
                                  height: 38,
                                  padding: EdgeInsets.zero,
                                  onPressed: () {},
                                ),
                                Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 10.0),
                                  child: Text('1', style: Theme.of(context).textTheme.labelLarge?.copyWith(fontSize: 16)),
                                ),
                                PrimaryButton(
                                  icon: Icons.add,
                                  width: 38,
                                  height: 38,
                                  padding: EdgeInsets.zero,
                                  onPressed: () {},
                                ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),

                    const SizedBox(height: 20.0),

                    Row(
                      children: [
                        Expanded(
                          flex: 6,
                          child: PrimaryButton(
                            text: 'Tambah Keranjang',
                            icon: Icons.shopping_cart_outlined,
                            isFullWidth: true,
                            backgroundColor: Theme.of(context).colorScheme.tertiary,
                            textColor: Theme.of(context).colorScheme.onTertiary,
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 14),
                            onPressed: () {},
                          ),
                        ),
                        const SizedBox(width: 12.0),
                        Expanded(
                          flex: 5,
                          child: PrimaryButton(
                            text: 'Beli Sekarang',
                            isFullWidth: true,
                            backgroundColor: Theme.of(context).colorScheme.primary,
                            textColor: Theme.of(context).colorScheme.onPrimary,
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 14),
                            onPressed: () {},
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          );
        }),
      )
    );
  }
}