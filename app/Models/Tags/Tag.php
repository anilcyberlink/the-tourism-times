<?php

namespace App\Models\Tags;

use App\Models\News\NewsModel;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Tag extends Model
{
    use HasFactory;
    protected $table = 'tags';

    protected $fillable = ['title','status'];

    public function news()
    {
        return $this->belongsToMany(NewsModel::class, 'news_tag', 'tag_id', 'news_id');
    }
}
