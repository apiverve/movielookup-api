# frozen_string_literal: true

Gem::Specification.new do |spec|
  spec.name          = "apiverve_movielookup"
  spec.version       = "1.2.7"
  spec.authors       = ["APIVerve"]
  spec.email         = ["hello@apiverve.com"]

  spec.summary       = "Movie Lookup API - Ruby Client"
  spec.description   = "Movie Lookup returns the record of a film from its title, IMDb id or Wikidata id: release year and date, runtime, genres, countries, languages, director and cast. Paid plans add writers, producers, composer, cinematographer, editor, studios, distributors, awards, box office, budget, filming locations, franchise links and a 0-100 movie rating with acclaim and popularity scores. Covers about 450,000 films and filmed works: features, animation, documentaries, shorts, TV films, music videos and more."
  spec.homepage      = "https://apiverve.com/marketplace/movielookup?utm_source=ruby&utm_medium=referral&utm_content=homepage"
  spec.license       = "MIT"
  spec.required_ruby_version = ">= 2.7.0"

  spec.metadata["homepage_uri"] = spec.homepage
  spec.metadata["source_code_uri"] = "https://github.com/apiverve/movielookup-API/tree/main/ruby"
  spec.metadata["changelog_uri"] = "https://apiverve.com/changelog"
  spec.metadata["documentation_uri"] = "https://docs.apiverve.com/ref/movielookup"

  spec.files = Dir.glob("{lib}/**/*") + %w[README.md LICENSE]
  spec.require_paths = ["lib"]

  spec.add_dependency "faraday", ">= 1.0", "< 3.0"
  spec.add_dependency "faraday-multipart", "~> 1.0"
  spec.add_dependency "json", "~> 2.0"
end
