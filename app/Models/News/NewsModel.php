<?php

namespace App\Models\News;

use App\Models\Tags\Tag;
use Illuminate\Database\Eloquent\Model;

class NewsModel extends Model
{
    protected $table = 'cl_news';
    // protected $with = ['tags'];
    protected $fillable = [
    	'author','content_writer','template','uri','news_title','slug','sub_title','supporting_title','news_content','news_excerpt','news_type','news_category','ordering','news_banner','news_thumbnail','thumbnail_status','thumbnail_caption','news_video','video_status','banner_caption','meta_keyword','meta_description','meta_title','tags','custom_link','status','published','is_active','is_draft','is_trashed','is_password_protected','comment','lang','date','hour','minute','is_specialnews','is_headline','is_breaking_news'
    ];
    
    protected static function boot()
    {
        parent::boot();
    
        static::creating(function ($model) {
            if (empty($model->slug)) {
                $model->slug = generateUniqueSlug($model->news_title, 'cl_news');
            }
        });
    }
    
    public function newstype(){
    	return $this->belongsToMany('App\Models\News\NewsTypeModel','cl_news_newstype','news_id','newstype_id');
    }

    public function comments(){
        return $this->hasMany('App\Models\Comments\CommentModel','news_id');
    }
    public function tags()
    {
        return $this->belongsToMany(Tag::class, 'news_tag', 'news_id', 'tag_id');
    }
    public function multiimages()
    {
        return $this->hasMany('App\Models\Posts\PostImageModel','post_id');
    }
    
}
