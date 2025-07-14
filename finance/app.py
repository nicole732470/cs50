import os

from cs50 import SQL
from flask import Flask, flash, redirect, render_template, request, session
from flask_session import Session
from werkzeug.security import check_password_hash, generate_password_hash

from helpers import apology, login_required, lookup, usd

# Configure application
app = Flask(__name__)

# Custom filter
app.jinja_env.filters["usd"] = usd

# Configure session to use filesystem (instead of signed cookies)
app.config["SESSION_PERMANENT"] = False
app.config["SESSION_TYPE"] = "filesystem"
Session(app)

# Configure CS50 Library to use SQLite database
db = SQL("sqlite:///finance.db")


@app.after_request
def after_request(response):
    """Ensure responses aren't cached"""
    response.headers["Cache-Control"] = "no-cache, no-store, must-revalidate"
    response.headers["Expires"] = 0
    response.headers["Pragma"] = "no-cache"
    return response


@app.route("/")
@login_required
def index():
    """Show portfolio of stocks"""
    user_id = session.get("user_id")
    symbol = db.execute("SELECT symbol FROM buy WHERE user_id = ?", user_id)[0]["symbol"]
    shares = db.execute("SELECT shares FROM buy WHERE user_id = ?", user_id)[0]["shares"]
    price =  db.execute("SELECT price FROM buy WHERE user_id = ?", user_id)[0]["price"]
    data_realtime = lookup(symbol)
    if not data_realtime:
        return apology("INVALID SYMBOL",400)
    else:
        price_realtime = data_realtime["price"]
        total = round((price * shares),2)
        cash = db.execute("SELECT cash FROM users WHERE id = ?", user_id)[0]["cash"]
        sum = total + cash
        return render_template("index.html",symbol = symbol, shares = shares, price = price, total = total, cash = cash, sum = sum)


@app.route("/buy", methods=["GET", "POST"])
@login_required
def buy():
    """Buy shares of stock"""
    if request.method == "POST":

        symbol = request.form.get("symbol")
        data = lookup(symbol)
        if data == None:
            return apology("INVALID SYMBOL",400)
        else:
            price = data["price"]
            shares = request.form.get("shares")
            user_id = session.get("user_id")
            result = db.execute("SELECT cash FROM users WHERE id = ?", user_id)
            cash = result[0]["cash"]

        if not shares.isdigit() or int (shares) <= 0:
            return apology("must be a positive integer", 400)
        elif cash < price * int(shares):
            return apology("can't afford", 400)
        else:
            cash_new = cash - price * int(shares)
            db.execute("UPDATE users SET cash = ? WHERE id = ?", cash_new, user_id)
            db.execute("INSERT INTO buy(user_id, symbol, shares, price) VALUES(?, ?, ?, ?)",
                       user_id, symbol, int(shares), price)
            return render_template("index.html", cash = cash_new)

    else:
        return render_template("buy.html")


@app.route("/history")
@login_required
def history():
    """Show history of transactions"""
    return apology("TODO")


@app.route("/login", methods=["GET", "POST"])
def login():
    """Log user in"""

    # Forget any user_id
    session.clear()

    # User reached route via POST (as by submitting a form via POST)
    if request.method == "POST":
        # Ensure username was submitted
        if not request.form.get("username"):
            return apology("must provide username", 403)

        # Ensure password was submitted
        elif not request.form.get("password"):
            return apology("must provide password", 403)

        # Query database for username
        rows = db.execute(
            "SELECT * FROM users WHERE username = ?", request.form.get("username")
        )

        # Ensure username exists and password is correct
        if len(rows) != 1 or not check_password_hash(
            rows[0]["hash"], request.form.get("password")
        ):
            return apology("invalid username and/or password", 403)

        # Remember which user has logged in
        session["user_id"] = rows[0]["id"]

        # Redirect user to home page
        return redirect("/")

    # User reached route via GET (as by clicking a link or via redirect)
    else:
        return render_template("login.html")


@app.route("/logout")
def logout():
    """Log user out"""

    # Forget any user_id
    session.clear()

    # Redirect user to login form
    return redirect("/")


@app.route("/quote", methods=["GET", "POST"])
@login_required
def quote():
    """Get stock quote."""
    if request.method == "POST":
        symbol_input = request.form.get("symbol")
        data = lookup(symbol_input)
        if data:
            return render_template("quoted.html",data = data)
        else:
            return apology("INVALID SYMBOL", 400)

    else:
        return render_template("quote.html")



@app.route("/register", methods=["GET", "POST"])
def register():
    """Register user"""

    if request.method == "POST":
        username = request.form.get("username")
        password = request.form.get("password")
        password_hash = generate_password_hash(password)
        confirmation = request.form.get("confirmation")

        rows = db.execute("SELECT * FROM users WHERE username = ?", username)

        if len(rows) != 0 or username == password or password != confirmation:
            return apology("invalid username and/or password", 403)

        else:
            db.execute("INSERT INTO users(username, hash) VALUES(?, ?)",username, password_hash)
            return redirect("/login")

    else:
        return render_template("register.html")



@app.route("/sell", methods=["GET", "POST"])
@login_required
def sell():
    """Sell shares of stock"""
    return apology("TODO")
