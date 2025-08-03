<?php

namespace App\Http\Controllers\FrontendControllers;

use App\Models\Tags\Tag;
use Illuminate\Http\Request;
use App\Http\Controllers\Controller;
use App\Models\News\NewsTypeModel;
use App\Models\News\NewsModel;
use App\Models\Comments\CommentModel;
use App\Models\Settings\SettingModel;
use App\Models\Posts\PostModel;
use App\Models\Posts\PostTypeModel;
use App\Models\Posts\PostCategoryModel;
use App\Models\Posts\PostDocModel;
use App\Models\News\ContentWriterModel;
use DB;


class FrontpageController extends Controller
{
  public function index()
  {
    // $breaking_news1 = NewsModel::where(['is_specialnews' => '1', 'status' => '1'])->orderBy('ordering', 'desc')->first();
    // $breaking_news2 = NewsModel::where(['is_specialnews' => '1', 'status' => '1'])->orderBy('ordering', 'desc')->offset(1)->first();

    // $headline1 = NewsModel::where(['is_specialnews' => '2', 'status' => '1'])->orderBy('ordering', 'desc')->first();
    // $headline2 = NewsModel::where(['is_specialnews' => '2', 'status' => '1'])->orderBy('ordering', 'desc')->offset(1)->first();
    // $headline3 = NewsModel::where(['is_specialnews' => '2', 'status' => '1'])->orderBy('ordering', 'desc')->offset(2)->first();
    // $headline4 = NewsModel::where(['is_specialnews' => '2', 'status' => '1'])->orderBy('ordering', 'desc')->offset(3)->first();
    // $trending = NewsModel::where('uri', '<>', 'NULL')->orderBy('visiter', 'desc')->limit(5)->get();
    // $video = NewsModel::where(['status' => '1'])->where('news_video', '!=', 'NULL')->orderby('ordering', 'desc')->take(3)->get();

    $headline_news = NewsModel::where(['is_headline' => '1', 'status' => '1'])->orderBy('ordering','desc')->take(3)->get();
    $latest_news = NewsModel::where(['status' => '1','is_specialnews' => "1"])->orderBy('ordering', 'desc')->take(4)->get();
    $climbing = NewsModel::where('status', '1')->whereRaw("FIND_IN_SET(2, news_type)")->orderBy('ordering', 'desc')->take(7)->get();
    $videos = NewsModel::where('status', '1')->whereRaw("FIND_IN_SET(8, news_type)")->orderBy('ordering', 'desc')->take(3)->get();
    $travels = NewsModel::where('status', '1')->whereRaw("FIND_IN_SET(3, news_type)")->orderBy('ordering', 'desc')->take(7)->get();
    $aviations = NewsModel::where('status', '1')->whereRaw("FIND_IN_SET(4, news_type)")->orderBy('ordering', 'desc')->take(4)->get();
    $environments = NewsModel::where('status', '1')->whereRaw("FIND_IN_SET(5, news_type)")->orderBy('ordering', 'desc')->take(4)->get();
    $t_specials = NewsModel::where('status', '1')->whereRaw("FIND_IN_SET(6, news_type)")->orderBy('ordering', 'desc')->take(7)->get();
    $sciences = NewsModel::where('status', '1')->whereRaw("FIND_IN_SET(9, news_type)")->orderBy('ordering', 'desc')->take(4)->get();
    $globals = NewsModel::where('status', '1')->whereRaw("FIND_IN_SET(10, news_type)")->orderBy('ordering', 'desc')->take(7)->get();

    $trending_news = NewsModel::where(['status' => '1'])->orderBy('visiter', 'desc')->take(5)->get();
    return view('themes.default.frontpage', compact('trending_news','headline_news','latest_news','climbing','videos','travels','aviations','environments','t_specials','sciences','globals'));
  }

  public function newstype($newstype)
  {
    $news_type = NewsTypeModel::where('uri', $newstype)->first();
    // dd($news_type);
    // $type_title = $news_type['news_type'];
    $newstype_id = $news_type['id'];
    $data = NewsTypeModel::find($newstype_id)->news()->where(['status' => '1'])->orderBy('ordering', 'desc')->paginate(4);
    $fresh_news = NewsModel::where(['status' => '1'])->orderBy('id', 'desc')->take(6)->get();
    // if ($news_type->id == '93') {
    //   return view('themes.default.video', compact('data', 'type_title', 'newstype_id', 'news_type', 'fresh_news'));
    // }
    $trending_news = NewsModel::where(['status' => '1'])->orderBy('visiter', 'desc')->take(5)->get();
    return view("themes.default.$news_type->template", compact('trending_news','data', 'newstype_id', 'news_type', 'fresh_news'));
  }

