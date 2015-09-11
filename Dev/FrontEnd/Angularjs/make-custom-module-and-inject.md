# Write custom module for AngularJS

[ref](http://stackoverflow.com/questions/19109291/write-custom-module-for-angularjs#answer-19109845)

```
// 1. define the module and the other module dependencies (if any)
angular.module('myModuleName', ['dependency1', 'dependency2'])

// 2. set a constant
    .constant('MODULE_VERSION', '0.0.3')

// 3. maybe set some defaults
    .value('defaults', {
        foo: 'bar'
    })

// 4. define a module component
    .factory('factoryName', function() {/* stuff here */})

// 5. define another module component
    .directive('directiveName', function() {/* stuff here */})
;// and so on
```

```
// add a new component to your module 
angular.module('myModuleName').controller('controllerName', function() {
    /* more stuff here */
});
```

```
angular.module('myApp', ['myModuleName']);
```