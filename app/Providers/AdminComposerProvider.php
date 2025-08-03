<?php

namespace App\Providers;

use Illuminate\Support\ServiceProvider;

class AdminComposerProvider extends ServiceProvider
{
    /**
     * Bootstrap the application services.
     *
     * @return void
     */
    public function boot()
    {
        //
    }

    /**
     * Register the application services.
     *
     * @return void
     */
    public function register()
    {
        $this->composeMenu();
    }

    public function composeMenu(){
        //   view()->composer('admin.master','App\Http\ViewComposers\AdminComposer');
    }
}
