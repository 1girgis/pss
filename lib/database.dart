Map<String, Map<String, dynamic>> userDatabase = {
  'user@example.com': {
    'password': 'user123',
    'name': 'User One',
    'phone': '1234567890',
    'role': 'user',
    'email': 'user@example.com',
  },
  'admin@example.com': {
    'password': 'admin123',
    'name': 'Admin One',
    'phone': '0987654321',
    'role': 'admin',
    'email': 'admin@example.com',
  },
};

Map<String, Map<String, dynamic>> motorDatabase = {
  '1001': {
    'status': 'تحت الفحص',
    'owner': 'user@example.com',
    'lastUpdate': '2025-07-29',
    'currentStage': 'فحص',
    'stages': {
      'استقبال': {
        'cost': 100,
        'defects': 'لا يوجد',
        'notes': 'تم الاستلام',
        'lastUpdate': '2025-07-28'
      },
      'فحص': {
        'cost': 200,
        'defects': 'مشكلة في المكبس',
        'notes': 'يتم فحص الأجزاء',
        'lastUpdate': '2025-07-29'
      },
      'مخرطة': {
        'cost': 300,
        'defects': 'احتياج للتعديل',
        'notes': 'تحت المعالجة',
        'lastUpdate': 'غير متوفر'
      },
      'ميكانيكا': {
        'cost': 400,
        'defects': 'تآكل في التروس',
        'notes': 'يتم الإصلاح',
        'lastUpdate': 'غير متوفر'
      },
      'لحام': {
        'cost': 200,
        'defects': 'لا يوجد',
        'notes': 'تحت اللحام',
        'lastUpdate': 'غير متوفر'
      },
      'طلاء': {
        'cost': 150,
        'defects': 'لا يوجد',
        'notes': 'تحت الطلاء',
        'lastUpdate': 'غير متوفر'
      },
      'تسليم': {
        'cost': 100,
        'defects': 'لا يوجد',
        'notes': 'جاهز للتسليم',
        'lastUpdate': 'غير متوفر'
      },
    },
  },
  '1002': {
    'status': 'قيد الإصلاح',
    'owner': 'user@example.com',
    'lastUpdate': '2025-07-29',
    'currentStage': 'ميكانيكا',
    'stages': {
      'استقبال': {
        'cost': 100,
        'defects': 'لا يوجد',
        'notes': 'تم الاستلام',
        'lastUpdate': '2025-07-27'
      },
      'فحص': {
        'cost': 200,
        'defects': 'مشكلة في المكبس',
        'notes': 'تم الفحص',
        'lastUpdate': '2025-07-28'
      },
      'مخرطة': {
        'cost': 300,
        'defects': 'احتياج للتعديل',
        'notes': 'تم المعالجة',
        'lastUpdate': '2025-07-29'
      },
      'ميكانيكا': {
        'cost': 400,
        'defects': 'تآكل في التروس',
        'notes': 'يتم الإصلاح',
        'lastUpdate': '2025-07-29'
      },
      'لحام': {
        'cost': 200,
        'defects': 'لا يوجد',
        'notes': 'تحت اللحام',
        'lastUpdate': 'غير متوفر'
      },
      'طلاء': {
        'cost': 150,
        'defects': 'لا يوجد',
        'notes': 'تحت الطلاء',
        'lastUpdate': 'غير متوفر'
      },
      'تسليم': {
        'cost': 100,
        'defects': 'لا يوجد',
        'notes': 'جاهز للتسليم',
        'lastUpdate': 'غير متوفر'
      },
    },
  },
  '1003': {
    'status': 'جاهز للتسليم',
    'owner': 'user@example.com',
    'lastUpdate': '2025-07-29',
    'currentStage': 'تسليم',
    'stages': {
      'استقبال': {
        'cost': 100,
        'defects': 'لا يوجد',
        'notes': 'تم الاستلام',
        'lastUpdate': '2025-07-25'
      },
      'فحص': {
        'cost': 200,
        'defects': 'مشكلة في المكبس',
        'notes': 'تم الفحص',
        'lastUpdate': '2025-07-26'
      },
      'مخرطة': {
        'cost': 300,
        'defects': 'احتياج للتعديل',
        'notes': 'تم المعالجة',
        'lastUpdate': '2025-07-27'
      },
      'ميكانيكا': {
        'cost': 400,
        'defects': 'تآكل في التروس',
        'notes': 'تم الإصلاح',
        'lastUpdate': '2025-07-28'
      },
      'لحام': {
        'cost': 200,
        'defects': 'لا يوجد',
        'notes': 'تم اللحام',
        'lastUpdate': '2025-07-28'
      },
      'طلاء': {
        'cost': 150,
        'defects': 'لا يوجد',
        'notes': 'تم الطلاء',
        'lastUpdate': '2025-07-29'
      },
      'تسليم': {
        'cost': 100,
        'defects': 'لا يوجد',
        'notes': 'جاهز للتسليم',
        'lastUpdate': '2025-07-29'
      },
    },
  },
};

List<Map<String, dynamic>> supportRequests = [];
