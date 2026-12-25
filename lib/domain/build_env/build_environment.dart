var _baseUrl = '';
var environment = '';

enum Environment { dev, prod }

late Map<String, dynamic> _config;
late Map<String, dynamic> _configEnv;

void setBuildEnvironment(Environment env) {
  switch (env) {
    case Environment.dev:
      _config = devConstants;
      _configEnv = devConst;
      break;
    case Environment.prod:
      _config = prodConstants;
      _configEnv = prodConst;
      break;
  }
}

dynamic get apiBaseUrl {
  return _config[_baseUrl];
}

dynamic getRequestedURL(String reqUrl) {
  return _config[_baseUrl];
}


dynamic get appEnvironment {
  return _configEnv[environment];
}

Map<String, dynamic> devConstants = {_baseUrl: "https://admin.leargn.com/"};

Map<String, dynamic> prodConstants = {_baseUrl: "https://admin.leargn.com/"};


Map<String, dynamic> devConst = {environment: "dev"};
Map<String, dynamic> prodConst = {environment: "prod"};
