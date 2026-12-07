// sec = 0
// exec = 1
// it = 2
// janitor = 3

init()
{   
    replacefunc(maps\mp\zombies\_util::givecustomcharactersdefault, ::replaced_givecustomcharactersdefault);
    replaced_givecustomcharactersdefault();
    iPrintLn("Script passed with no error");
}

replaced_givecustomcharactersdefault()
{
    var_2 = maps\mp\zombies\_util::selectcharacterindextouse( 1 );
    var_3 = 1;
    print(self.characterindex);

    if ( var_2 == -1 )
    {
        var_3 = 0;
        var_2 = 0;
        self.characterindex = 0;
    }

    if ( var_3 )
    {
        var_1 = "ui_zm_character_" + var_2;
        setomnvar( var_1, self getentitynumber() );
        var_4 = "ui_zm_character_" + var_2 + "_alive";
        setomnvar( var_4, 0 );
        thread maps\mp\zombies\_util::resetcharacterondisconnect( var_1, var_4, var_2 );
    }

    maps\mp\zombies\_util::setcustomcharacter( var_2, 0 );
    maps\mp\zombies\_util::setcharacteraudio( var_2 );
}
