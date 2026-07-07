<?php

namespace App\Http\Resources;

use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;
use Illuminate\Http\Resources\Json\JsonResource;
use Override;

class RegisterResource extends JsonResource
{
    /**
     * Transform the resource into an array.
     *
     * @return array<string, mixed>
     */
    public function toArray(Request $request): array
    {
        return parent::toArray($request);
    }

    #[Override]
    public function withResponse(Request $request, JsonResponse $response)
    {
        $originalData = $response->getData(true);

        $response->setData([
            "success" => $originalData["success"] ?? true,
            "message" => $originalData["message"] ?? "User Registered Successfully",
            "code" => $originalData["code"] ?? 201,
            "data" => $originalData["data"] ?? "",
        ]);
    }
}
