// ignore_for_file: unused_import

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:country_icons/country_icons.dart';
import '../providers/providers.dart';
import '../models/conversion_params.dart';

class Currency {
  final String code;
  final String country;
  final String name;
  const Currency(this.code, this.country, this.name);
}

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});
  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  final TextEditingController _amountController = TextEditingController();
  String _fromCurrency = 'USD';
  String _toCurrency = 'INR';
  double? _result;
  bool _isLoading = false;

  final List<Currency> _currencies = [
    const Currency('USD', 'us', 'United States Dollar'),
    const Currency('EUR', 'eu', 'Euro'),
    const Currency('GBP', 'gb', 'British Pound'),
    const Currency('INR', 'in', 'Indian Rupee'),
    const Currency('JPY', 'jp', 'Japanese Yen'),
    const Currency('AUD', 'au', 'Australian Dollar'),
    const Currency('CAD', 'ca', 'Canadian Dollar'),
    const Currency('CHF', 'ch', 'Swiss Franc'),
    const Currency('CNY', 'cn', 'Chinese Yuan'),
    const Currency('SGD', 'sg', 'Singapore Dollar'),
    const Currency('KRW', 'kr', 'South Korean Won')
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              const Color(0xFF1E3A8A),
              const Color(0xFF3B82F6),
              const Color(0xFF1D4ED8),
            ],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(28),
            child: Column(
              children: [
                // App Title
                const Text(
                  'Currency Converter',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 36,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 1.2,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Real-time exchange rates',
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.8),
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 48),

                // Amount Input - Professional Glass Effect
                _buildAmountInput(),
                const SizedBox(height: 36),

                // Currency Exchange Section
                _buildExchangeSection(),
                const SizedBox(height: 40),

                // Convert Button - Hero Element
                _buildConvertButton(),
                const SizedBox(height: 32),

                // Result Display
                if (_result != null) _buildResultCard(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildAmountInput() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 28),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.12),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.white.withOpacity(0.2), width: 1.5),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.15),
            blurRadius: 20,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              const Icon(Icons.attach_money, color: Colors.white, size: 32),
              const SizedBox(width: 16),
              const Text(
                'Amount',
                style: TextStyle(color: Colors.white70, fontSize: 18),
              ),
            ],
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _amountController,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            style: const TextStyle(
              color: Colors.white,
              fontSize: 40,
              fontWeight: FontWeight.w700,
              height: 1.0,
            ),
            textAlign: TextAlign.center,
            decoration: InputDecoration(
              hintText: '0.00',
              hintStyle: TextStyle(
                color: Colors.white.withOpacity(0.5),
                fontSize: 28,
              ),
              border: InputBorder.none,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildExchangeSection() {
    return Column(
      children: [
        // FROM Currency
        _buildCurrencyRow('FROM', _fromCurrency, true),
        const SizedBox(height: 24),

        // Swap Button
        GestureDetector(
          onTap: _swapCurrencies,
          child: Container(
            width: 72,
            height: 72,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.15),
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white.withOpacity(0.3)),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 16,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: const Icon(Icons.swap_vert, color: Colors.white, size: 32),
          ),
        ),
        const SizedBox(height: 24),

        // TO Currency
        _buildCurrencyRow('TO', _toCurrency, false),
      ],
    );
  }

  Widget _buildCurrencyRow(String label, String selected, bool isFrom) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            color: Colors.white.withOpacity(0.8),
            fontSize: 16,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.5,
          ),
        ),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.12),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: Colors.white.withOpacity(0.2)),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 20,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: selected,
              isExpanded: true,
              style: const TextStyle(color: Colors.white, fontSize: 18),
              dropdownColor: Color(0xFF1E3A8A).withOpacity(0.95),
              icon: const Icon(Icons.keyboard_arrow_down, color: Colors.white),
              items:
                  _currencies.map((currency) {
                    return DropdownMenuItem(
                      value: currency.code,
                      child: Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Image.asset(
                              'icons/flags/png/${currency.country}.png',
                              package: 'country_icons',
                              width: 36,
                              height: 26,
                              errorBuilder:
                                  (_, __, ___) => Container(
                                    width: 36,
                                    height: 26,
                                    decoration: BoxDecoration(
                                      color: Colors.white24,
                                      borderRadius: BorderRadius.circular(6),
                                    ),
                                    child: Text(
                                      currency.code.substring(0, 2),
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 12,
                                        fontWeight: FontWeight.bold,
                                      ),
                                      textAlign: TextAlign.center,
                                    ),
                                  ),
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Text(
                              '${currency.name} (${currency.code})',
                              style: const TextStyle(fontSize: 16),
                            ),
                          ),
                        ],
                      ),
                    );
                  }).toList(),
              onChanged: (value) {
                if (value != null) {
                  setState(() {
                    if (isFrom) {
                      _fromCurrency = value;
                    } else {
                      _toCurrency = value;
                    }
                    _result = null;
                  });
                }
              },
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildConvertButton() {
    final amountText = _amountController.text.trim();
    final amount = double.tryParse(amountText);
    final canConvert = amount != null && amount > 0;

    return Container(
      width: double.infinity,
      height: 70,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors:
              canConvert
                  ? [const Color(0xFF10B981), const Color(0xFF059669)]
                  : [
                    Colors.white.withOpacity(0.2),
                    Colors.white.withOpacity(0.1),
                  ],
        ),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color:
                canConvert
                    ? const Color(0xFF10B981).withOpacity(0.4)
                    : Colors.black.withOpacity(0.2),
            blurRadius: 25,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
          ),
          padding: EdgeInsets.zero,
        ),
        onPressed: canConvert && !_isLoading ? _performConversion : null,
        child:
            _isLoading
                ? const SizedBox(
                  height: 24,
                  width: 24,
                  child: CircularProgressIndicator(
                    color: Colors.white,
                    strokeWidth: 2.5,
                  ),
                )
                : Center(
                  child: Text(
                    canConvert
                        ? 'CONVERT ${amount.toStringAsFixed(0)} $_fromCurrency → $_toCurrency'
                        : 'ENTER AMOUNT',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                      color: Colors.white,
                      letterSpacing: 1.0,
                    ),
                  ),
                ),
      ),
    );
  }

  Widget _buildResultCard() {
    final fromCurrency = _currencies.firstWhere((c) => c.code == _fromCurrency);
    final toCurrency = _currencies.firstWhere((c) => c.code == _toCurrency);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(36),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Colors.white.withOpacity(0.2),
            Colors.white.withOpacity(0.08),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: Colors.white.withOpacity(0.3), width: 2),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.25),
            blurRadius: 40,
            offset: const Offset(0, 20),
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            width: 80,
            height: 80,
            decoration: const BoxDecoration(
              color: Color(0xFF10B981),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.check_circle,
              color: Colors.white,
              size: 48,
            ),
          ),
          const SizedBox(height: 24),
          Text(
            '${_amountController.text.trim()} ${fromCurrency.code}',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.w600,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 20),
          Text(
            '${_result!.toStringAsFixed(2)} ${toCurrency.code}',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 64,
              fontWeight: FontWeight.w900,
              height: 0.9,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 12),
          Text(
            '${fromCurrency.name} → ${toCurrency.name}',
            style: TextStyle(
              color: Colors.white.withOpacity(0.9),
              fontSize: 18,
              fontWeight: FontWeight.w500,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  void _swapCurrencies() {
    setState(() {
      final temp = _fromCurrency;
      _fromCurrency = _toCurrency;
      _toCurrency = temp;
      _result = null;
    });
  }

  void _performConversion() async {
    final amountText = _amountController.text.trim();
    final amount = double.tryParse(amountText);

    if (amount == null || amount <= 0) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Please enter a valid amount > 0')),
        );
      }
      return;
    }

    setState(() => _isLoading = true);

    final params = ConversionParams(
      baseCurrency: _fromCurrency,
      targetCurrency: _toCurrency,
    );

    try {
      final rate = await ref.read(conversionProvider(params).future);
      if (mounted) {
        setState(() => _result = amount * rate);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Conversion failed: $e')));
      }
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  @override
  void dispose() {
    _amountController.dispose();
    super.dispose();
  }
}
