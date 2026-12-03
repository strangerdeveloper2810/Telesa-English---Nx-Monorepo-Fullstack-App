<?php
/**
 * Optional extra demo data for the Telesa English dashboard.
 *
 * Adds 12 teachers, 98 students, 6 courses, ~720 bookings, ~1200 progress rows
 * and ~260 notifications so revenue/teacher charts have a realistic shape.
 *
 * Usage (inside the php container, repository mounted at /var/www/html and tools at /opt/tools):
 *   docker compose exec -T php php /opt/tools/scripts/seed-extra-demo.php
 *   docker compose exec -T php php /opt/tools/scripts/seed-extra-demo.php --force
 *
 * The script skips itself when the demo database already contains bookings
 * (> 500) unless --force is passed. Teachers/students/courses are matched by
 * email/title, so re-running is safe for those tables.
 */

chdir('/var/www/html');
require 'vendor/autoload.php';
$app = require 'bootstrap/app.php';
$app->make(Illuminate\Contracts\Console\Kernel::class)->bootstrap();

use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Hash;
use Carbon\Carbon;

// Skip bulk seeding if the demo DB already contains the extended data set.
$force = in_array('--force', $argv ?? [], true);
if (!$force && DB::table('bookings')->count() > 500) {
    echo "Extra demo data already present. Use --force to seed anyway.\n";
    exit(0);
}

mt_srand(20261203);
$now = Carbon::now('Asia/Ho_Chi_Minh');
$passwordHash = bcrypt('password');
$pick = fn (array $a) => $a[array_rand($a)];

function chunks(string $table, array $rows, int $size = 100): void {
    foreach (array_chunk($rows, $size) as $chunk) {
        DB::table($table)->insert($chunk);
    }
}

echo "== Seeding extra demo data ==\n";

$existingTeacherIds = DB::table('users')->where('role', 'teacher')->pluck('id')->all();
$existingStudentIds = DB::table('users')->where('role', 'student')->pluck('id')->all();

// ---------- 12 extra teachers ----------
$firstNames = ['Daniel','Sophie','James','Olivia','Liam','Emma','Noah','Ava','Ethan','Mia','Lucas','Chloe','Ryan','Grace','Henry','Zoe','Jack','Lily','Leo','Nora'];
$lastNames  = ['Smith','Brown','Wilson','Taylor','Anderson','Thomas','Martin','Clark','Lewis','Walker','Hall','Young'];
$specializations = ['General English','Business English','IELTS','TOEIC','Conversational English','Pronunciation','English for Kids','TOEFL'];
$bios = [
    'Certified English teacher with years of experience helping learners speak confidently.',
    'IELTS specialist focusing on writing and speaking improvement.',
    'Business English coach for professionals and corporate teams.',
    'Patient teacher who makes grammar and pronunciation easy to understand.',
    'Native English speaker with a student-centred teaching approach.',
];

$newTeacherIds = [];
for ($i = 0; $i < 12; $i++) {
    $name = $firstNames[$i] . ' ' . $lastNames[$i % count($lastNames)];
    $created = $now->copy()->subDays(mt_rand(20, 330));
    $email = 'teacher.demo' . ($i + 1) . '@telesa.com';
    if (DB::table('users')->where('email', $email)->exists()) {
        continue;
    }
    $uid = DB::table('users')->insertGetId([
        'name' => $name,
        'email' => $email,
        'password' => $passwordHash,
        'role' => 'teacher',
        'phone' => '+84 90' . mt_rand(1000000, 9999999),
        'date_of_birth' => Carbon::create(mt_rand(1982, 1996), mt_rand(1, 12), mt_rand(1, 28))->toDateString(),
        'avatar' => null,
        'timezone' => 'Asia/Ho_Chi_Minh',
        'created_at' => $created,
        'updated_at' => $created,
    ]);
    $newTeacherIds[] = $uid;

    DB::table('teachers')->insert([
        'user_id' => $uid,
        'specialization' => $pick($specializations),
        'bio' => $pick($bios),
        'hourly_rate' => mt_rand(220000, 550000),
        'available_timeslots' => json_encode([
            'monday' => ['09:00','10:00','14:00','15:00','18:00'],
            'tuesday' => ['09:00','10:00','14:00','15:00','18:00'],
            'wednesday' => ['09:00','10:00','14:00','15:00','18:00'],
            'thursday' => ['09:00','10:00','14:00','15:00','18:00'],
            'friday' => ['09:00','10:00','14:00','15:00','18:00'],
        ]),
        'rating' => round(mt_rand(400, 500) / 100, 2),
        'total_reviews' => mt_rand(12, 180),
        'is_active' => true,
        'created_at' => $created,
        'updated_at' => $created,
    ]);
}
$teacherUserIds = array_merge($existingTeacherIds, $newTeacherIds);

