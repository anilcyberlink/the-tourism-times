</main>
<footer class="">
   <div class="uk-footer-top">
      <div class="uk-container uk-container-center">
         <div class="uk-grid-divider   uk-grid-match uk-grid-small" uk-grid>
            <div class="uk-width-expand@m uk-text-center">
             <div> <img src="{{ asset('themes-assets/images/logo.png')}}" alt="white-logo" style="height:110px;"></div>
               <div class="uk-margin-top uk-margin-small-bottom">
                  <a href="{{$setting->facebook_link}}" class="uk-icon-button uk-icon-nav  uk-margin-small-right bg-primary uk-text-white" uk-icon="icon: facebook; ratio: 0.9;"></a>
                  <a href="{{$setting->twitter_link}}" class="uk-icon-button uk-icon-nav uk-margin-small-right bg-primary uk-text-white" uk-icon="icon: twitter; ratio: 0.8;"></a>
                  <a href="{{$setting->youtube_link}}" class="uk-icon-button uk-icon-nav uk-margin-small-right bg-primary uk-text-white" uk-icon="icon: youtube; ratio: 0.8;"></a>
                  <a href="{{$setting->google_link}}" class="uk-icon-button  uk-icon-nav bg-primary uk-text-white" uk-icon="icon: google; ratio: 0.8;"></a>
               </div>
            </div>
            <div class="uk-width-1-3@m uk-footer-grid ">
               <div class="first footeraddress">
                  <h1 class="uk-h5 uk-text-bold uk-margin-small-bottom">Know Your T3 </h1>
                  <div>
                     @if($postTypes->count() > 0)
                        <ul class="uk-list-contact">
                           @foreach($postTypes as $item)
                              <li><a href="{{route('page.posttypedetail',$item->uri)}}"><span uk-icon="icon: chevron-double-right"></span>{{$item->post_type}}</a></li>
                           @endforeach
                        </ul>
                     @endif
                  </div>
               </div>
            </div>
            <div class="uk-width-1-3@m uk-footer-grid">
               <div class="first footeraddress uk-text-left ">
                  <h1 class="uk-h5 uk-text-bold uk-margin-small-bottom"> REACH OUT TO US </h1>
                  <div class="uk-grid uk-grid-width-medium-1-2  ">
                     <div>
                        <ul class="uk-list-contact">
                           <ul class="uk-list-contact">
                              <li><a href="https://maps.google.com/?q={{$setting->address}}">{{$setting->address}}</a></li>
                              <li><a href="tel:{{$setting->phone}}">{{$setting->phone}}</a>,<a href="tel:{{$setting->phone2}}">{{$setting->phone2}}</a></li>
                              <li><a href="mailto:{{$setting->email_primary}}">{{$setting->email_primary}}</a></li>

                           </ul>

                        </ul>
                     </div>
                  </div>
               </div>
            </div>
         </div>
      </div>
   </div>
   <div class="uk-footer-bottom uk-padding-small">
      <div class="uk-container">
         <div class="uk-grid-expand uk-margin-medium uk-grid" uk-grid="">
            <div class="uk-grid-item-match uk-flex-middle uk-width-expand@m uk-first-column">
               <div class="uk-panel uk-width-1-1">
                  <div class="uk-panel uk-text-small uk-text-white uk-margin uk-text-left@m uk-text-center">
                     <!-- © All rights reserved. Powered by <a  href="https://www.cyberlink.com.np/" target="_blank" class="uk-text-white uk-text-underline">Cyberlink</a>. -->
                      {{$setting->copyright_text}}
                  </div>
               </div>
            </div>
            <div class="uk-grid-item-match uk-flex-middle uk-width-expand@m">
               <div class="uk-panel uk-width-1-1">
                  <div class="uk-margin uk-text-right@m uk-text-center">
                     <div class="uk-child-width-expand@m uk-grid-collapse uk-flex-inline uk-flex-middle uk-grid" uk-grid="">
                        <div>
                           <a href="#" uk-totop="" uk-scroll="" class="uk-icon uk-totop">
                           </a>
                        </div>
                        <div class="uk-flex-first@m uk-width-auto@m uk-first-column">
                           <div class="uk-title uk-text-white uk-margin-right">Back to Top</div>
                        </div>
                     </div>
                  </div>
               </div>
            </div>
         </div>
      </div>
   </div>
</footer>

<script src="{{ asset('themes-assets/js/app.js')}}"></script>
<script src="{{ asset('themes-assets/js/main.js')}}"></script>
</body>
</html>