import 'dart:convert';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class CountryInfo extends StatefulWidget {
  const CountryInfo({super.key});

  @override
  State<CountryInfo> createState() => _CountryInfoState();
}

class _CountryInfoState extends State<CountryInfo> {
  final TextEditingController _countryController = TextEditingController();

  bool _isLoading = false;

  String? _errorMessage;

  Map<String, dynamic>? _countryData;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Search Country',
            style: TextStyle(fontSize: 20.0, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 12),

          TextField(
            controller: _countryController,
            decoration: InputDecoration(
              labelText: 'Country Name',
              border: OutlineInputBorder(),
              prefixIcon: Icon(Icons.public),
            ),
          ),

          SizedBox(height: 12),

          SizedBox(
            width: double.infinity,
            height: 45,
            child: ElevatedButton(
              onPressed: _searchCountry,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.purple,
                foregroundColor: Colors.white,
              ),
              child: Text('Search'),
            ),
          ),

          SizedBox(height: 12),

          if (_isLoading) Center(child: CircularProgressIndicator()),

          if (_errorMessage != null)
            Text(
              _errorMessage!,
              style: TextStyle(color: Colors.red, fontSize: 16),
            ),

          if (_countryData != null) _buildCountryResult(),
        ],
      ),
    );
  }

//In Dart, a Future represents a value that will be available later.
  Future<void> _searchCountry() async {

    // Get the value typed by the user
    final countryName = _countryController.text.trim();

    log("Country Name is: $countryName");

    //validate input
    if (countryName.isEmpty) {
      setState(() {
        _errorMessage = 'Please enter a Country Name';
        _countryData = null;
      });
      return;
    }

    //Reset state and show the spinner
    setState(() {
      _isLoading = true;
      _errorMessage = null;
      _countryData = null;
    });

    try {
      // Build the API URL
      final url = Uri.parse('https://restcountries.com/v3.1/name/$countryName');

      // Make HTTP GET request
      final response = await http.get(url);
      log(response.body.toString());

      if (response.statusCode == 200) {
        final List data = json.decode(response.body);

        if (data.isEmpty) {
          setState(() {
            _errorMessage = 'Country Not Found';
          });
        } else {
          setState(() {
            _countryData = data[0];
          });
        }
      } else if (response.statusCode == 404) {
        setState(() {
          _errorMessage = 'Country Not Found';
        });
      } else {
        setState(() {
          _errorMessage = 'Country Data Not Available';
        });
      }
    } catch (e) {
      setState(() {
        _errorMessage = 'Country data not available';
      });
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  Widget _buildCountryResult() {

    // Extract values from JSON response
    final name = _countryData!['name']['common'];
    final capital = (_countryData!['capital'] as List?)?.first ?? 'N/A';
    final population = _countryData!['population'];

    final continent = (_countryData!['continents'] as List).first;

    final currenciesMap = _countryData!['currencies'] as Map;
    final currency = currenciesMap.values.first['name'];

    final languagesMap = _countryData!['languages'] as Map;
    final languages = languagesMap.values.join(', ');

    final flagUrl = _countryData!['flags']['png'];

    return Card(
      elevation: 3,
      margin: EdgeInsets.only(top: 16),
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // Country flag
            Center(child: Image.network(flagUrl, width: 120)),
            SizedBox(height: 12),

            //country details
            Text('Name: $name'),
            Text('Capital: $capital'),
            Text('Continet: $continent'),
            Text('Polulation: $population'),
            Text('Currency: $currency'),
            Text('Languages: $languages'),
          ],
        ),
      ),
    );
  }
}
