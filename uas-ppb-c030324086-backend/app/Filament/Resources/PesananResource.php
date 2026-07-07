<?php

namespace App\Filament\Resources;

use App\Filament\Resources\PesananResource\Pages;
use App\Models\Pesanan;
use Filament\Forms;
use Filament\Forms\Form;
use Filament\Resources\Resource;
use Filament\Tables;
use Filament\Tables\Table;

class PesananResource extends Resource
{
    protected static ?string $model = Pesanan::class;
    protected static ?string $navigationIcon = 'heroicon-o-shopping-bag';
    protected static ?string $pluralModelLabel = 'Pesanan';

    public static function form(Form $form): Form
    {
        return $form
            ->schema([
                Forms\Components\TextInput::make('nama')->disabled(),
                Forms\Components\TextInput::make('email')->disabled(),
                Forms\Components\TextInput::make('no_telp')->disabled(),
                Forms\Components\TextInput::make('alamat')->disabled(),
                Forms\Components\TextInput::make('kota')->disabled(),
                Forms\Components\TextInput::make('kode_pos')->disabled(),
                
                Forms\Components\Select::make('status_pesanan')
                    ->options([
                        'pending' => 'Pending',
                        'done' => 'Done',
                        'rejected' => 'Rejected',
                    ])
                    ->required()
                    ->native(false),
            ]);
    }

    public static function table(Table $table): Table
    {
        return $table
            ->columns([
                Tables\Columns\TextColumn::make('nama')->searchable(),
                Tables\Columns\TextColumn::make('barang.nama_barang')->label('Barang'),
                Tables\Columns\TextColumn::make('kota'),
                
                Tables\Columns\SelectColumn::make('status_pesanan')
                    ->options([
                        'pending' => 'Pending',
                        'done' => 'Done',
                        'rejected' => 'Rejected',
                    ])
                    ->label('Status Pesanan'),
                    
                Tables\Columns\TextColumn::make('created_at')->dateTime(),
            ])
            ->actions([
                Tables\Actions\EditAction::make()->label('Ubah Status'),
            ])
            ->bulkActions([]);
    }
    
    public static function getPages(): array
    {
        return [
            'index' => Pages\ListPesanans::route('/'),
            'edit' => Pages\EditPesanan::route('/{record}/edit'),
        ];
    }
}