<?php

use Illuminate\Support\Facades\Schema;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Database\Migrations\Migration;

class AddCreatedByColumnOnUsuarioBackendTable extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::table('usuario_backend', function (Blueprint $table) {
            $table->string('created_by', 128)->after('fecha_aceptacion_terminos')->default(null);
        });
    }

    /**
     * Reverse the migrations.
     *
     * @return void
     */
    public function down()
    {
        Schema::table('usuario_backend', function (Blueprint $table) {
            $table->dropColumn('created_by');
        });
    }
}