// ---------- 98 extra students ----------
$vnFirst = ['An','Binh','Cuong','Dung','Em','Giang','Hoa','Hung','Linh','Mai','Nam','Phuong','Quan','Trang','Tuan','Vy','Yen','Khoa','Ngan','Thao','Hieu','My','Son','Nhi','Phat'];
$enFirst = ['David','Sarah','Kevin','Anna','Peter','Jenny','Tom','Mary','John','Laura'];
$vnLast  = ['Nguyen','Tran','Le','Pham','Hoang','Huynh','Vo','Dang','Bui','Do'];
$studentIds = $existingStudentIds;
$studentRows = [];
for ($i = 0; $i < 98; $i++) {
    $email = 'student.demo' . ($i + 1) . '@telesa.com';
    if (DB::table('users')->where('email', $email)->exists()) {
        continue;
    }
    $name = ($i % 4 === 0 ? $pick($enFirst) : $pick($vnFirst)) . ' ' . $pick($vnLast);
    $created = $now->copy()->subDays(mt_rand(1, 200));
    $studentRows[] = [
        'name' => $name,
        'email' => $email,
        'password' => $passwordHash,
        'role' => 'student',
        'phone' => '+84 9' . mt_rand(10000000, 99999999),
        'date_of_birth' => Carbon::create(mt_rand(1990, 2006), mt_rand(1, 12), mt_rand(1, 28))->toDateString(),
        'avatar' => null,
        'timezone' => 'Asia/Ho_Chi_Minh',
        'created_at' => $created,
        'updated_at' => $created,
    ];
}
chunks('users', $studentRows, 50);
foreach (DB::table('users')->where('role', 'student')->pluck('id') as $id) {
    if (!in_array($id, $studentIds, true)) {
        $studentIds[] = $id;
    }
}

