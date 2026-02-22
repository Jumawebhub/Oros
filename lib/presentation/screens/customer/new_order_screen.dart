import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/utils/helpers.dart';
import '../../../data/models/order_model.dart';
import '../../widgets/common/custom_button.dart';
import '../../widgets/common/custom_text_field.dart';
import '../../widgets/cards/service_card.dart';

class NewOrderScreen extends ConsumerStatefulWidget {
  final ServiceType? initialService;

  const NewOrderScreen({super.key, this.initialService});

  @override
  ConsumerState<NewOrderScreen> createState() => _NewOrderScreenState();
}

class _NewOrderScreenState extends ConsumerState<NewOrderScreen> {
  int _currentStep = 0;
  
  // Data for valid steps
  ServiceType? _selectedService;
  final List<OrderItem> _items = [];
  
  // Temporary item being added
  int _tempItemQuantity = 1;
  String? _tempItemDescription;
  List<XFile> _tempItemImages = [];
  final _itemDescController = TextEditingController();
  final _itemInstructionsController = TextEditingController();

  // Pickup & Delivery
  final _pickupAddressController = TextEditingController();
  final _deliveryAddressController = TextEditingController();
  DateTime? _scheduledPickup;

  @override
  void initState() {
    super.initState();
    _selectedService = widget.initialService;
  }

  @override
  void dispose() {
    _itemDescController.dispose();
    _itemInstructionsController.dispose();
    _pickupAddressController.dispose();
    _deliveryAddressController.dispose();
    super.dispose();
  }

  void _nextStep() {
    if (_validateCurrentStep()) {
      if (_currentStep < 4) {
        setState(() => _currentStep++);
      } else {
        _submitOrder();
      }
    }
  }

  void _prevStep() {
    if (_currentStep > 0) {
      setState(() => _currentStep--);
    }
  }

  bool _validateCurrentStep() {
    switch (_currentStep) {
      case 0: // Service
        if (_selectedService == null) {
          Helpers.showErrorSnackBar(context, 'Please select a service');
          return false;
        }
        return true;
      case 1: // Add Items (Images)
        // Images are optional or checked here if needed
        return true;
      case 2: // Item Details
         if (_itemDescController.text.isEmpty) {
           Helpers.showErrorSnackBar(context, 'Please enter description');
           return false;
         }
         return true;
      case 3: // Pickup
        if (_pickupAddressController.text.isEmpty || _deliveryAddressController.text.isEmpty || _scheduledPickup == null) {
          Helpers.showErrorSnackBar(context, 'Please fill all fields');
          return false;
        }
        return true;
      default:
        return true;
    }
  }
  
  Future<void> _pickImages() async {
    final ImagePicker picker = ImagePicker();
    final List<XFile> images = await picker.pickMultiImage();
    if (images.isNotEmpty) {
      setState(() {
        _tempItemImages.addAll(images.take(3 - _tempItemImages.length));
      });
    }
  }

