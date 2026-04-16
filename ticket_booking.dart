import 'package:flutter/material.dart';

void main() {
  runApp(TicketApp());
}

class Ticket {
  String name;
  String destination;
  String date;

  Ticket({required this.name, required this.destination, required this.date});
}

class TicketApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Ticket Booking',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: TicketListScreen(),
    );
  }
}

class TicketListScreen extends StatefulWidget {
  @override
  _TicketListScreenState createState() => _TicketListScreenState();
}

class _TicketListScreenState extends State<TicketListScreen> {
  List<Ticket> tickets = [];

  void addOrEditTicket({Ticket? ticket, int? index}) async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => TicketFormScreen(ticket: ticket),
      ),
    );

    if (result != null && result is Ticket) {
      setState(() {
        if (index == null) {
          tickets.add(result);
        } else {
          tickets[index] = result;
        }
      });
    }
  }

  void deleteTicket(int index) {
    setState(() {
      tickets.removeAt(index);
    });
  }

  void viewTicket(Ticket ticket, int index) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => TicketDetailScreen(
          ticket: ticket,
          onEdit: () => addOrEditTicket(ticket: ticket, index: index),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("My Tickets")),
      body: ListView.builder(
        itemCount: tickets.length,
        itemBuilder: (context, index) {
          return ListTile(
            title: Text(tickets[index].destination),
            subtitle: Text("Date: ${tickets[index].date}"),
            onTap: () => viewTicket(tickets[index], index),
            trailing: IconButton(
              icon: Icon(Icons.delete, color: Colors.red),
              onPressed: () => deleteTicket(index),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => addOrEditTicket(),
        child: Icon(Icons.add),
      ),
    );
  }
}

class TicketFormScreen extends StatefulWidget {
  final Ticket? ticket;

  TicketFormScreen({this.ticket});

  @override
  _TicketFormScreenState createState() => _TicketFormScreenState();
}

class _TicketFormScreenState extends State<TicketFormScreen> {
  final _formKey = GlobalKey<FormState>();

  late TextEditingController nameController;
  late TextEditingController destinationController;
  DateTime? selectedDate;

  @override
  void initState() {
    super.initState();
    nameController =
        TextEditingController(text: widget.ticket?.name ?? "");
    destinationController =
        TextEditingController(text: widget.ticket?.destination ?? "");

    if (widget.ticket != null) {
      selectedDate = DateTime.tryParse(widget.ticket!.date);
    }
  }

  Future<void> pickDate() async {
    DateTime initialDate = selectedDate ?? DateTime.now();

    final picked = await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );

    if (picked != null) {
      setState(() {
        selectedDate = picked;
      });
    }
  }

  void saveTicket() {
    if (_formKey.currentState!.validate() && selectedDate != null) {
      Navigator.pop(
        context,
        Ticket(
          name: nameController.text,
          destination: destinationController.text,
          date: selectedDate.toString().split(" ")[0],
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.ticket == null ? "Add Ticket" : "Edit Ticket"),
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: nameController,
                decoration: InputDecoration(labelText: "Passenger Name"),
                validator: (value) =>
                    value!.isEmpty ? "Enter name" : null,
              ),
              TextFormField(
                controller: destinationController,
                decoration: InputDecoration(labelText: "Destination"),
                validator: (value) =>
                    value!.isEmpty ? "Enter destination" : null,
              ),
              SizedBox(height: 15),
              Text(
                selectedDate == null
                    ? "No date selected"
                    : "Date: ${selectedDate!.toLocal().toString().split(' ')[0]}",
              ),
              ElevatedButton(
                onPressed: pickDate,
                child: Text("Select Journey Date"),
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: saveTicket,
                child: Text("Save Ticket"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class TicketDetailScreen extends StatelessWidget {
  final Ticket ticket;
  final VoidCallback onEdit;

  TicketDetailScreen({required this.ticket, required this.onEdit});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Ticket Details"),
        actions: [
          IconButton(
            icon: Icon(Icons.edit),
            onPressed: onEdit,
          ),
        ],
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Name: ${ticket.name}", style: TextStyle(fontSize: 18)),
            Text("Destination: ${ticket.destination}", style: TextStyle(fontSize: 18)),
            Text("Date: ${ticket.date}", style: TextStyle(fontSize: 18)),
          ],
        ),
      ),
    );
  }
}