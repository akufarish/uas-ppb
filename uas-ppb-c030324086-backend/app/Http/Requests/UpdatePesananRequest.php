<?php

namespace App\Http\Requests;

use Illuminate\Contracts\Validation\ValidationRule;
use Illuminate\Contracts\Validation\Validator;
use Illuminate\Foundation\Http\FormRequest;
use Illuminate\Http\Exceptions\HttpResponseException;
use Override;

class UpdatePesananRequest extends FormRequest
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
        $user = $this->user();

        if ($user->hasRole('admin')) {
            return [
                'status_pesanan' => 'required|string|in:pending,done,rejected',
            ];
        }

        return [
            'alamat'   => 'required|string|max:255',
            'kota'     => 'required|string|max:100',
            'kode_pos' => 'required|string|max:10',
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