  void _selectDate() async {
    final date = await showDatePicker(
      context: context,
      initialDate: DateTime.now().add(const Duration(hours: 2)),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 30)),
    );
    if (date != null && mounted) {
      final time = await showTimePicker(
        context: context,
        initialTime: TimeOfDay.now(),
      );
      if (time != null && mounted) {
        setState(() {
          _scheduledPickup = DateTime(
            date.year,
            date.month,
            date.day,
            time.hour,
            time.minute,
          );
        });
      }
    }
  }

  void _submitOrder() {
    Helpers.showSuccessSnackBar(context, 'Order placed successfully!');
    context.pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('New Order')),
      body: Stepper(
        currentStep: _currentStep,
        onStepContinue: _nextStep,
        onStepCancel: _prevStep,
        type: StepperType.horizontal,
        controlsBuilder: (context, details) {
           return Padding(
             padding: const EdgeInsets.only(top: 20),
             child: Row(
               children: [
                 Expanded(
                   child: CustomButton(
                     text: _currentStep == 4 ? 'Place Order' : 'Next',
                     onPressed: details.onStepContinue,
                   ),
                 ),
                 if (_currentStep > 0) ...[
                   const SizedBox(width: 12),
                   Expanded(
                     child: CustomButton(
                       text: 'Back',
                       onPressed: details.onStepCancel,
                       isOutlined: true,
                     ),
                   ),
                 ],
               ],
             ),
           );
        },
        steps: [
          Step(
            title: const Text('Service'),
            content: _buildServiceStep(),
            isActive: _currentStep >= 0,
            state: _currentStep > 0 ? StepState.complete : StepState.editing,
          ),
          Step(
            title: const Text('Images'),
            content: _buildImagesStep(),
            isActive: _currentStep >= 1,
            state: _currentStep > 1 ? StepState.complete : StepState.editing,
          ),
          Step(
            title: const Text('Details'),
            content: _buildDetailsStep(),
            isActive: _currentStep >= 2,
            state: _currentStep > 2 ? StepState.complete : StepState.editing,
          ),
          Step(
            title: const Text('Pickup'),
            content: _buildPickupStep(),
            isActive: _currentStep >= 3,
            state: _currentStep > 3 ? StepState.complete : StepState.editing,
          ),
          Step(
            title: const Text('Confirm'),
            content: _buildConfirmStep(),
            isActive: _currentStep >= 4,
          ),
        ],
      ),
    );
  }

  Widget _buildServiceStep() {
    return Column(
      children: [
        const Text(
          'Select Service Type',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 16),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 0.85,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
          ),
          itemCount: ServiceType.values.length,
          itemBuilder: (context, index) {
            final service = ServiceType.values[index];
            return ServiceCard(
              service: service,
              isSelected: _selectedService == service,
              onTap: () => setState(() => _selectedService = service),
            );
          },
        ),
      ],
    );
  }

  Widget _buildImagesStep() {
    return Column(
      children: [
        const Text('Upload up to 3 images of your items'),
        const SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
             ..._tempItemImages.map((img) => 
               Padding(
                 padding: const EdgeInsets.all(4.0),
                 child: Container(
                   width: 80, height: 80,
                   color: Colors.grey[200],
                   child: const Icon(Icons.check_circle, color: Colors.green),
                 ),
               )
             ),
             if (_tempItemImages.length < 3)
               IconButton(
                 icon: const Icon(Icons.add_a_photo, size: 40),
                 onPressed: _pickImages,
               ),
          ],
        )
      ],
    );
  }

  Widget _buildDetailsStep() {
    return Column(
      children: [
        CustomTextField(
          label: 'Item Description',
          controller: _itemDescController,
          hint: 'e.g. Blue Denim Jacket',
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            const Text('Quantity: '),
            IconButton(
              icon: const Icon(Icons.remove),
              onPressed: _tempItemQuantity > 1 ? () => setState(() => _tempItemQuantity--) : null,
            ),
            Text('$_tempItemQuantity', style: const TextStyle(fontWeight: FontWeight.bold)),
            IconButton(
              icon: const Icon(Icons.add),
              onPressed: () => setState(() => _tempItemQuantity++),
            ),
          ],
        ),
        const SizedBox(height: 16),
         CustomTextField(
          label: 'Special Instructions',
          controller: _itemInstructionsController,
          maxLines: 2,
        ),
      ],
    );
  }

  Widget _buildPickupStep() {
    return Column(
      children: [
        CustomTextField(
          label: 'Pickup Address',
          controller: _pickupAddressController,
          prefixIcon: const Icon(Icons.home),
        ),
        const SizedBox(height: 16),
        CustomTextField(
          label: 'Delivery Address',
          controller: _deliveryAddressController,
          prefixIcon: const Icon(Icons.work),
        ),
        const SizedBox(height: 16),
        InkWell(
          onTap: _selectDate,
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(border: Border.all(color: Colors.grey)),
            child: Row(
              children: [
                 const Icon(Icons.calendar_today),
                 const SizedBox(width: 8),
                 Text(_scheduledPickup?.toString() ?? 'Select Date & Time'),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildConfirmStep() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Service: ${_selectedService?.name.toUpperCase()}'),
        const SizedBox(height: 8),
        Text('Item: ${_itemDescController.text} (x$_tempItemQuantity)'),
        const SizedBox(height: 8),
        Text('Pickup: ${_pickupAddressController.text}'),
        const Divider(),
        const Text('Total: Calculated at checkout', style: TextStyle(fontWeight: FontWeight.bold)),
      ],
    );
  }
}
