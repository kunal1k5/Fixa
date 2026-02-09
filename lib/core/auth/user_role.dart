enum UserRole { customer, admin, technician }

extension UserRoleX on UserRole {
  String get label {
    switch (this) {
      case UserRole.customer:
        return 'Customer';
      case UserRole.admin:
        return 'Admin';
      case UserRole.technician:
        return 'Technician';
    }
  }
}
