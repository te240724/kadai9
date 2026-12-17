package user;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;
import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/user/BookAddAction")
public class BookAddAction extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String title = request.getParameter("title");
        String author = request.getParameter("author");
        String publisher = request.getParameter("publisher");
        String priceStr = request.getParameter("price");
        String[] genres = request.getParameterValues("genre");
        String stock = request.getParameter("stock");
        String note = request.getParameter("note");

        List<String> errors = new ArrayList<>();

        if (title == null || title.trim().isEmpty()) {
            errors.add("■タイトルは必須入力です。");
        }

        if (author != null && author.length() > 10) {
            errors.add("■著者は10文字以内です。");
        }

        if (priceStr == null || priceStr.trim().isEmpty()) {
            errors.add("■価格は数値入力です。");
        } else {
            try {
                int price = Integer.parseInt(priceStr.trim());
                if (price < 0) {
                    errors.add("■価格は0以上です。");
                }
            } catch (NumberFormatException e) {
                errors.add("■価格は数値入力です。");
            }
        }
        if (genres == null || genres.length == 0) {
            errors.add("■ジャンルを選択してください。");
        } else if (genres.length > 3) {
            errors.add("■ジャンルの選択は3つまでです。");
        }
        request.setAttribute("title", title);
        request.setAttribute("author", author);
        request.setAttribute("publisher", publisher);
        request.setAttribute("price", priceStr);
        request.setAttribute("genres", genres);
        request.setAttribute("stock", stock);
        request.setAttribute("note", note);

        if (!errors.isEmpty()) {
            
            request.setAttribute("errors", errors);
            RequestDispatcher dispatcher = request.getRequestDispatcher("/user/bookadd.jsp");
            dispatcher.forward(request, response);
        } else {
            
            RequestDispatcher dispatcher = request.getRequestDispatcher("/user/bookadd-confirm.jsp");
            dispatcher.forward(request, response);
        }
    }
}