<?php

namespace Tests\Feature;

use Tests\TestCase;

class SessionConfigurationTest extends TestCase
{
    public function test_local_environment_uses_file_session_driver_to_avoid_database_roundtrips(): void
    {
        $config = file_get_contents(base_path('config/session.php'));

        $this->assertStringContainsString("'driver' => env('SESSION_DRIVER', 'file'),", $config);
    }
}
