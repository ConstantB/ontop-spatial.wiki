[QueryItem="Store Description"]
PREFIX : <http://meraka/moss/exampleBooks.owl#>

select ?x ?y ?z 
where {?x a :Store; 
                  :name ?y;
                  :address ?z
}

[QueryItem="Athesia sales"]
PREFIX : <http://meraka/moss/exampleBooks.owl#>

select ?title 
where {?x a :Store;
                 :sells ?y ;
                 :name 'Athesia' .
             ?y a :Book;
                 :title ?title .
}
