<?php
use App\Http\Controllers\FrontendControllers\FrontpageController;

Route::get('/', 'FrontendControllers\FrontpageController@index')->name('home');
// Auth::routes();
// Route::get('rssfeed', 'RssFeedController@feed');
/* Authentication Routes... */
Route::get('adminisclient', 'Auth\LoginController@showLoginForm')->name('login');
Route::post('adminisclient', 'Auth\LoginController@login');
Route::post('logout', 'Auth\LoginController@logout')->name('logout');

//================================= Frontend Routes ============================//
Route::redirect('/dashboard', '/admin/dashboard', 301);
Route::get('/hashtags/{title}', [FrontpageController::class, 'filter_tags'])->name('filter.tags');
Route::get('/sort-comments/{id}', [FrontpageController::class, 'sort_comments'])->name('sort.comments');
Route::post('/comments/add', 'AdminControllers\Comments\CommentController@store')->name('front.comments.store');

Route::get('post/page/{uri}.html', 'FrontendControllers\FrontpageController@posttypedetail')->name('page.posttypedetail');
Route::get('page/contentsearch', 'FrontendControllers\FrontpageController@content_search')->name('page.content_search');
Route::get('page/latest_news', 'FrontendControllers\FrontpageController@latest_news')->name('news.latest');
Route::get('page/{newstype}', 'FrontendControllers\FrontpageController@newstype')->name('news.newstype');
//Route::get('{newstype}/{newscategory}','FrontendControllers\FrontpageController@newscategory')->name('news.newscategory');
Route::get('{newstype}/{year}/{month}/{day}/{uri}.html', 'FrontendControllers\FrontpageController@newsdetail')->name('news.newsdetail');
Route::get('news/{newstype}/{slug}', 'FrontendControllers\FrontpageController@newsdetail_new')->name('news.newsdetails');


Route::get('page/{uri}.html', 'FrontendControllers\FrontpageController@pagedetail')->name('page.pagedetail');
Route::get('page/{parenturi}/{uri}.html', 'FrontendControllers\FrontpageController@pagedetail_child')->name('page.pagedetail_child');
Route::get('{newstype}/test', 'FrontendControllers\FrontpageController@test');
//profile
Route::get('profile/{uri}.html', 'FrontendControllers\FrontpageController@profile')->name('page.profile');

//Comments
Route::post('page/add_comments', 'FrontendControllers\FrontpageController@add_comments')->name('add_comments');

// Send Mail
Route::post('contact/sendmail', 'FrontendControllers\FrontpageController@sendmail')->name('sendmail');



Route::group(['prefix' => 'laravel-filemanager', 'middleware' => ['web', 'auth']], function () {
	\UniSharp\LaravelFilemanager\Lfm::routes();
});

// Route::group(['prefix' => 'laravel-filemanager', 'middleware' => ['web', 'auth']], function () {
//     \UniSharp\LaravelFilemanager\Lfm::routes(['as' => 'filemanager.']);
// });

// Route::group(['middleware' => 'auth'], function () { // auth middleware is important!
//     \UniSharp\LaravelFilemanager\Lfm::routes();
// });