  public function latest_news()
  {
    $data = NewsModel::where(['status' => '1','is_specialnews' => "1"])->orderBy('ordering', 'desc')->paginate(4);
    $latest_news_type_data = [
      'news_type' => 'Latest_news',
      'meta_keyword' => '',
      'meta_description' => '',
      
    ];
    // Convert the array into a model instance
    $news_type = new NewsTypeModel($latest_news_type_data);
    $trending_news = NewsModel::where(['status' => '1'])->orderBy('visiter', 'desc')->take(5)->get();
    return view("themes.default.news-list", compact('data', 'news_type','trending_news'));
  }


    // Old Detail page function
  public function newsdetail($newstype, $year, $month, $day, $uri)
  {
    $uri_1 = NewsTypeModel::where('uri', $newstype)->first();
    $type_title = $uri_1['news_type'];
    $newstype_id = $uri_1['id'];
    $related_news = NewsTypeModel::find($newstype_id)->news()->orderBy('ordering', 'desc')->limit(6)->get();
    $uri = explode('.', $uri);
    $_uri = $uri[0];
    $data = NewsModel::with('multiimages')->where('uri', $_uri)->first();
    if ($data->id) {
      $visiter = $data->visiter + 1;
      DB::table('cl_news')
        ->where('id', $data->id)
        ->update(['visiter' => $visiter]);
    }
    $comments = CommentModel::where(['news_id' => $data->id, 'status' => 1])->get();
    $writer_id = $data['content_writer'];
    $writer_news = NewsModel::where(['status' => '1', 'content_writer' => $writer_id])->orderBy('ordering', 'desc')->take(6)->get();
    $trending_news = NewsModel::where(['status' => '1'])->where('id', "!=", $data->id)->orderBy('visiter', 'desc')->take(5)->get();
    
    // dd($data);
    return view('themes.default.single', compact('type_title','trending_news','data', 'related_news', '_uri', 'comments', 'writer_news'));
  }
  
  //   This is for the url to take slug
  public function newsdetail_new($newstype, $slug)
  {
    $uri_1 = NewsTypeModel::where('uri', $newstype)->first();
    $type_title = $uri_1['news_type'];
    $newstype_id = $uri_1['id'];
    $related_news = NewsTypeModel::find($newstype_id)->news()->orderBy('ordering', 'desc')->limit(6)->get();
    $data = NewsModel::with('multiimages')->where('slug', $slug)->first();
    $_uri = $data->uri;
    if ($data->id) {
      $visiter = $data->visiter + 1;
      DB::table('cl_news')
        ->where('id', $data->id)
        ->update(['visiter' => $visiter]);
    }
    $comments = CommentModel::where(['news_id' => $data->id, 'status' => 1])->get();
    $writer_id = $data['content_writer'];
    $writer_news = NewsModel::where(['status' => '1', 'content_writer' => $writer_id])->orderBy('ordering', 'desc')->take(6)->get();
    $trending_news = NewsModel::where(['status' => '1'])->where('id', "!=", $data->id)->orderBy('visiter', 'desc')->take(5)->get();
    
    // dd($data,$newstype, $slug );
    return view('themes.default.single', compact('type_title','trending_news','data', 'related_news', '_uri', 'comments', 'writer_news'));
  }

  /***********************************
   ******** Root Navigation ***********
   ************************************/

  public function sendmail()
  {
    $data = SettingModel::where('id', 1)->first();
    Mail::to($data->email_primary)->send(new SendMail());
    return redirect()->back()->with('message', 'Contact message successfully sent.');
  }

  private function news_block_one($id, $limit)
  {
    $newstype_id = $id;
    $data = NewsTypeModel::find($newstype_id)->news()->where('is_headline', '0')->where('is_breaking_news', '0')->orderBy('ordering', 'desc')->limit($limit)->get();
    return $data;
  }