// ---------- 6 extra courses ----------
$extraCourses = [
    ['IELTS Writing Intensive', 'Luyen viet IELTS Task 1 & Task 2 voi giao vien ban ngu.', 'Advanced', 'IELTS', 12, 450000, '90'],
    ['TOEIC Listening & Reading', 'Chien luoc lam bai TOEIC 2 ky nang, luyen de that.', 'Intermediate', 'TOEIC', 10, 350000, '60'],
    ['English for Kids', 'Lop hoc vui nhon cho tre 6-11 tuoi, phat am chuan.', 'Beginner', 'General English', 8, 220000, '45'],
    ['Pronunciation Masterclass', 'Sua am, trong am, ngu dieu de noi tu nhien hon.', 'Intermediate', 'Pronunciation', 8, 280000, '45'],
    ['TOEFL iBT Preparation', 'Luyen 4 ky nang TOEFL voi lo trinh ca nhan hoa.', 'Advanced', 'TOEFL', 15, 480000, '90'],
    ['English for Travel', 'Tieng Anh giao tiep thuc te cho du lich va cong tac.', 'Beginner', 'Conversational English', 6, 200000, '45'],
];
$courseIds = DB::table('courses')->pluck('id')->all();
$lessonTopics = ['Introduction','Core Vocabulary','Listening Practice','Speaking Practice','Grammar Focus','Reading Skills','Writing Task','Review & Quiz','Real-life Dialogue','Mini Test'];
foreach ($extraCourses as $c) {
    if (DB::table('courses')->where('title', $c[0])->exists()) {
        continue;
    }
    $created = $now->copy()->subDays(mt_rand(30, 240));
    $courseId = DB::table('courses')->insertGetId([
        'title' => $c[0],
        'description' => $c[1],
        'level' => $c[2],
        'category' => $c[3],
        'total_lessons' => $c[4],
        'price' => $c[5],
        'duration_per_lesson' => $c[6],
        'image_url' => 'https://via.placeholder.com/300x200?text=' . rawurlencode($c[0]),
        'is_active' => true,
        'created_at' => $created,
        'updated_at' => $created,
    ]);
    $courseIds[] = $courseId;

    $lessonRows = [];
    for ($n = 1; $n <= $c[4]; $n++) {
        $lessonRows[] = [
            'course_id' => $courseId,
            'title' => $c[0] . ' - Lesson ' . $n . ': ' . $pick($lessonTopics),
            'description' => 'Bai hoc so ' . $n . ' cua khoa ' . $c[0] . '.',
            'content' => 'Noi dung bai hoc duoc bien soan theo giao trinh chuan.',
            'order_index' => $n,
            'video_url' => null,
            'materials' => json_encode([['name' => 'Worksheet ' . $n, 'url' => 'https://example.com/lesson-' . $courseId . '-' . $n . '.pdf']]),
            'duration_minutes' => (int) $c[6],
            'is_active' => true,
            'created_at' => $created,
            'updated_at' => $created,
        ];
    }
    chunks('lessons', $lessonRows);
}
$lessonRows = DB::table('lessons')->get(['id', 'course_id', 'duration_minutes'])->toArray();

// ---------- ~720 extra bookings ----------
$teacherProfiles = DB::table('teachers')->get()->keyBy('user_id');
$statusesPast = array_merge(array_fill(0, 75, 'completed'), array_fill(0, 15, 'cancelled'), array_fill(0, 10, 'pending'));
$statusesFuture = array_merge(array_fill(0, 60, 'confirmed'), array_fill(0, 40, 'pending'));
$paymentMethods = ['credit_card', 'bank_transfer', 'wallet'];
$bookingRows = [];
for ($i = 0; $i < 720; $i++) {
    $studentId = $pick($studentIds);
    $teacherId = $pick($teacherUserIds);
    $courseId = $pick($courseIds);
    $hourly = isset($teacherProfiles[$teacherId]) ? (float) $teacherProfiles[$teacherId]->hourly_rate : 350000;
    $duration = $pick([45, 60, 90, 120]);
    $isFuture = mt_rand(1, 100) <= 30;
    if ($isFuture) {
        $scheduled = $now->copy()->addDays(mt_rand(1, 45))->setTime(mt_rand(8, 19), $pick([0, 30]), 0);
        $status = $pick($statusesFuture);
    } else {
        $scheduled = $now->copy()->subDays(mt_rand(1, 180))->setTime(mt_rand(8, 19), $pick([0, 30]), 0);
        $status = $pick($statusesPast);
    }
    $paymentStatus = in_array($status, ['completed', 'confirmed'], true) ? 'completed' : 'pending';
    $created = $scheduled->copy()->subDays(mt_rand(1, 8));
    if ($created->greaterThan($now)) {
        $created = $now->copy()->subHours(mt_rand(1, 72));
    }
    $price = min(round($hourly * $duration / 60, 2), 950000);
    $bookingRows[] = [
        'student_id' => $studentId,
        'teacher_id' => $teacherId,
        'course_id' => $courseId,
        'scheduled_at' => $scheduled->format('Y-m-d H:i:s'),
        'duration_minutes' => $duration,
        'price' => $price,
        'status' => $status,
        'notes' => mt_rand(1, 100) <= 30 ? 'Hoc vien muon tap trung vao ky nang Speaking.' : null,
        'meeting_link' => mt_rand(1, 100) <= 20 ? 'https://meet.google.com/telesa-' . mt_rand(100000, 999999) : null,
        'payment_method' => $pick($paymentMethods),
        'payment_status' => $paymentStatus,
        'created_at' => $created->format('Y-m-d H:i:s'),
        'updated_at' => $created->format('Y-m-d H:i:s'),
    ];
}
chunks('bookings', $bookingRows, 100);

