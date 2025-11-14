class SongsController < ApplicationController

  # /search?query=thriller
  def search_one
    raise
    # @songs = Song.where(title: params[:query])
    @songs = Song.where('title ILIKE ?', "%#{params[:query]}%")
  end

  # /songs/named/thriller
  def search_two
    raise
    # @songs = Song.where(title: params[:query])
    @songs = Song.where('title LIKE ?', "%#{params[:name]}%")
  end

  # /songs
  def index
    @songs = Song.all
  end

  # /songs/1
  def show
    @song = Song.find(params[:id])
  end

  def new
    @song = Song.new
  end

  def create
    @song = Song.new(song_params)
    if @song.save
      redirect_to song_path(@song)
    else

    end
  end

  private

  def song_params
    params.require(:song).permit(:title, :year, :category)
  end
end

# params[:query] == 'thriller'
