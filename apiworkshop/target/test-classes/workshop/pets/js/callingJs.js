function g() {
    return {
        getSum: function(a, b){return a + b},
        getSub: function(a, b){return a - b},
        getDiv: function(a, b){return a/b},
        getMod: function(a, b){return a%b},
        getPow: function(a, b){return Math.pow(a, b)},
        getSqrt: function(a){return Math.sqrt(a)},
        getMult: function(a, b){return a*b},
        genID: function(user, n){
            const idgen = '' + Math.floor(Math.random() * 100000000);
            if(n==0){
                var ran = '' + Math.floor(Math.random() * 10000000000);
                while(ran.length < 10){
                    ran = '0' + ran;
                }
                var passf = '';
                var pass1 = user.firstName.toUpperCase().slice(0,2);
                var pass2 = user.lastName.toLowerCase().slice(0,2)
                
                while(true){
                    var asci = Math.floor(Math.random() * 100);
                    if(asci>32){
                        if(asci<57 && asci>48){
                            continue;
                        } else if(asci<90 && asci>65){
                            continue;
                        } else {
                            passf = pass1 + String.fromCharCode(asci) + pass2 + asci;
                            return {phone:ran, password: passf, id: idgen};
                        }
                    }
                }
            } else if (n==1) {
                return {id: idgen}
            }
        }
    };
}