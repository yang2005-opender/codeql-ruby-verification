# frozen_string_literal: true

require 'sinatra'

get '/ping' do
  host = params['host']
  system("ping -c 1 #{host}")
  "Checked: #{host}"
end