  private function news_block_one1($newstype, $limit)
  {
    $news = NewsModel::orderBy('ordering', 'desc')->limit(1)->get();
    $data  = array();
    $i = 1;
    foreach ($news as $row) {
      $type = explode(',', $row->news_type);
      if (in_array($newstype, $type)) {
        $data[] = $row;
        if ($i >= 1) {
          continue;
        }
      }
      $i++;
    }
    return $data;
  }

  public function content_search(Request $request)
  {
    if ($request->has('content_search')) {
      $content_search = $request->content_search;
      $data = NewsModel::where('status',1)->where('news_title', 'like', '%' . trim($content_search) . '%')->orWhere('news_content', 'like', '%' . trim($content_search) . '%')->paginate(10);
      return view('themes.default.search', compact('data','content_search'));
    }
  }

  public function posttypedetail($uri)
  {
    if (!check_posttype_uri($uri)) {
      abort(404);
    }
    // $data = PostTypeModel::where('uri', $uri)->orWhere('page_key', $uri)->first();
    $data = PostTypeModel::where('uri', $uri)->first();
    // $data_child = PostModel::where('post_parent', $data['id'])->paginate(12);
    $data_child = PostModel::where(['post_type' => $data->id,'post_parent' => 0, 'status'=>1])->orderBy('post_order','asc')->paginate(12);
    $post_id = $data->id;
    $documents = PostDocModel::where('post_id', $data['id'])->orderBy('ordering', 'desc')->paginate(10);
    $category = PostCategoryModel::all();
    $setting = SettingModel::where('id',1)->first();
    return view('themes.default.' . $data['template'] . '', compact('data', 'data_child', 'documents', 'category', 'setting'));
  }

  public function pagedetail($uri)
  {
    if (!check_uri($uri)) {
      abort(404);
    }
    $data = PostModel::where('uri', $uri)->orWhere('page_key', $uri)->first();
    $tmpl['template'] = 'single';
    if ($tmpl['template']) {
      $data['template'] = $data['template'];
    }

    $data_child = PostModel::where('post_parent', $data['id'])->paginate(12);
    $post_id = $data->id;
    $documents = PostDocModel::where('post_id', $data['id'])->orderBy('ordering', 'desc')->paginate(10);
    $category = PostCategoryModel::all();

    return view('themes.default.' . $data['template'] . '', compact('data', 'data_child', 'documents', 'category'));
  }

  public function pagedetail_child($parenturi, $uri)
  {
    $data = PostModel::where('uri', $uri)->orWhere('page_key', $uri)->first();
    $tmpl['template'] = 'single';
    if ($tmpl['template']) {
      $data['template'] = $data['template'];
    }
    $data_child = PostModel::where('id', $data['post_parent'])->first();
    if ($data_child) {

      $data['template'] = $data_child['template_child'];
    }

    $data_child2 = PostModel::where('post_parent', $data['id'])->paginate(12);
    $post_id = $data->id;
    $downloads = PostDocModel::where('post_id', $post_id)->get();

    return view('themes.default.' . $data['template'] . '', compact('data', 'data_child', 'data_child2', 'downloads'));
  }


  public function add_comments(Request $request)
  {
    $news = NewsModel::find($request->id);
    $comment = new CommentModel();
    $comment->comment = $request->comment;
    $news->comments()->save($comment);
    return redirect()->back();
  }

  public function profile($uri)
  {
    $id = ContentWriterModel::where('uri', $uri)->first()->id;
    $data = NewsModel::where(['status' => '1', 'content_writer' => $id])->orderBy('ordering', 'desc')->paginate(12);
    $writer = ContentWriterModel::where('id', $id)->first();
    return view('themes.default.profile', compact('data', 'writer'));
  }

  //By Sangam starts
  public function filter_tags($title)
  {
    $tag = Tag::where('title', $title)->first();
    if($tag->status == 1){
      $content_search = format_tags($tag->title);
      $tag_title = '# '.format_tags($tag->title);
      $data = $tag->news()->where('status',1)->paginate(10);
      return view('themes.default.search',compact('data','content_search','tag_title'));
    }
    else{
      abort(404);
    }
  }

  public function sort_comments(Request $request, $id)
  {
    $data = get_news_active_comments($id, $request->sort);
    return view('components.comment_list', ['comments' => $data])->render();
  }
  //By Sangam edns
}
