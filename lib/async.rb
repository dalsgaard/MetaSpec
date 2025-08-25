require_relative 'spec'

using SpecRefinements

module Async
  class ReferenceObject
    field :ref, required: true, property: :$ref
  end

  class ServerObject
    fields :host, :protocol, :protocol_version?, :pathname?
    fields :title?, :summary?, :description?
  end

  class ContactObject
    fields :name?, :url?, :email?
  end

  class LicenseObject
    fields :name, :url?
  end

  class InfoObject
    fields :title, :version, :description?, :terms_of_service?
    objects contact: ContactObject, license: LicenseObject

    alias desc description
  end

  class AsyncApiObject
    fields :asyncapi, :id?
    objects info: InfoObject
  end

  init_spec AsyncApiObject
end
