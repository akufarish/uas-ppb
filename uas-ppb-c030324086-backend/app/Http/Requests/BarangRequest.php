<?php

namespace App\Http\Requests;

use Illuminate\Contracts\Validation\ValidationRule;
use Illuminate\Contracts\Validation\Validator;
use Illuminate\Foundation\Http\FormRequest;
use Illuminate\Http\Exceptions\HttpResponseException;
use Override;

class BarangRequest extends FormRequest
{
    /**
     * Determine if the user is authorized to make this request.
     */
    public function authorize(): bool
    {
        return true;
    }

    /**
     * Get the validation rules that apply to the request.
     *
     * @return array<string, ValidationRule|array<mixed>|string>
     */
    public function rules(): array
    {
        return [
            "nama_barang" => "required",
            "harga_barang" => "required",
            "stok_barang" => "required",
            "deskripsi_barang" => "required",
            "image" => "required|image|mimes:png,jpg,svg,jpeg,webp"
        ];
    }

    #[Override]
    protected function failedValidation(Validator $validator)
    {
        throw new HttpResponseException(
            response()->json([
                "success" => false,
                "message" => "The given data was invalid",
                "code" => 422,
                "errors" => $validator->errors()->toArray()
            ])->setStatusCode(422)
        );
    }
}
