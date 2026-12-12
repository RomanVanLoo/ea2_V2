module ApplicationHelper
  # Square, cropped thumbnail served by Cloudinary instead of the full-size original.
  def article_thumbnail_url(photo, size: 500)
    photo.url(width: size, height: size, crop: :fill, fetch_format: :auto, quality: :auto)
  end

  # Full photo, capped in width and compressed by Cloudinary.
  def article_photo_url(photo, width: 1200)
    photo.url(width: width, crop: :limit, fetch_format: :auto, quality: :auto)
  end
end
