<?php

namespace App\Models\Comments;

use Illuminate\Database\Eloquent\Model;

class CommentModel extends Model
{
    protected $table = 'cl_news_comments';
    protected $fillable = ['first_name', 'last_name', 'status', 'comment', 'news_id'];

    public function news(){
        return $this->belongsTo('App\Models\News\NewsModel','news_id');
    }

}
