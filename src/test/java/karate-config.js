function fn() {
  var env = karate.env;
  if (!env) env = 'dev';

  var config = {
    env: env,
    apiPetStore: 'https://petstore.swagger.io/v2'
  };

  if (env == 'dev') {
    config.apiPetStore = 'https://petstore.swagger.io/v2';
  } else if (env == 'cert') {
    config.apiPetStore = 'https://petstore.swagger.io/v2';
  }

  karate.log('karate.env:', env);
  karate.log('apiPetStore:', config.apiPetStore);
  return config;
}