<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
// use Laravel\Scout\Searchable;
use Illuminate\Database\Eloquent\SoftDeletes;

class Tramite extends Model
{
    // use Searchable;

    protected $table = 'tramite';

    use SoftDeletes;
    protected $dates = ['deleted_at'];

    public $timestamps = false;

    /**
     * Get the indexable data array for the model.
     *
     * @return array
     */
    public function toSearchableArray()
    {
        $array = $this->with("proceso")
            ->with('etapas')
            ->with('etapas.datoSeguimientos')
            ->where("id", $this->id)
            ->first()
            ->toArray();

        return $array;
    }

    public function proceso()
    {
        return $this->belongsTo(Proceso::class);
    }

    public function etapas()
    {
        return $this->hasMany(Etapa::class);
    }
    public function files()
    {
        return $this->hasMany(File::class, 'tramite_id');
    }

    public function getEtapasActuales($usuario_id)
    {
        return $this->etapas()
            ->where('usuario_id', $usuario_id)
            ->where('pendiente', 1)
            ->get();
    }

    public function findParticipados($usuario_id, $cuenta = 'localhost', $limite = 20, $inicio = 0, $datos = [], $result = false)
    {
        $q = Tramite::query()
            // si usas SoftDeletes en Tramite, puedes omitir esto
            ->whereNull('deleted_at')
            // equivalente a joins + e.pendiente=0 + u.id = ?
            ->whereHas('etapas', function ($q) use ($usuario_id) {
                $q->where('pendiente', 0)
                ->where('usuario_id', $usuario_id);
            });

        if ($result && !empty($datos)) {
            $q->whereIn('id', $datos);
        }

        if ($cuenta !== 'localhost') {
            $nombre = is_object($cuenta) ? $cuenta->nombre : (string) $cuenta;

            // equivalente a t.Proceso.Cuenta c AND c.nombre = ?
            $q->whereHas('proceso.cuenta', function ($q) use ($nombre) {
                $q->where('nombre', $nombre);
            });
        }

        return $q->orderByDesc('updated_at')
                ->skip($inicio)       // offset
                ->take($limite)       // limit
                ->get();
    }
}
