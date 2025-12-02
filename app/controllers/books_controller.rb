class BooksController < ApplicationController
  def create
    @book = Book.new(book_params)  # １.&2. データを受け取り新規登録するためのインスタンス作成
    if @book.save
      flash[:notice] = "Book was successfully updated."
      redirect_to book_path(@book.id)
    else
      @books = Book.all
      render :index
    end
  end

  def index
    @books = Book.all
    @book = Book.new
  end

  def show # 1つの投稿の詳細画面の表示
    @book = Book.find(params[:id])
  end

  def edit # 編集画面の表示
    @book = Book.find(params[:id])
  end

  def update
    @book = Book.find(params[:id])
    if @book.update(book_params)
      flash[:notice] = "Book was successfully updated."
      redirect_to book_path(@book.id)
    else
      render :edit
    end
  end

  def destroy
    book = Book.find(params[:id])
    if book.destroy
      flash[:notice] = "Book was successfully destroyed."
      redirect_to '/books'
    else
      render :index
    end
  end

  private
  def book_params
    params.require(:book).permit(:title, :body)
    # paramsにformから送られてくるデータを収納
    # requireでモデル名(:book)を指定しデータを絞り込む
    # permitでrequireで絞り込んだデータの中から、保存を許可するカラムを指定(:title :body)
  end

end
