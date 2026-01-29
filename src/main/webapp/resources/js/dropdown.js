$(function(){

    $('#main-menu > li').mouseenter(function(){
        $(this).find('.sub-menu').stop().fadeIn();
    });

    $('#main-menu > li').mouseleave(function(){
        $(this).find('.sub-menu').stop().fadeOut();
    });

});