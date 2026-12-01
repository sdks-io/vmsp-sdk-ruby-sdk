Gem::Specification.new do |s|
  s.name = 'vmsp-sdk'
  s.version = '1.0.0'
  s.summary = 'SDK for Shell VMSP API'
  s.description = 'SDK for Shell VMSP API'
  s.authors = ['APIMatic Developer']
  s.email = ['developer@apimatic.io']
  s.homepage = 'https://developer.shell.com/'
  s.licenses = ['MIT']
  s.metadata  = {
}

  s.add_dependency('apimatic_core_interfaces', '~> 0.2.3')
  s.add_dependency('apimatic_core', '~> 0.3.20')
  s.add_dependency('apimatic_faraday_client_adapter', '~> 0.1.6')
  s.required_ruby_version = ['>= 2.6']
  s.files = Dir['{bin,lib,man,test,spec}/**/*', 'README*', 'LICENSE*']
  s.require_paths = ['lib']
end
