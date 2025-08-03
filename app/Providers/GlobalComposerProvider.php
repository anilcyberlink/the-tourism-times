<?php

namespace App\Providers;

use Illuminate\Support\ServiceProvider;
use Illuminate\Support\Facades\View;
use App\Models\News\NewsModel;

class GlobalComposerProvider extends ServiceProvider
{
    /**
     * Register services.
     */
    public function register(): void
    {
        //
    }

    /**
     * Bootstrap services.
     */
    public function boot(): void
    {
        View::composer('*', function($view) {
            // $view->with('trending_news', NewsModel::where(['status' => '1'])->orderBy('visiter', 'desc')->take(5)->get());
            // $view->with('headline_news', NewsModel::where('is_headline','1')->orderBy('ordering','desc')->take(3)->get());
        });
    }
}
