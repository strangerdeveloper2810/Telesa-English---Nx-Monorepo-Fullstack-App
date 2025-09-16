<?php
namespace Database\Seeders;
use Illuminate\Database\Seeder;
use App\Models\User;

class DatabaseSeeder extends Seeder {
  public function run(): void {
    // Create admin user
    User::updateOrCreate(
      ['email' => 'admin@telesa.com'],
      [
        'name' => 'Admin',
        'password' => bcrypt('password'),
        'role' => 'admin',
        'phone' => '+84 123 456 789',
        'date_of_birth' => '1980-01-01',
      ]
    );

    // Create demo student user
    User::updateOrCreate(
      ['email' => 'student@telesa.com'],
      [
        'name' => 'Demo Student',
        'password' => bcrypt('password'),
        'role' => 'student',
        'phone' => '+84 987 654 321',
        'date_of_birth' => '1995-05-15',
      ]
    );

    // Run other seeders
    $this->call([
      TeacherSeeder::class,
      CourseSeeder::class,
      BookingSeeder::class,
      ExtendedDataSeeder::class,
    ]);
  }
}
