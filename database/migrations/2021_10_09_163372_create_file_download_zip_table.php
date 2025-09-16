<?php

use Illuminate\Support\Facades\Schema;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Database\Migrations\Migration;

class CreateFileDownloadZipTable extends Migration
{
  /**
   * Run the migrations.
   *
   * @return void
   */
    public function up()
    {
        Schema::create('file_download_zip', function (Blueprint $table) {
            $table->increments('id');
            $table->integer('cuenta_id_fk')->unsigned();
            $table->integer('proceso_id_fk')->unsigned();
            $table->integer('usuario_id_fk')->unsigned();
            $table->string('url')->nullable()->default(null);
            $table->integer('year')->unsigned();
            $table->integer('month')->unsigned();
            $table->datetime('created_at')->nullable()->default(null);
            $table->datetime('updated_at')->nullable()->default(null);
            /**
             * Campo estado
             * 1: pendiente
             * 2: en proceso
             * 3: finalizado
             */
            $table->integer('estado')->default(1);
            /**
             * Campo notificado
             * 0: pendiente de notificacion
             * 1: notificado
             */
            $table->integer('notificado')->default(0);
        });
    }

    public function down()
    {
        Schema::dropIfExists('file_download_zip');
    }
}
