require 'socket'
require 'uri'

class Controller
  def initialize(port = 3000)
    @port = port
    @server = TCPServer.new(@port)
    puts "Server running on http://localhost:#{@port}"
  end

  def start
    loop do
      client = @server.accept
      request = client.gets
      
      if request&.start_with?('GET')
        handle_get_request(client, request)
      else
        send_response(client, 404, 'Not Found')
      end
      
      client.close
    end
  end

  private

  def handle_get_request(client, request)
    path = request.split(' ')[1]
    
    case path
    when '/'
      serve_file(client, "")
    when '/api/status'
      send_response(client, 200, '{"status": "ok"}', 'application/json')
    when %r{^/file/(.+)}
      file_path = $1
      serve_file(client, file_path)
    else
      send_response(client, 404, 'Not Found')
    end
  end

  def serve_file(client, file_path)
    # Decode URL-encoded path
    decoded_path = URI.decode_www_form_component(file_path)
    puts "Decoded path: #{decoded_path}"
    full_path = File.join(Dir.pwd, decoded_path)
    puts "Full path: #{full_path}"
    
    if File.exist?(full_path)
      begin
        if File.directory?(full_path)
            children = Dir.children(full_path)
            children = children.map { |child| "<a href='/file/#{URI.encode_www_form_component(decoded_path + "/" + child)}'>#{child}</a>" }
            children.unshift("<a href='/file/..'>..</a>")
            send_response(client, 200, children.join("<br>"), "text/html")
            return
        end
        content = File.read(full_path)
        content_type = get_content_type(full_path)
        send_response(client, 200, content, content_type)
      rescue => e
        send_response(client, 500, "Error reading file: #{e.message}")
      end
    else
      send_response(client, 404, 'File not found')
    end
  end

  def get_content_type(file_path)
    case File.extname(file_path).downcase
    when '.html', '.htm'
      'text/html'
    when '.css'
      'text/css'
    when '.js'
      'application/javascript'
    when '.json'
      'application/json'
    when '.png'
      'image/png'
    when '.jpg', '.jpeg'
      'image/jpeg'
    when '.gif'
      'image/gif'
    when '.txt'
      'text/plain'
    when '.rb'
      'text/plain'
    else
      'application/octet-stream'
    end
  end

  def send_response(client, status, body, content_type = 'text/plain')
    status_text = case status
                  when 200 then 'OK'
                  when 403 then 'Forbidden'
                  when 404 then 'Not Found'
                  when 500 then 'Internal Server Error'
                  else 'Unknown'
                  end
    
    response = "HTTP/1.1 #{status} #{status_text}\r\n"
    response += "Content-Type: #{content_type}\r\n"
    response += "Content-Length: #{body.length}\r\n"
    response += "\r\n"
    response += body
    
    client.print response
  end
end

Controller.new.start
