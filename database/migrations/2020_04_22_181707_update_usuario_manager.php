<?php

use Illuminate\Support\Facades\Schema;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Database\Migrations\Migration;

class UpdateUsuarioManager extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        if (!Schema::hasColumn('usuario_manager', 'email')) {
            Schema::table('usuario_manager', function (Blueprint $table) {
                $table->text('email')->after('apellidos')->nullable();
            });
        }
    }

    /**
     * Reverse the migrations.
     *
     * @return void
     */
    public function down()
    {
         Schema::table('usuario_manager', function (Blueprint $table) {
            $table->dropColumn('email');
        });
    }
}
