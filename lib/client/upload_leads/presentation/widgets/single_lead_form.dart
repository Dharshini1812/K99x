import 'package:flutter/material.dart';
import 'package:k99x/core/widgets/common_textfield.dart';

class SingleLeadForm extends StatefulWidget {
  const SingleLeadForm({super.key});

  @override
  State<SingleLeadForm> createState() => _SingleLeadFormState();
}

class _SingleLeadFormState extends State<SingleLeadForm> {
  final loanAccountController = TextEditingController();
  final customerNameController = TextEditingController();
  final contactController = TextEditingController();
  final alternateContactController = TextEditingController();
  final registrationController = TextEditingController();
  final streetController = TextEditingController();
  final instructionController = TextEditingController();

  String? selectedVehicleCategory;
  String? selectedMake;
  String? selectedModel;
  String? selectedVariant;
  String? selectedYear;
  String? selectedState;
  String? selectedCity;
  String? selectedPincode;
  String? selectedPostOffice;
  String? selectedInspectionType = 'Repo';

  final vehicleCategories = [
    'Car (4W)',
    'Two Wheeler (2W)',
    'Commercial (CV)',
    'Farm Equip (FE)',
    'Construction (CE)'
  ];

  final years = ['2026', '2025', '2024', '2023', '2022', '2021'];

  final makes = ['ASHOK LEYLAND', 'TATA', 'MARUTI', 'HYUNDAI'];
  final models = ['Model 1', 'Model 2', 'Model 3'];
  final variants = ['Variant 1', 'Variant 2', 'Variant 3'];

  final states = ['ANDHRA PRADESH', 'TAMIL NADU', 'KERALA'];
  final cities = ['Chennai', 'Coimbatore', 'Madurai'];
  final pincodes = ['600001', '600002', '600003'];
  final postOffices = ['Post Office 1', 'Post Office 2'];