// ---------- ~1200 progress rows ----------
$progressRows = [];
$seen = [];
$attempts = 0;
while (count($progressRows) < 1200 && $attempts < 6000) {
    $attempts++;
    $studentId = $pick($studentIds);
    $lesson = $pick($lessonRows);
    $key = $studentId . '-' . $lesson->id;
    if (isset($seen[$key])) {
        continue;
    }
    $seen[$key] = true;
    $completed = $now->copy()->subDays(mt_rand(0, 150))->setTime(mt_rand(7, 22), mt_rand(0, 59), 0);
    $isCompleted = mt_rand(1, 100) <= 82;
    $progressRows[] = [
        'user_id' => $studentId,
        'course_id' => $lesson->course_id,
        'lesson_id' => $lesson->id,
        'is_completed' => $isCompleted,
        'score' => $isCompleted ? mt_rand(55, 100) : null,
        'notes' => null,
        'completed_at' => $isCompleted ? $completed->format('Y-m-d H:i:s') : null,
        'created_at' => $completed->format('Y-m-d H:i:s'),
        'updated_at' => $completed->format('Y-m-d H:i:s'),
    ];
}
chunks('progress', $progressRows, 100);

// ---------- ~260 notifications ----------
$notifTypes = ['booking_reminder', 'lesson_completed', 'payment_received', 'system'];
$notifTitles = [
    'booking_reminder' => 'Nhac lich hoc sap toi',
    'lesson_completed' => 'Hoan thanh bai hoc',
    'payment_received' => 'Thanh toan thanh cong',
    'system' => 'Thong bao he thong',
];
$notifMessages = [
    'booking_reminder' => 'Ban co mot lop hoc sap dien ra trong 24 gio toi. Vui long kiem tra lich.',
    'lesson_completed' => 'Chuc mung! Ban da hoan thanh mot bai hoc moi trong khoa hoc cua minh.',
    'payment_received' => 'Giao dich thanh toan cua ban da duoc ghi nhan thanh cong.',
    'system' => 'He thong da cap nhat tinh nang moi. Hay kham pha ngay!',
];
$notifRows = [];
$allUserIds = array_merge($studentIds, $teacherUserIds);
for ($i = 0; $i < 260; $i++) {
    $type = $pick($notifTypes);
    $created = $now->copy()->subDays(mt_rand(0, 90))->setTime(mt_rand(7, 22), mt_rand(0, 59), 0);
    $isRead = mt_rand(1, 100) <= 55;
    $notifRows[] = [
        'user_id' => $pick($allUserIds),
        'type' => $type,
        'title' => $notifTitles[$type],
        'message' => $notifMessages[$type],
        'data' => json_encode(['ref' => 'demo-' . $i]),
        'is_read' => $isRead,
        'read_at' => $isRead ? $created->copy()->addHours(mt_rand(1, 48))->format('Y-m-d H:i:s') : null,
        'created_at' => $created->format('Y-m-d H:i:s'),
        'updated_at' => $created->format('Y-m-d H:i:s'),
    ];
}
chunks('notifications', $notifRows, 100);

echo "== DONE ==\n";
foreach (['users','teachers','courses','lessons','bookings','progress','notifications'] as $t) {
    echo str_pad($t, 15) . DB::table($t)->count() . "\n";
}