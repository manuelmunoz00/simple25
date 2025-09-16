<?php

use Illuminate\Support\Facades\Schema;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Database\Migrations\Migration;

class CreateAvanzarTramitesTable extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::create('avanzar_tramites', function (Blueprint $table) {
            $table->increments('id');
            $table->unsignedInteger('cuenta_id');
            $table->string('cuenta_nombre_largo', 256);
            $table->unsignedInteger('proceso_id');
            $table->string('proceso_nombre', 256);
            $table->unsignedInteger('tramite_id');
            $table->unsignedInteger('etapa_id');
            $table->tinyInteger('error')->default(0);
            $table->text('tipo_error')->nullable();
            $table->timestamps();

            $table->foreign('cuenta_id', 'fk_avanzar_tramites_cuenta1')
                ->references('id')
                ->on('cuenta')
                ->onDelete('CASCADE')
                ->onUpdate('CASCADE');

            $table->foreign('proceso_id', 'fk_avanzar_tramites_proceso1')
                ->references('id')
                ->on('proceso')
                ->onDelete('CASCADE')
                ->onUpdate('CASCADE');

            $table->foreign('tramite_id', 'fk_avanzar_tramites_tramite1')
                ->references('id')
                ->on('tramite')
                ->onDelete('NO ACTION')
                ->onUpdate('NO ACTION');
        });
    }

    /**
     * Reverse the migrations.
     *
     * @return void
     */
    public function down()
    {
        Schema::dropIfExists('avanzar_tramites');
    }
}
