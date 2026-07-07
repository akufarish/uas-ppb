<?php

namespace App\Policies;

use App\Models\Pesanan;
use App\Models\User;
use Illuminate\Auth\Access\Response;

class PesananPolicy
{
    /**
     * Determine whether the user can view any models.
     */
    public function viewAny(User $user): bool
    {
        return $user->role === "admin" || $user->role === "user";
    }

    /**
     * Determine whether the user can view the model.
     */
    public function view(User $user, Pesanan $pesanan): bool
    {
        if ($user->role == "admin") {
            return true;
        }

        return $user->id == $pesanan->user_id;
    }

    /**
     * Determine whether the user can create models.
     */
    public function create(User $user): bool
    {
        return $user->role === "user";
    }

    /**
     * Determine whether the user can update the model.
     */
    public function update(User $user, Pesanan $pesanan): bool
    {
        if ($user->role == "admin") {
            return true;
        }

        return $user->id == $pesanan->user_id;
    }

    /**
     * Determine whether the user can delete the model.
     */
    public function delete(User $user, Pesanan $pesanan): bool
    {
        if ($user->role === "admin") {
            return true;
        }

        return $user->id == $pesanan->user_id;
    }

    /**
     * Determine whether the user can restore the model.
     */
    public function restore(User $user, Pesanan $pesanan): bool
    {
        return false;
    }

    /**
     * Determine whether the user can permanently delete the model.
     */
    public function forceDelete(User $user, Pesanan $pesanan): bool
    {
        return false;
    }
}