  @override
  Widget build(BuildContext context) {
    final showVehicleDetails = selectedVehicleCategory != null;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _sectionTitle(Icons.person, 'CUSTOMER INFORMATION'),
            CommonTextField(
              label: 'Loan Account Number',
              hint: 'Enter Loan Account Number',
              controller: loanAccountController,
              isRequired: true,
            ),
            const SizedBox(height: 10),
            CommonTextField(
              label: 'Customer Name',
              hint: 'Enter Full Customer Name',
              controller: customerNameController,
              isRequired: true,
            ),
            const SizedBox(height: 10),
            CommonTextField(
              label: 'Contact Number',
              hint: 'Enter 10-Digit Mobile Number',
              controller: contactController,
              keyboardType: TextInputType.phone,
              isRequired: true,
            ),
            const SizedBox(height: 10),
            CommonTextField(
              label: 'Alternate Contact',
              hint: 'Enter Alternate Mobile Number',
              controller: alternateContactController,
              keyboardType: TextInputType.phone,
            ),
            _divider(),
            _sectionTitle(Icons.directions_car, 'VEHICLE INFORMATION'),
            CommonTextField(
              label: 'Registration Number',
              hint: 'ENTER VEHICLE REGISTRATION NUMBER',
              controller: registrationController,
              isRequired: true,
            ),
            const SizedBox(height: 10),
            _dropdown(
              label: 'Manufacturing Year',
              value: selectedYear,
              items: years,
              isRequired: true,
              onChanged: (value) {
                setState(() => selectedYear = value);
              },
            ),
            const SizedBox(height: 14),
            const Text(
              'Vehicle Category *',
              style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              children: vehicleCategories.map((category) {
                final isSelected = selectedVehicleCategory == category;

                return ChoiceChip(
                  label: Text(category),
                  selected: isSelected,
                  selectedColor: const Color(0xff0B4C86),
                  labelStyle: TextStyle(
                    color: isSelected ? Colors.white : const Color(0xff0B4C86),
                    fontWeight: FontWeight.w600,
                  ),
                  onSelected: (_) {
                    setState(() {
                      selectedVehicleCategory = category;
                      selectedMake = null;
                      selectedModel = null;
                      selectedVariant = null;
                    });
                  },
                );
              }).toList(),
            ),
            if (showVehicleDetails) ...[
              const SizedBox(height: 14),
              _dropdown(
                label: 'Make',
                value: selectedMake,
                items: makes,
                isRequired: true,
                onChanged: (value) {
                  setState(() {
                    selectedMake = value;
                    selectedModel = null;
                    selectedVariant = null;
                  });
                },
              ),
              const SizedBox(height: 10),
              _dropdown(
                label: 'Model',
                value: selectedModel,
                items: models,
                onChanged: (value) {
                  setState(() {
                    selectedModel = value;
                    selectedVariant = null;
                  });
                },
              ),
              const SizedBox(height: 10),
              _dropdown(
                label: 'Variant',
                value: selectedVariant,
                items: variants,
                onChanged: (value) {
                  setState(() => selectedVariant = value);
                },
              ),
            ],
            _divider(),
            _sectionTitle(Icons.location_on, 'LOCATION'),
            _dropdown(
              label: 'State',
              value: selectedState,
              items: states,
              isRequired: true,
              onChanged: (value) {
                setState(() => selectedState = value);
              },
            ),
            const SizedBox(height: 10),
            _dropdown(
              label: 'City',
              value: selectedCity,
              items: cities,
              isRequired: true,
              onChanged: (value) {
                setState(() => selectedCity = value);
              },
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                Expanded(
                  child: _dropdown(
                    label: 'Pincode',
                    value: selectedPincode,
                    items: pincodes,
                    isRequired: true,
                    onChanged: (value) {
                      setState(() => selectedPincode = value);
                    },
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _dropdown(
                    label: 'Post Office',
                    value: selectedPostOffice,
                    items: postOffices,
                    isRequired: true,
                    onChanged: (value) {
                      setState(() => selectedPostOffice = value);
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            CommonTextField(
              label: 'Street Address',
              hint: 'e.g. Plot 44',
              controller: streetController,
              isRequired: true,
            ),
            _divider(),
            _sectionTitle(Icons.assignment, 'INSPECTION DETAILS'),
            _dropdown(
              label: 'Inspection Type',
              value: selectedInspectionType,
              items: const ['Repo', 'Fresh', 'Re-Inspection'],
              onChanged: (value) {
                setState(() => selectedInspectionType = value);
              },
            ),
            const SizedBox(height: 14),
            CommonTextField(
              label: 'Special Instructions',
              hint: 'Any special notes for the valuator...',
              controller: instructionController,
              maxLines: 3,
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: _clearForm,
                    child: const Text('Clear Form'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xff16A34A),
                      foregroundColor: Colors.white,
                    ),
                    onPressed: () {},
                    child: const Text('Submit Lead'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }

  Widget _sectionTitle(IconData icon, String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14, top: 8),
      child: Row(
        children: [
          Icon(icon, size: 15, color: Color(0xff0B4C86)),
          const SizedBox(width: 6),
          Text(
            title,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: Colors.grey,
              letterSpacing: 0.6,
            ),
          ),
        ],
      ),
    );
  }

  Widget _divider() {
    return const Padding(
      padding: EdgeInsets.symmetric(vertical: 18),
      child: Divider(),
    );
  }

  Widget _dropdown({
    required String label,
    required String? value,
    required List<String> items,
    required ValueChanged<String?> onChanged,
    bool isRequired = false,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text.rich(
          TextSpan(
            text: label,
            style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
            children: [
              if (isRequired)
                const TextSpan(
                  text: ' *',
                  style: TextStyle(color: Colors.red),
                ),
            ],
          ),
        ),
        const SizedBox(height: 6),
        DropdownButtonFormField<String>(
          value: value,
          items: items
              .map(
                (item) => DropdownMenuItem(
                  value: item,
                  child: Text(item),
                ),
              )
              .toList(),
          onChanged: onChanged,
          decoration: InputDecoration(
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(6),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(6),
              borderSide: const BorderSide(color: Color(0xffD9DDE3)),
            ),
          ),
        ),
      ],
    );
  }

  void _clearForm() {
    loanAccountController.clear();
    customerNameController.clear();
    contactController.clear();
    alternateContactController.clear();
    registrationController.clear();
    streetController.clear();
    instructionController.clear();

    setState(() {
      selectedVehicleCategory = null;
      selectedMake = null;
      selectedModel = null;
      selectedVariant = null;
      selectedYear = null;
      selectedState = null;
      selectedCity = null;
      selectedPincode = null;
      selectedPostOffice = null;
      selectedInspectionType = 'Repo';
    });
  }
}
