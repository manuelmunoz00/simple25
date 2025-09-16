<?php

use Illuminate\Support\Facades\Schema;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Database\Migrations\Migration;

class AlterTableCuentaUpdateProposito extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        DB::statement("UPDATE cuenta SET proposito='Desatendido' WHERE id=16");
        DB::statement("UPDATE cuenta SET proposito='Para documentos' WHERE id=20");
        DB::statement("UPDATE cuenta SET proposito='Desatendido' WHERE id=22");
        DB::statement("UPDATE cuenta SET proposito='Desatendido' WHERE id=51");
        DB::statement("UPDATE cuenta SET proposito='Desatendido' WHERE id=56");
        DB::statement("UPDATE cuenta SET proposito='Desatendido' WHERE id=65");
        DB::statement("UPDATE cuenta SET proposito='Desatendida' WHERE id=67");
        DB::statement("UPDATE cuenta SET proposito='Desatendida' WHERE id=68");
        DB::statement("UPDATE cuenta SET proposito='Desatendido' WHERE id=68");
        DB::statement("UPDATE cuenta SET proposito='Desatendido' WHERE id=70");
        DB::statement("UPDATE cuenta SET proposito='Propósito desatendido Compin' WHERE id=75");
        DB::statement("UPDATE cuenta SET proposito='Desatendido' WHERE id=85");
        DB::statement("UPDATE cuenta SET proposito='Desatendido' WHERE id=91");
    }

    /**
     * Reverse the migrations.
     *
     * @return void
     */
    public function down()
    {
        DB::statement("UPDATE cuenta SET proposito=NULL WHERE id=16");
        DB::statement("UPDATE cuenta SET proposito=NULL WHERE id=20");
        DB::statement("UPDATE cuenta SET proposito=NULL WHERE id=22");
        DB::statement("UPDATE cuenta SET proposito=NULL WHERE id=51");
        DB::statement("UPDATE cuenta SET proposito=NULL WHERE id=56");
        DB::statement("UPDATE cuenta SET proposito=NULL WHERE id=65");
        DB::statement("UPDATE cuenta SET proposito=NULL WHERE id=67");
        DB::statement("UPDATE cuenta SET proposito=NULL WHERE id=68");
        DB::statement("UPDATE cuenta SET proposito=NULL WHERE id=68");
        DB::statement("UPDATE cuenta SET proposito=NULL WHERE id=70");
        DB::statement("UPDATE cuenta SET proposito=NULL WHERE id=75");
        DB::statement("UPDATE cuenta SET proposito=NULL WHERE id=85");
        DB::statement("UPDATE cuenta SET proposito=NULL WHERE id=91");
    }
}