//================================= Backend Routes ============================//
Route::middleware(['auth'])->group(function () {
	Route::get('admin/dashboard', 'DashboardController@index')->name('dashboard');
	Route::get('admin-user', 'AdminControllers\Members\UserController@admin_user');
	Route::get('agent-user', 'AdminControllers\Members\UserController@agent_user');

	Route::resources([
		'admin/adminmenu' => 'AdminControllers\AdminMenu\AdminMenuController',
		'admin/user' => 'AdminControllers\Members\UserController',
		'admin/member' => 'AdminControllers\Members\MemberController',
		'admin/role' => 'AdminControllers\Members\RoleController',
		'admin/banner' => 'AdminControllers\Banners\BannerController',
		'admin/settings' => 'AdminControllers\Settings\SettingController',
		'admin/postcategory' => 'AdminControllers\Posts\PostCategoryController',
		'admin/newstype' => 'AdminControllers\News\NewsTypeController',
		'admin/newscategory' => 'AdminControllers\News\NewsCategoryController',
		'admin/author' => 'AdminControllers\Authors\AuthorController',
		'admin/contentwriter' => 'AdminControllers\News\ContentWriterController',
		'admin/teamcategory' => 'AdminControllers\News\teamcategoryController',
		'admin/media' => 'AdminControllers\Medias\MediaController',
		'admin/tags' => 'AdminControllers\Tags\TagsController',
		'admin/comments' => 'AdminControllers\Comments\CommentController',
		'admin/advertisement' => 'AdminControllers\Advertisement\AdvertisementController',
	]);

	Route::get('admin/teamcategory/{id}/delete', 'AdminControllers\News\teamcategoryController@destroy');

	Route::get('admin/permissionedit/{user}', 'AdminControllers\Members\UserController@permission_edit')->name('user.permissionEdit');;
	Route::put('admin/permissionedit/{user}', 'AdminControllers\Members\UserController@permission_update')->name('user.permissionUpdate');;

	Route::get('admin/assignroles/{id}', 'AdminControllers\Members\UserController@assign_roles')->name('user.assignroles');
	Route::put('admin/assignroles/{user}', 'AdminControllers\Members\UserController@update_roles')->name('user.update_roles');

	Route::get('admin/assignnewstype/{id}', 'AdminControllers\Members\UserController@assign_newstype')->name('user.assign_newstype');
	Route::put('admin/assignnewstype/{user}', 'AdminControllers\Members\UserController@update_newstype')->name('user.update_newstype');

	Route::get('admin/userprofile', 'AdminControllers\Members\UserController@userprofile')->name('admin.userprofile');
	Route::put('admin/update_password', 'AdminControllers\Members\UserController@update_password')->name('admin.update_password');
	Route::get('admin/changepassword', 'AdminControllers\Members\UserController@changepassword')->name('admin.changepassword');

	// For posttype
	Route::get('type/{posttype}', 'AdminControllers\Posts\PostTypeController@index')->name('type.posttype.index');
	Route::get('type/{posttype}/create', 'AdminControllers\Posts\PostTypeController@create')->name('type.posttype.create');
	Route::post('type/{posttype}/store', 'AdminControllers\Posts\PostTypeController@store')->name('type.posttype.store');
	Route::post('type/{posttype}/{id}', 'AdminControllers\Posts\PostTypeController@update')->name('type.posttype.update');
	Route::get('type/{posttype}/{id}/edit', 'AdminControllers\Posts\PostTypeController@edit')->name('type.posttype.edit');
	Route::delete('type/{posttype}/{id}', 'AdminControllers\Posts\PostTypeController@destroy')->name('type.posttype.destroy');
	Route::delete('delete_posttype_thumb/{id}', 'AdminControllers\Posts\PostTypeController@delete_posttype_thumb')->name('posttype.delete.thumb');

	// For post
	Route::get('editor/{post}', 'AdminControllers\Posts\PostController@index')->name('editor.post.index');
	Route::get('editor/{post}/create', 'AdminControllers\Posts\PostController@create')->name('editor.post.create');
	Route::post('editor/{post}/store', 'AdminControllers\Posts\PostController@store')->name('editor.post.store');
	Route::put('editor/{post}/{id}', 'AdminControllers\Posts\PostController@update')->name('editor.post.update');
	Route::get('editor/{post}/{id}/edit', 'AdminControllers\Posts\PostController@edit')->name('editor.post.edit');
	Route::get('editor/{post}/{id}', 'AdminControllers\Posts\PostController@childlist')->name('post.childlist');
	Route::delete('editor/{post}/{id}', 'AdminControllers\Posts\PostController@destroy')->name('editor.post.destroy');
	Route::delete('delete_post_thumb/{id}',  'AdminControllers\Posts\PostController@delete_post_thumb')->name('post.delete.thumb');
	Route::delete('delete_cover/{id}', 'AdminControllers\Posts\PostController@delete_cover');
	Route::delete('delete_icon/{id}', 'AdminControllers\Posts\PostController@delete_icon');
	Route::delete('delete_thumb/{id}', 'AdminControllers\Posts\AssociatedPostController@delete_thumb');

	// for post category
	Route::delete('admin/delete_category_thumb/{id}', 'AdminControllers\Posts\PostCategoryController@delete_category_thumb');
	Route::delete('delete_thumbnail/{id}', 'AdminControllers\Medias\MediaController@delete_thumbnail');

	// Upload multiple document 
	Route::get('doc/multipledocument/{post_id}', 'AdminControllers\Posts\PostDocController@index')->name('doc.multipledocument');
	Route::get('doc/multipledocument/{post_id}/create', 'AdminControllers\Posts\PostDocController@create');
	Route::post('doc/multipledocument/store', 'AdminControllers\Posts\PostDocController@store')->name('multipledocument.store');
	Route::get('doc/multipledocument/{post_id}/{id}/edit', 'AdminControllers\Posts\PostDocController@edit');
	Route::post('doc/multipledocument/{post_id}', 'AdminControllers\Posts\PostDocController@update');
	Route::delete('doc/deleterow/{id}', 'AdminControllers\Posts\PostDocController@destroy');
	Route::delete('doc/multipledocument/{id}', 'AdminControllers\Posts\PostDocController@delete_doc_file');
	Route::delete('doc/doc_thumb/{id}', 'AdminControllers\Posts\PostDocController@delete_doc_thumb');

	// Upload multiple image 
	Route::get('admin/multiplephoto/{post_id}', 'AdminControllers\Posts\PostImageController@upload_form')->name('admin.multiplephoto');
	Route::post('multiplephoto/store', 'AdminControllers\Posts\PostImageController@store')->name('multiplephoto.store');
    Route::get('admin/multiplephoto/{post_id}/{id}/edit', 'AdminControllers\Posts\PostImageController@edit')->name('edit.multiplephoto');
    Route::put('admin/multiplephoto/{id}', 'AdminControllers\Posts\PostImageController@update')->name('multiplephoto.update');
	Route::delete('adminimg/multiplephoto/{id}', 'AdminControllers\Posts\PostImageController@destroy');

	// Upload multiple video
	Route::get('admin/multiplevideo/{post_id}', 'AdminControllers\Posts\MultipleVideoController@index');
	Route::get('admin/multiplevideo/{post_id}/create', 'AdminControllers\Posts\MultipleVideoController@create');
	Route::get('admin/multiplevideo/{post_id}/{id}/edit', 'AdminControllers\Posts\MultipleVideoController@edit');
	Route::post('admin/multiplevideo', 'AdminControllers\Posts\MultipleVideoController@store');
	Route::put('admin/multiplevideo/{post_id}', 'AdminControllers\Posts\MultipleVideoController@update');
	Route::delete('admin/multiplevideo/{id}', 'AdminControllers\Posts\MultipleVideoController@destroy');

	View::composer(['*'], function ($view) {
		$newstype = App\Models\News\NewsTypeModel::orderBy('ordering', 'asc')->get();
		$view->with('newstype', $newstype);
	});

	View::composer(['*'], function ($view) {
		$posttype = App\Models\Posts\PostTypeModel::orderBy('ordering', 'asc')->get();
		$view->with('posttype', $posttype);
	});

	// For News
	Route::get('admin/type/{type?}', 'AdminControllers\News\NewsController@news_list')->name('news.list');
	Route::get('admin/type/{type?}/create', 'AdminControllers\News\NewsController@create')->name('news.create');
	Route::post('admin/type/{type?}/store', 'AdminControllers\News\NewsController@store')->name('news.store');
	Route::get('admin/type/{type?}/{id}/edit', 'AdminControllers\News\NewsController@edit')->name('news.edit');
	Route::put('admin/type/{type?}/{id}', 'AdminControllers\News\NewsController@update')->name('news.update');
	Route::delete('admin/type/{type?}/{id}', 'AdminControllers\News\NewsController@destroy');
	Route::get('admin/all-news', 'AdminControllers\News\NewsController@all_list')->name('all.news');
	Route::delete('delete_news_thumbnail/{id}', 'AdminControllers\News\NewsController@delete_news_thumbnail');
	Route::delete('delete_news_banner/{id}', 'AdminControllers\News\NewsController@delete_news_banner');
	Route::get('admin/newstype/{id}/child', 'AdminControllers\News\NewsTypeController@listchild')->name('news.listchild');

	Route::post('admin/type/{type?}/{id}/newsstatus', 'AdminControllers\News\NewsController@news_status');

	//
	Route::get('admin/headlines', 'AdminControllers\News\NewsController@headlines')->name('news.headlines');
	Route::get('admin/breaking-news', 'AdminControllers\News\NewsController@breaking_news')->name('news.breaking-news');
	Route::get('admin/pending-news', 'AdminControllers\News\NewsController@pending_news')->name('news.pending-news');
	Route::get('admin/draft-news', 'AdminControllers\News\NewsController@draft_news')->name('news.draft-news');
	Route::post('admin/adertisement/statusupdate/{id}', 'AdminControllers\Advertisement\AdvertisementController@update_staus')->name('news.advertise.status');
});
