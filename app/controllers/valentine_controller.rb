# frozen_string_literal: true

class ValentineController < ApplicationController
  skip_before_action :verify_authenticity_token, only: :video

  def index
  end

  def yes
  end

  def no
  end

  def video
    path = Rails.root.join("public", "videos", "happy_couple.mp4")
    unless File.file?(path)
      head :not_found
      return
    end

    file_size = File.size(path)
    response.headers["Accept-Ranges"] = "bytes"
    response.headers["Content-Type"] = "video/mp4"
    response.headers["Content-Disposition"] = "inline"
    response.headers["Cache-Control"] = "public, max-age=3600"

    range_header = request.headers["HTTP_RANGE"]
    if range_header.present?
      match = range_header.match(/bytes=(\d+)-(\d*)/)
      if match
        start_byte = match[1].to_i
        end_byte = match[2].present? ? match[2].to_i : file_size - 1
        end_byte = [end_byte, file_size - 1].min
        length = end_byte - start_byte + 1

        response.headers["Content-Range"] = "bytes #{start_byte}-#{end_byte}/#{file_size}"
        response.headers["Content-Length"] = length.to_s
        response.status = 206

        send_file path,
                  type: "video/mp4",
                  disposition: "inline",
                  stream: true,
                  buffer_size: 128 * 1024,
                  offset: start_byte,
                  length: length
        return
      end
    end

    response.headers["Content-Length"] = file_size.to_s
    send_file path,
              type: "video/mp4",
              disposition: "inline",
              stream: true,
              buffer_size: 128 * 1024
  end
end
