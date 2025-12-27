<%@ taglib prefix="s" uri="/struts-tags" %>
<!doctype html>
<html class="no-js" lang="">
    <head>
        <meta charset="utf-8">
        <meta http-equiv="x-ua-compatible" content="ie=edge">
        <title>Home Four || Goetze</title>
        <meta name="description" content="">
        <meta name="viewport" content="width=device-width, initial-scale=1">
		<!-- favicon
		============================================ -->		
        <link rel="shortcut icon" type="image/x-icon" href="img/favicon.ico">		
		<!-- Google Fonts
		============================================ -->
		<link href='https://fonts.googleapis.com/css?family=Poppins:400,500,700,300,600' rel='stylesheet' type='text/css'>	   
		<!-- Bootstrap CSS
		============================================ -->		
        <link rel="stylesheet" href="css/bootstrap.min.css">
		<!-- Font Awesome CSS
		============================================ -->
        <link rel="stylesheet" href="css/font-awesome.min.css">
		<!-- Stroke 7 Icon CSS
		============================================ -->
        <link rel="stylesheet" href="css/pe-icon-7-stroke.css">
		<!-- owl.carousel CSS
		============================================ -->
        <link rel="stylesheet" href="css/owl.carousel.css">
        <link rel="stylesheet" href="css/owl.theme.css">
        <link rel="stylesheet" href="css/owl.transitions.css">
		<!-- nivo slider CSS
		============================================ -->
		<link rel="stylesheet" href="css/nivo-slider.css" type="text/css" />
		<link rel="stylesheet" href="css/preview.css" type="text/css" media="screen" />	        
		<!-- jquery-ui CSS
		============================================ -->
        <link rel="stylesheet" href="css/jquery-ui.css">
		<!-- meanmenu CSS
		============================================ -->
        <link rel="stylesheet" href="css/meanmenu.min.css">
		<!-- animate CSS
		============================================ -->
        <link rel="stylesheet" href="css/animate.css">
		<!-- bxslider CSS
		============================================ -->
        <link rel="stylesheet" href="css/jquery.bxslider.css">
		<!-- Venobox CSS
		============================================ -->	
        <link rel="stylesheet" href="css/venobox.css" media="screen" />
		<!-- normalize CSS
		============================================ -->
        <link rel="stylesheet" href="css/normalize.css">
		<!-- main CSS
		============================================ -->
        <link rel="stylesheet" href="css/main.css">
		<!-- style CSS
		============================================ -->
        <link rel="stylesheet" href="css/style.css">
		<!-- responsive CSS
		============================================ -->
        <link rel="stylesheet" href="css/responsive.css">
		<!-- modernizr JS
		============================================ -->		
        <script src="js/vendor/modernizr-2.8.3.min.js"></script>
    </head>
    <body>
        <!--[if lt IE 8]>
            <p class="browserupgrade">You are using an <strong>outdated</strong> browser. Please <a href="http://browsehappy.com/">upgrade your browser</a> to improve your experience.</p>
        <![endif]-->

        <!-- Add your site or application content here -->
        <!-- Header Area Start -->
        <div class="header-area">
			<!-- Header Top Start -->
        	<header class="masthead">
				<!-- Header Top Start -->
				<div class="header-top">
					<div class="container">
						<div class="row">
							<div class="col-md-3">
								<div class="header-default pull-left">
									<p>Default Welcome Msg!</p>
								</div>
							</div>
							<div class="col-lg-9 col-md-9 col-sm-12">
								<div class="header-top-right pull-right">
									
									<div class="header-user-info pull-right">
										<a href="my-account.html" title="Sell">
										  <i class="fa fa-inr" aria-hidden="true"></i>
										   Sell
										</a>
										<a href="my-account.html" title="Download App">
										  <i class="fa fa-mobile fa-2 aria-hidden=" aria-hidden="true"></i>
										   Download App
										</a>
										<a href="#" title="Track Order">
										   <i class="fa fa-map-marker" aria-hidden="true"></i>
										   Track Order
										</a>
										<a href="my-account.html" title="My account">
										   <i class="fa fa-user"></i> 
										   My account
										</a>
										<a href="#" role="button" data-toggle="modal" data-target="#login-modal"><i class="fa fa-unlock-alt"></i> Sign in</a>
										<!-- Begin # MODAL LOGIN Form Popup -->
										<div class="modal fade" id="login-modal" tabindex="-1" role="dialog" aria-labelledby="myModalLabel" aria-hidden="true" style="display: none;">
											<div class="modal-dialog">
												<div class="modal-content">
													<div class="modal-header" align="center">
														<button type="button" class="close" data-dismiss="modal" aria-label="Close">
															<i class="fa fa-times" aria-hidden="true"></i>
														</button>
													</div>
													
													<!-- Begin # DIV Form -->
													<div id="div-forms">
													
														<!-- Begin # Login Form -->
														<form id="login-form" method="post" action="user/loginUser">
															<div class="modal-body">
																<div id="div-login-msg">
																	<div id="icon-login-msg" class="fa fa-chevron-right"></div>
																	<span id="text-login-msg">Type your email and password.</span>
																</div>
																<input name="user.userEmail" id="login_username" class="form-control" type="text" placeholder="E-Mail" required value="<s:if test="%{getUserId()!=null}"><s:property value="userId"/></s:if>"/>
																<input name="user.userPass" id="login_password" class="form-control" type="password" placeholder="Password" required value="<s:if test="%{getPassword()!=null}"><s:property value="password"/></s:if>"/>
																<div class="checkbox" style="text-align:left;">
																	<label>
																		<input name="rememberMe" type="checkbox" value="true" <s:if test="%{getUserId()!=null && getPassword()!=null}">checked</s:if> /> Remember me
																	</label>
																</div>
															</div>
															<div class="modal-footer">
																<div>
																	<button type="submit" class="btn btn-primary btn-lg btn-block">Login</button>
																</div>
																<%-- <div style="margin:15px 0px;">
																	<center>
																		<label>
																			Or Login With
																		</label>
																	</center>
																	<div class="col-xs-12 col-sm-12">
																		<div class="onl_login" style="margin:10px 0px;">
																			<div class="row onl_socialButtons">
																				<div class="col-xs-6 col-sm-6">
																					<a href="#" class="btn btn-block onl_btn-facebook" data-toggle="tooltip" data-placement="top" title="Facebook">
																					  <i class="fa fa-facebook fa-2x"></i>
																					  <span class="hidden-xs"></span>
																					</a>
																				</div>
																				<div class="col-xs-6 col-sm-6">
																					<a href="#" class="btn btn-block onl_btn-google-plus" data-toggle="tooltip" data-placement="top" title="Google Plus">
																					  <i class="fa fa-google-plus fa-2x"></i>
																					  <span class="hidden-xs"></span>
																					</a>
																				</div>
																			</div>
																		</div>
																	</div>
																</div> --%>
																<div>
																	<button id="login_lost_btn" type="button" class="btn btn-link">Forgot Password?</button>
																	<button id="login_register_btn" type="button" class="btn btn-link">Register</button>
																</div>
															</div>
														</form>
														<!-- End # Login Form -->
														
														<!-- Begin | Lost Password Form -->
														<form id="lost-form" style="display:none;">
															<div class="modal-body">
																<div id="div-lost-msg">
																	<div id="icon-lost-msg" class="fa fa-chevron-right"></div>
																	<span id="text-lost-msg">Type your e-mail.</span>
																</div>
																<input id="lost_email" class="form-control" type="text" placeholder="E-Mail" required>
															</div>
															<div class="modal-footer">
																<div>
																	<button type="submit" class="btn btn-primary btn-lg btn-block">Send</button>
																</div>
																<div>
																	<button id="lost_login_btn" type="button" class="btn btn-link">Log In</button>
																	<button id="lost_register_btn" type="button" class="btn btn-link">Register</button>
																</div>
															</div>
														</form>
														<!-- End | Lost Password Form -->
														
														<!-- Begin | Register Form -->
														<form id="register-form" style="display:none;">
															<div class="modal-body">
																<div id="div-register-msg">
																	<div id="icon-register-msg" class="fa fa-chevron-right"></div>
																	<span id="text-register-msg">Register an account.</span>
																</div>
																<input name="user.userName" id="register_username" class="form-control" type="text" placeholder="Name" required onkeyup="validateName();">
																<input name="user.userEmail" id="register_email" class="form-control" type="email" placeholder="E-Mail" required onkeyup="validateEmail();">
																<input name="user.userPass" id="register_password" class="form-control" type="password" placeholder="Enter Password" required">
																<input id="confirm_password" class="form-control" type="password" placeholder="Confirm Password" required>
															</div>
															<div class="modal-footer">
																<div>
																	<button type="submit" class="btn btn-primary btn-lg btn-block" id="submitButton">Register</button>
																</div>
																<div style="margin-top:10px;">
																	<button id="register_login_btn" type="button" class="btn btn-link">Log In</button>
																	<button id="register_lost_btn" type="button" class="btn btn-link">Forgot Password?</button>
																</div>
															</div>
														</form>
														<!-- End | Register Form -->
														
													</div>
													<!-- End # DIV Form -->
													
												</div>
											</div>
										</div>
										<!-- END # MODAL LOGIN Form Popup -->
									</div>
								</div>
							</div>
						</div>
					</div>
				</div>
				<!-- Header Top End -->
				<!-- Header Bottom Start -->
				<div class="header-bottom">
					<div class="container">
						<div class="row">
							<div class="col-lg-3 col-md-3 col-sm-6 col-xs-12">
								<!-- Header Logo -->
							   <div class="header-logo">
									<a href="index.html" title="Goetze">
										<img class="img-responsive" src="img/logo.png" alt="">
									</a>
							   </div>
							</div>
							<!--Header Bottom Right Start-->
							<div class="col-lg-2 col-md-2  col-sm-6 col-xs-12 header-right-inner">
								<div class="header-bottom-right">
									<div class="header-bottom-right-inner">
										<ul>
											
											<li>
												<a class="cart-toggler mini-cart-icon" href="#">
													<i class="fa fa-shopping-cart"></i>
													<span>2</span>
												</a>
												<div class="cart-list">
													<div class="product">
														<div class="cart-single-product">
															<a class="product-image" href="#">
																<img src="img/cart-img/1.jpg" alt="">
															</a>
															<div class="product-details">
																<a href="#" class="remove">
																	<i class="fa fa-times-circle"></i>
																</a>
																<div class="product-name">
																	<span class="quantity-formated">
																		<span class="quantity">1</span>
																		X
																	</span>
																	<a href="#" class="cart-block-product-name" title="Faded Short Sleeves T-shirt">Faded...</a>
																</div>
																<div class="product-atributes">
																	<a href="#" title="Product detail">S, Orange</a>
																</div>
																<div class="prices">
																	<span class="price">£ 16.84</span>
																</div>
															</div>                                                
														</div>
														<div class="cart-single-product">
															<a class="product-image" href="#">
																<img src="img/cart-img/2.jpg" alt="">
															</a>
															<div class="product-details">
																<a href="#" class="remove">
																	<i class="fa fa-times-circle"></i>
																</a>
																<div class="product-name">
																	<span class="quantity-formated">
																		<span class="quantity">2</span>
																		X
																	</span>
																	<a href="#" class="cart-block-product-name" title="Faded Short Sleeves T-shirt">Printed Dr...</a>
																</div>
																<div class="product-atributes">
																	<a href="#" title="Product detail">S, Orange</a>
																</div>
																<div class="prices">
																	<span class="price">£ 64.23</span>
																</div>
															</div>                                                
														</div>												
													</div>
													<div class="cart-prices">
														<div class="cart-prices-line first-line"></div>
														<div class="cart-prices-line last-line">
															<span>Total</span>
															<span class="price pull-right">£ 48.04</span>
														</div>
													</div>
													<p class="cart-buttons">
														<a class="btn btn-default button-small" href="#" title="Check out">
															<span>
																Check out
																<i class="fa fa-angle-right"></i>
															</span>
														</a>
													</p>
												</div>						                    
											</li>
										</ul>							            
									</div>
								</div>
							</div>
							<div class="col-lg-7 col-md-7 col-sm-12 col-xs-12">
								<!-- Main Menu -->
								<div class="input-group search_box" style="margin:27px 0px 0px 15px;">
									<div class="input-group-btn search-panel">
										<button type="button" class="btn btn-default dropdown-toggle" data-toggle="dropdown">
											<span id="search_concept">Filter by</span> <span class="caret"></span>
										</button>
										<ul class="dropdown-menu" role="menu">
										  <li><a href="#contains">Contains</a></li>
										  <li><a href="#its_equal">It's equal</a></li>
										  <li><a href="#greather_than">Greather than ></a></li>
										  <li><a href="#less_than">Less than < </a></li>
										  <li class="divider"></li>
										  <li><a href="#all">Anything</a></li>
										</ul>
									</div>
									<input type="hidden" name="search_param" value="all" id="search_param">         
									<input type="text" class="form-control" name="x" placeholder="Search term...">
									<span class="input-group-btn">
										<button class="btn btn-default" type="button" style="background:#F88B30;"><i class="fa fa-search" aria-hidden="true" style="font-size:15px"></i></button>
									</span>
								</div>
							</div>
						</div>
					</div>
				</div>
				<!--Header Bottom End-->
			</header>
			<!-- Fixed navbar -->
			<div class="navbar navbar-custom navbar-inverse navbar-static-top" id="nav">
				<div class="mainmenu">
					<nav>
						<ul>
							<li class="expand"><a href="index.html">Home</a>
								<!-- DropDown Menu -->
								<ul class="restrain sub-menu">
									<li class="sub-menu-title"><a href="#">Home Pages</a></li>
									<li><a href="index-2.html">Home Version 2</a></li>
									<li><a href="index-3.html">Home Version 3</a></li>
									<li><a href="index-4.html">Home Version 4</a></li>
									<li><a href="index-5.html">Home Version 5</a></li>
									<li><a href="index-6.html">Home Version 6</a></li>
								</ul>
							</li>
							<li><a href="shop.html">Bedroom</a>
								<!-- Mega Menu Four Column -->
								<div class="mega-menu">
									<span>
										<a class="mega-title" href="#">Categories 01</a>
										<a href="shop.html">Washing machine 1</a>
										<a href="shop.html">Washing machine 2</a>
										<a href="shop.html">Washing machine 3</a>
										<a href="shop.html">Washing machine 4</a>
									</span>
									<span>
										<a class="mega-title" href="#">Categories 02</a>
										<a href="shop.html">Washing machine 1</a>
										<a href="shop.html">Washing machine 2</a>
										<a href="shop.html">Washing machine 3</a>
										<a href="shop.html">Washing machine 4</a>
									</span>
									<span>
										<a class="mega-title" href="#">Categories 03</a>
										<a href="shop.html">Washing machine 1</a>
										<a href="shop.html">Washing machine 2</a>
										<a href="shop.html">Washing machine 3</a>
										<a href="shop.html">Washing machine 4</a>
									</span>
									<span class="mega-menu-img">
										<a href="#"><img src="img/img_menu.jpg" alt="" /></a>
									</span>
								</div>
							</li>
							<li><a href="shop.html">Livingroom</a>
								<!-- Mege Menu Two Column -->
								<div class="mega-menu two-column">
									<span>
										<a class="mega-title" href="#">Categories 01</a>
										<a href="shop.html">Washing machine 1</a>
										<a href="shop.html">Washing machine 2</a>
										<a href="shop.html">Washing machine 3</a>
										<a href="shop.html">Washing machine 4</a>
									</span>
									<span>
										<a class="mega-title" href="#">Categories 02</a>
										<a href="shop.html">Washing machine 1</a>
										<a href="shop.html">Washing machine 2</a>
										<a href="shop.html">Washing machine 3</a>
										<a href="shop.html">Washing machine 4</a>
									</span>
								</div>
							</li>
							<li class="expand"><a href="shop.html">Lighting</a>
								<!-- DropDown Menu -->
								<ul class="restrain sub-menu">
									<li class="sub-menu-title"><a href="#">Categories 01</a></li>
									<li><a href="shop.html">Washing machine 1</a></li>
									<li><a href="shop.html">Washing machine 2</a></li>
									<li><a href="shop.html">Washing machine 3</a></li>
									<li><a href="shop.html">Washing machine 4</a></li>
								</ul>
							</li>
							<li class="expand"><a href="#">Pages</a>
								<!-- DropDown Menu -->
								<ul class="restrain sub-menu">
									<li><a href="about.html">About</a></li>
									<li><a href="account.html">Account</a></li>
									<li><a href="blog.html">Blog</a></li>
									<li><a href="blog-details.html">Blog Details</a></li>
									<li><a href="cart.html">Cart</a></li>
									<li><a href="checkout.html">Checkout</a></li>
									<li><a href="contact.html">Contact Us</a></li>
									<li><a href="product-simple.html">Product Details</a></li>
									<li><a href="shop.html">Shop</a></li>
									<li><a href="wishlist.html">Wishlist</a></li>
									<li><a href="404.html">404 Error</a></li>
								</ul>
							</li>
							<li><a href="contact.html">Contact</a></li>
						</ul>
					</nav>
				</div>
			</div><!--/.navbar -->
			<!--Main Menu End-->
        </div>
		<!-- Header Area End -->
		<!-- Mobile Menu Start -->
		<div class="mobile-menu-area">
			<div class="container">
				<div class="row">
					<div class="col-lg-12 col-md-12 col-sm-12">
						<div class="mobile-menu">
							<nav id="dropdown">
								<ul>
									<li><a href="index.html">Home</a>
										<ul>
											<li><a href="index.html">Home Version 1</a></li>
											<li><a href="index-2.html">Home Version 2</a></li>
											<li><a href="index-3.html">Home Version 3</a></li>
											<li><a href="index-4.html">Home Version 4</a></li>
											<li><a href="index-5.html">Home Version 5</a></li>
											<li><a href="index-6.html">Home Version 6</a></li>
										</ul>
									</li>
									<li><a href="shop.html">Bedroom</a>
										<ul>
											<li><a href="#">Categories 01</a>
												<ul>
													<li><a href="shop.html">Washing machine 1</a></li>
													<li><a href="shop.html">Washing machine 2</a></li>
													<li><a href="shop.html">Washing machine 3</a></li>
													<li><a href="shop.html">Washing machine 4</a></li>
												</ul>
											</li>
											<li><a href="#">Categories 02</a>
												<ul>
													<li><a href="shop.html">Washing machine 1</a></li>
													<li><a href="shop.html">Washing machine 2</a></li>
													<li><a href="shop.html">Washing machine 3</a></li>
													<li><a href="shop.html">Washing machine 4</a></li>
												</ul>
											</li>
											<li><a href="#">Categories 03</a>
												<ul>
													<li><a href="shop.html">Washing machine 1</a></li>
													<li><a href="shop.html">Washing machine 2</a></li>
													<li><a href="shop.html">Washing machine 3</a></li>
													<li><a href="shop.html">Washing machine 4</a></li>
												</ul>
											</li>
										</ul>
									</li>
									<li><a href="shop.html">Livingroom</a>
										<ul>
											<li><a href="#">Categories 01</a>
												<ul>
													<li><a href="shop.html">Washing machine 1</a></li>
													<li><a href="shop.html">Washing machine 2</a></li>
													<li><a href="shop.html">Washing machine 3</a></li>
													<li><a href="shop.html">Washing machine 4</a></li>
												</ul>
											</li>
											<li><a href="#">Categories 02</a>
												<ul>
													<li><a href="shop.html">Washing machine 1</a></li>
													<li><a href="shop.html">Washing machine 2</a></li>
													<li><a href="shop.html">Washing machine 3</a></li>
													<li><a href="shop.html">Washing machine 4</a></li>
												</ul>
											</li>
										</ul>
									</li>
									<li><a href="#">Pages</a>
										<ul>
											<li><a href="about.html">About</a></li>
											<li><a href="account.html">Account</a></li>
											<li><a href="blog.html">Blog</a></li>
											<li><a href="blog-details.html">Blog Details</a></li>
											<li><a href="cart.html">Cart</a></li>
											<li><a href="checkout.html">Checkout</a></li>
											<li><a href="contact.html">Contact Us</a></li>
											<li><a href="product-simple.html">Product Details</a></li>
											<li><a href="shop.html">Shop</a></li>
											<li><a href="wishlist.html">Wishlist</a></li>
											<li><a href="404.html">404 Error</a></li>
										</ul>
									</li>
									<li><a href="shop.html">Lighting</a>
										<ul>
											<li><a href="shop.html">Washing machine 1</a></li>
											<li><a href="shop.html">Washing machine 2</a></li>
											<li><a href="shop.html">Washing machine 3</a></li>
											<li><a href="shop.html">Washing machine 4</a></li>
										</ul>
									</li>
								</ul>
							</nav>
						</div>
					</div>
				</div>
			</div>
		</div>		
		<!-- Mobile Menu End -->
        <!--Slider Area Start-->
		<div class="slider-area">
			<div class="bend niceties preview-1">
				<div id="ensign-nivoslider-3" class="slides">   
				   <a href="#"><img src="img/slider/1.jpg" alt=""/></a>
				   <a href="#"> <img src="img/slider/2.jpg" alt=""/></a>
				</div>
			</div>
		</div>
		<!--Slider Area End-->
		<!--Featured Product Area Start-->
		<div class="featured-area section-padding2">
		    <div class="container">
				<div class="section-title">
					<h4>Featured products</h4>
				</div>
                <div class="row">
					<!--Product List Start-->
					<div class="featured-product-list indicator-style">
						<!--Single Product -->
						<div class="col-md-3 col-sm-6">
							<div class="single-product">
								<!--product Content-->
								<div class="product-img-content">
									<!--Product Image-->
									<div class="product-img">
										<a href="product-simple.html" title="Printed Dress">
											<img src="img/featured/1.jpg" alt="">
										</a>		                                    
									</div>
									<span class="new-label">New</span>
									<!--Product Action-->
									<div class="product-action">
										<!--<a href="#" title="Add to cart"><i class="fa fa-shopping-cart"></i></a>
										<a href="#" title="Add to Wishlist"><i class="fa fa-star"></i>
										</a>
										<a href="#" title="Add to Compare"><i class="fa fa-files-o"></i>
										</a>-->
										<a href="#" title="Quick view" data-toggle="modal" data-target="#productModal"><i class="fa fa-expand"></i></a>
									</div>
								</div>
								<div class="product-content">
									<h5><a href="product-simple.html" title="Printed Dress">Printed Dress</a></h5>
									<!--Product Rating-->
									<div class="rating-icon">
										<i class="fa fa-star"></i>
										<i class="fa fa-star"></i>
										<i class="fa fa-star"></i>
										<i class="fa fa-star"></i>
										<i class="fa fa-star"></i>
									</div>
									<!--Product Price-->
									<div class="product-price">
										<span class="new-price">£ 61.19</span>
									</div>
								</div>
							</div>
						</div>
						<!--Single Product -->
						<div class="col-md-3 col-sm-6">
							<div class="single-product">
								<!--product Content-->
								<div class="product-img-content">
									<!--Product Image-->
									<div class="product-img">
										<a href="product-simple.html" title="Printed Summer Dress">
											<img src="img/featured/2.jpg" alt="">
										</a>		                                    
									</div>
									<span class="new-label">New</span>
									<span class="sale-label">Sale!</span>
									<!--Product Action-->
									<div class="product-action">
										<!--<a href="#" title="Add to cart"><i class="fa fa-shopping-cart"></i></a>
										<a href="#" title="Add to Wishlist"><i class="fa fa-star"></i>
										</a>
										<a href="#" title="Add to Compare"><i class="fa fa-files-o"></i>
										</a>-->
										<a href="#" title="Quick view" data-toggle="modal" data-target="#productModal"><i class="fa fa-expand"></i></a>
									</div>
								</div>
								<div class="product-content">
									<h5><a href="product-simple.html" title="Printed Summer Dress">Printed Summer Dress</a></h5>
									<!--Product Rating-->
									<div class="rating-icon">
										<i class="fa fa-star"></i>
										<i class="fa fa-star"></i>
										<i class="fa fa-star"></i>
										<i class="fa fa-star"></i>
										<i class="fa fa-star"></i>
									</div>
									<!--Product Price-->
									<div class="product-price">
										<span class="new-price">£ 34.78</span>
										<span class="old-price">£ 36.61</span>
									</div>
								</div>
							</div>
						</div>
						<!--Single Product -->
						<div class="col-md-3 col-sm-6">
							<div class="single-product">
								<!--product Content-->
								<div class="product-img-content">
									<!--Product Image-->
									<div class="product-img">
										<a href="product-simple.html" title="Printed Summer Dress">
											<img src="img/featured/3.jpg" alt="">
										</a>		                                    
									</div>
									<span class="new-label">New</span>
									<!--Product Action-->
									<div class="product-action">
										<!--<a href="#" title="Add to cart"><i class="fa fa-shopping-cart"></i></a>
										<a href="#" title="Add to Wishlist"><i class="fa fa-star"></i>
										</a>
										<a href="#" title="Add to Compare"><i class="fa fa-files-o"></i>
										</a>-->
										<a href="#" title="Quick view" data-toggle="modal" data-target="#productModal"><i class="fa fa-expand"></i></a>
									</div>
								</div>
								<div class="product-content">
									<h5><a href="product-simple.html" title="Printed Summer Dress">Printed Summer Dress</a></h5>
									<!--Product Rating-->
									<div class="rating-icon">
										<i class="fa fa-star"></i>
										<i class="fa fa-star"></i>
										<i class="fa fa-star"></i>
										<i class="fa fa-star"></i>
										<i class="fa fa-star"></i>
									</div>
									<!--Product Price-->
									<div class="product-price">
										<span class="new-price">£ 36.60</span>
									</div>
								</div>
							</div>
						</div>
						<!--Single Product -->
						<div class="col-md-3 col-sm-6">
							<div class="single-product">
								<!--product Content-->
								<div class="product-img-content">
									<!--Product Image-->
									<div class="product-img">
										<a href="product-simple.html" title="Printed Chiffon Dress">
											<img src="img/featured/4.jpg" alt="">
										</a>		                                    
									</div>
									<span class="new-label">New</span>
									<!--Product Action-->
									<div class="product-action">
										<!--<a href="#" title="Add to cart"><i class="fa fa-shopping-cart"></i></a>
										<a href="#" title="Add to Wishlist"><i class="fa fa-star"></i>
										</a>
										<a href="#" title="Add to Compare"><i class="fa fa-files-o"></i>
										</a>-->
										<a href="#" title="Quick view" data-toggle="modal" data-target="#productModal"><i class="fa fa-expand"></i></a>
									</div>
								</div>
								<div class="product-content">
									<h5><a href="product-simple.html" title="Printed Chiffon Dress">Printed Chiffon Dress</a></h5>
									<!--Product Rating-->
									<div class="rating-icon">
										<i class="fa fa-star"></i>
										<i class="fa fa-star"></i>
										<i class="fa fa-star"></i>
										<i class="fa fa-star"></i>
										<i class="fa fa-star"></i>
									</div>
									<!--Product Price-->
									<div class="product-price">
										<span class="new-price">£ 21.65</span>
										<span class="old-price">£ 24.60</span>
									</div>
								</div>
							</div>
						</div>
						<!--Single Product -->
						<div class="col-md-3 col-sm-6">
							<div class="single-product">
								<!--product Content-->
								<div class="product-img-content">
									<!--Product Image-->
									<div class="product-img">
										<a href="product-simple.html" title="Printed Dress">
											<img src="img/featured/5.jpg" alt="">
										</a>		                                    
									</div>
									<span class="new-label">New</span>
									<!--Product Action-->
									<div class="product-action">
										<!--<a href="#" title="Add to cart"><i class="fa fa-shopping-cart"></i></a>
										<a href="#" title="Add to Wishlist"><i class="fa fa-star"></i>
										</a>
										<a href="#" title="Add to Compare"><i class="fa fa-files-o"></i>
										</a>-->
										<a href="#" title="Quick view" data-toggle="modal" data-target="#productModal"><i class="fa fa-expand"></i></a>
									</div>
								</div>
								<div class="product-content">
									<h5><a href="product-simple.html" title="Printed Dress">Printed Dress</a></h5>
									<!--Product Rating-->
									<div class="rating-icon">
										<i class="fa fa-star"></i>
										<i class="fa fa-star"></i>
										<i class="fa fa-star"></i>
										<i class="fa fa-star"></i>
										<i class="fa fa-star"></i>
									</div>
									<!--Product Price-->
									<div class="product-price">
										<span class="new-price">£ 31.20</span>
									</div>
								</div>
							</div>
						</div>
						<!--Single Product -->
						<div class="col-md-3 col-sm-6">
							<div class="single-product">
								<!--product Content-->
								<div class="product-img-content">
									<!--Product Image-->
									<div class="product-img">
										<a href="product-simple.html" title="Blouse">
											<img src="img/featured/6.jpg" alt="">
										</a>		                                    
									</div>
									<span class="new-label">New</span>
									<!--Product Action-->
									<div class="product-action">
										<!--<a href="#" title="Add to cart"><i class="fa fa-shopping-cart"></i></a>
										<a href="#" title="Add to Wishlist"><i class="fa fa-star"></i>
										</a>
										<a href="#" title="Add to Compare"><i class="fa fa-files-o"></i>
										</a>-->
										<a href="#" title="Quick view" data-toggle="modal" data-target="#productModal"><i class="fa fa-expand"></i></a>
									</div>
								</div>
								<div class="product-content">
									<!--Product Name-->
									<h5><a href="product-simple.html" title="Blouse">Blouse</a></h5>
									<!--Product Rating-->
									<div class="rating-icon">
										<i class="fa fa-star"></i>
										<i class="fa fa-star"></i>
										<i class="fa fa-star"></i>
										<i class="fa fa-star"></i>
										<i class="fa fa-star"></i>
									</div>
									<!--Product Price-->
									<div class="product-price">
										<span class="new-price">£ 32.40</span>
									</div>
								</div>
							</div>
						</div>
						<!--Single Product -->
						<div class="col-md-3 col-sm-6">
							<div class="single-product">
								<!--product Content-->
								<div class="product-img-content">
									<!--Product Image-->
									<div class="product-img">
										<a href="product-simple.html" title="Faded Short Sleeves T-shirt">
											<img src="img/featured/7.jpg" alt="">
										</a>		                                    
									</div>
									<span class="new-label">New</span>
									<!--Product Action-->
									<div class="product-action">
										<!--<a href="#" title="Add to cart"><i class="fa fa-shopping-cart"></i></a>
										<a href="#" title="Add to Wishlist"><i class="fa fa-star"></i>
										</a>
										<a href="#" title="Add to Compare"><i class="fa fa-files-o"></i>
										</a>-->
										<a href="#" title="Quick view" data-toggle="modal" data-target="#productModal"><i class="fa fa-expand"></i></a>
									</div>
								</div>
								<div class="product-content">
									<!--Product Name-->
									<h5><a href="product-simple.html" title="Faded Short Sleeves T-shirt">Faded Short Sleeves T-shirt</a></h5>
									<!--Product Rating-->
									<div class="rating-icon">
										<i class="fa fa-star"></i>
										<i class="fa fa-star"></i>
										<i class="fa fa-star"></i>
										<i class="fa fa-star"></i>
										<i class="fa fa-star"></i>
									</div>
									<!--Product Price-->
									<div class="product-price">
										<span class="new-price">£ 16.84</span>
										<span class="old-price">£ 19.81</span>
									</div>
								</div>
							</div>
						</div>
						<!--Single Product End-->
					</div>
					<!--Product List Start-->
                </div>
            </div>
        </div>
        <!--Featured Area End--> 	
		<!--Banner Area Start-->
		<div class="banner-area2">
			<div class="container-fluid">
				<div class="row">
					<div class="col-lg-3 col-md-3 col-sm-3 col-xs-12">
						<div class="banner-image">
							<a href="#">
								<img src="img/banner/13.jpg" alt="">
							</a>
						</div>
					</div>
                    <div class="col-lg-6 col-md-6 col-sm-6 col-xs-12">
                        <div class="banner-image indicator-banner">
                            <a href="#">
                                <img src="img/banner/14.jpg" alt="">
                            </a>
                        </div>
                        <div class="row">
                            <div class="col-lg-6 col-md-6  col-sm-6 col-xs-12"> 
                                <div class="banner-image">
                                    <a href="#">
                                        <img src="img/banner/1.jpg" alt="">
                                    </a>
                                </div>
                            </div>
                            <div class="col-lg-6 col-md-6  col-sm-6 col-xs-12"> 
                                <div class="banner-image">
                                    <a href="#">
                                        <img src="img/banner/2.jpg" alt="">
                                    </a>
                                </div>
                            </div>
                        </div>
                    </div>
					<div class="col-lg-3 col-md-3 col-sm-3 col-xs-12">
						<div class="banner-image">
							<a href="#">
								<img src="img/banner/15.jpg" alt="">
							</a>
						</div>
					</div>			
				</div>
			</div>
		</div>
		<!--Banner Area End-->		
		<!--Featured Area Start-->
		<div class="featured-area section-padding2">
		    <div class="container">
				<div class="section-title">
					<h4>Best Selling Products </h4>
				</div>
		        <div class="row">
					<!--Product List Start-->
					<div class="featured-product-list indicator-style">
						<!--Single Product -->
						<div class="col-md-3 col-sm-6">
							<div class="single-product">
								<!--product Content-->
								<div class="product-img-content">
									<!--Product Image-->
									<div class="product-img">
										<a href="product-simple.html" title="Printed Dress">
											<img src="img/featured/1.jpg" alt="">
										</a>		                                    
									</div>
									<span class="new-label">New</span>
									<!--Product Action-->
									<div class="product-action">
										<!--<a href="#" title="Add to cart"><i class="fa fa-shopping-cart"></i></a>
										<a href="#" title="Add to Wishlist"><i class="fa fa-star"></i>
										</a>
										<a href="#" title="Add to Compare"><i class="fa fa-files-o"></i>
										</a>-->
										<a href="#" title="Quick view" data-toggle="modal" data-target="#productModal"><i class="fa fa-expand"></i></a>
									</div>
								</div>
								<div class="product-content">
									<h5><a href="product-simple.html" title="Printed Dress">Printed Dress</a></h5>
									<!--Product Rating-->
									<div class="rating-icon">
										<i class="fa fa-star"></i>
										<i class="fa fa-star"></i>
										<i class="fa fa-star"></i>
										<i class="fa fa-star"></i>
										<i class="fa fa-star"></i>
									</div>
									<!--Product Price-->
									<div class="product-price">
										<span class="new-price">£ 61.19</span>
									</div>
								</div>
							</div>
						</div>
						<!--Single Product -->
						<div class="col-md-3 col-sm-6">
							<div class="single-product">
								<!--product Content-->
								<div class="product-img-content">
									<!--Product Image-->
									<div class="product-img">
										<a href="product-simple.html" title="Printed Summer Dress">
											<img src="img/featured/2.jpg" alt="">
										</a>		                                    
									</div>
									<span class="new-label">New</span>
									<span class="sale-label">Sale!</span>
									<!--Product Action-->
									<div class="product-action">
										<!--<a href="#" title="Add to cart"><i class="fa fa-shopping-cart"></i></a>
										<a href="#" title="Add to Wishlist"><i class="fa fa-star"></i>
										</a>
										<a href="#" title="Add to Compare"><i class="fa fa-files-o"></i>
										</a>-->
										<a href="#" title="Quick view" data-toggle="modal" data-target="#productModal"><i class="fa fa-expand"></i></a>
									</div>
								</div>
								<div class="product-content">
									<h5><a href="product-simple.html" title="Printed Summer Dress">Printed Summer Dress</a></h5>
									<!--Product Rating-->
									<div class="rating-icon">
										<i class="fa fa-star"></i>
										<i class="fa fa-star"></i>
										<i class="fa fa-star"></i>
										<i class="fa fa-star"></i>
										<i class="fa fa-star"></i>
									</div>
									<!--Product Price-->
									<div class="product-price">
										<span class="new-price">£ 34.78</span>
										<span class="old-price">£ 36.61</span>
									</div>
								</div>
							</div>
						</div>
						<!--Single Product -->
						<div class="col-md-3 col-sm-6">
							<div class="single-product">
								<!--product Content-->
								<div class="product-img-content">
									<!--Product Image-->
									<div class="product-img">
										<a href="product-simple.html" title="Printed Summer Dress">
											<img src="img/featured/3.jpg" alt="">
										</a>		                                    
									</div>
									<span class="new-label">New</span>
									<!--Product Action-->
									<div class="product-action">
										<!--<a href="#" title="Add to cart"><i class="fa fa-shopping-cart"></i></a>
										<a href="#" title="Add to Wishlist"><i class="fa fa-star"></i>
										</a>
										<a href="#" title="Add to Compare"><i class="fa fa-files-o"></i>
										</a>-->
										<a href="#" title="Quick view" data-toggle="modal" data-target="#productModal"><i class="fa fa-expand"></i></a>
									</div>
								</div>
								<div class="product-content">
									<h5><a href="product-simple.html" title="Printed Summer Dress">Printed Summer Dress</a></h5>
									<!--Product Rating-->
									<div class="rating-icon">
										<i class="fa fa-star"></i>
										<i class="fa fa-star"></i>
										<i class="fa fa-star"></i>
										<i class="fa fa-star"></i>
										<i class="fa fa-star"></i>
									</div>
									<!--Product Price-->
									<div class="product-price">
										<span class="new-price">£ 36.60</span>
									</div>
								</div>
							</div>
						</div>
						<!--Single Product -->
						<div class="col-md-3 col-sm-6">
							<div class="single-product">
								<!--product Content-->
								<div class="product-img-content">
									<!--Product Image-->
									<div class="product-img">
										<a href="product-simple.html" title="Printed Chiffon Dress">
											<img src="img/featured/4.jpg" alt="">
										</a>		                                    
									</div>
									<span class="new-label">New</span>
									<!--Product Action-->
									<div class="product-action">
										<!--<a href="#" title="Add to cart"><i class="fa fa-shopping-cart"></i></a>
										<a href="#" title="Add to Wishlist"><i class="fa fa-star"></i>
										</a>
										<a href="#" title="Add to Compare"><i class="fa fa-files-o"></i>
										</a>-->
										<a href="#" title="Quick view" data-toggle="modal" data-target="#productModal"><i class="fa fa-expand"></i></a>
									</div>
								</div>
								<div class="product-content">
									<h5><a href="product-simple.html" title="Printed Chiffon Dress">Printed Chiffon Dress</a></h5>
									<!--Product Rating-->
									<div class="rating-icon">
										<i class="fa fa-star"></i>
										<i class="fa fa-star"></i>
										<i class="fa fa-star"></i>
										<i class="fa fa-star"></i>
										<i class="fa fa-star"></i>
									</div>
									<!--Product Price-->
									<div class="product-price">
										<span class="new-price">£ 21.65</span>
										<span class="old-price">£ 24.60</span>
									</div>
								</div>
							</div>
						</div>
						<!--Single Product -->
						<div class="col-md-3 col-sm-6">
							<div class="single-product">
								<!--product Content-->
								<div class="product-img-content">
									<!--Product Image-->
									<div class="product-img">
										<a href="product-simple.html" title="Printed Dress">
											<img src="img/featured/5.jpg" alt="">
										</a>		                                    
									</div>
									<span class="new-label">New</span>
									<!--Product Action-->
									<div class="product-action">
										<!--<a href="#" title="Add to cart"><i class="fa fa-shopping-cart"></i></a>
										<a href="#" title="Add to Wishlist"><i class="fa fa-star"></i>
										</a>
										<a href="#" title="Add to Compare"><i class="fa fa-files-o"></i>
										</a>-->
										<a href="#" title="Quick view" data-toggle="modal" data-target="#productModal"><i class="fa fa-expand"></i></a>
									</div>
								</div>
								<div class="product-content">
									<h5><a href="product-simple.html" title="Printed Dress">Printed Dress</a></h5>
									<!--Product Rating-->
									<div class="rating-icon">
										<i class="fa fa-star"></i>
										<i class="fa fa-star"></i>
										<i class="fa fa-star"></i>
										<i class="fa fa-star"></i>
										<i class="fa fa-star"></i>
									</div>
									<!--Product Price-->
									<div class="product-price">
										<span class="new-price">£ 31.20</span>
									</div>
								</div>
							</div>
						</div>
						<!--Single Product -->
						<div class="col-md-3 col-sm-6">
							<div class="single-product">
								<!--product Content-->
								<div class="product-img-content">
									<!--Product Image-->
									<div class="product-img">
										<a href="product-simple.html" title="Blouse">
											<img src="img/featured/6.jpg" alt="">
										</a>		                                    
									</div>
									<span class="new-label">New</span>
									<!--Product Action-->
									<div class="product-action">
										<!--<a href="#" title="Add to cart"><i class="fa fa-shopping-cart"></i></a>
										<a href="#" title="Add to Wishlist"><i class="fa fa-star"></i>
										</a>
										<a href="#" title="Add to Compare"><i class="fa fa-files-o"></i>
										</a>-->
										<a href="#" title="Quick view" data-toggle="modal" data-target="#productModal"><i class="fa fa-expand"></i></a>
									</div>
								</div>
								<div class="product-content">
									<!--Product Name-->
									<h5><a href="product-simple.html" title="Blouse">Blouse</a></h5>
									<!--Product Rating-->
									<div class="rating-icon">
										<i class="fa fa-star"></i>
										<i class="fa fa-star"></i>
										<i class="fa fa-star"></i>
										<i class="fa fa-star"></i>
										<i class="fa fa-star"></i>
									</div>
									<!--Product Price-->
									<div class="product-price">
										<span class="new-price">£ 32.40</span>
									</div>
								</div>
							</div>
						</div>
						<!--Single Product -->
						<div class="col-md-3 col-sm-6">
							<div class="single-product">
								<!--product Content-->
								<div class="product-img-content">
									<!--Product Image-->
									<div class="product-img">
										<a href="product-simple.html" title="Faded Short Sleeves T-shirt">
											<img src="img/featured/7.jpg" alt="">
										</a>		                                    
									</div>
									<span class="new-label">New</span>
									<!--Product Action-->
									<div class="product-action">
										<!--<a href="#" title="Add to cart"><i class="fa fa-shopping-cart"></i></a>
										<a href="#" title="Add to Wishlist"><i class="fa fa-star"></i>
										</a>
										<a href="#" title="Add to Compare"><i class="fa fa-files-o"></i>
										</a>-->
										<a href="#" title="Quick view" data-toggle="modal" data-target="#productModal"><i class="fa fa-expand"></i></a>
									</div>
								</div>
								<div class="product-content">
									<!--Product Name-->
									<h5><a href="product-simple.html" title="Faded Short Sleeves T-shirt">Faded Short Sleeves T-shirt</a></h5>
									<!--Product Rating-->
									<div class="rating-icon">
										<i class="fa fa-star"></i>
										<i class="fa fa-star"></i>
										<i class="fa fa-star"></i>
										<i class="fa fa-star"></i>
										<i class="fa fa-star"></i>
									</div>
									<!--Product Price-->
									<div class="product-price">
										<span class="new-price">£ 16.84</span>
										<span class="old-price">£ 19.81</span>
									</div>
								</div>
							</div>
						</div>
						<!--Single Product End-->
					</div>
					<!--Product List Start-->
		        </div>
		    </div>
		</div>
		<!--Featured Area End-->
        <!--News Letter Area Start-->   
        <div class="news-letter-area2 section-padding">
            <div class="container">
                <div class="row">
                    <div class="col-md-12">
                        <div class="section-title white">
                            <h4>Newsletter</h4>                  
                        </div>
                        <p>Subscribe to our email newsletter & receive updates right in your inbox.</p>
                        <div class="letter-box2">
                            <form method="POST" action="#" class="search-box">
                                <div class="col-lg-12" style="padding:0px;">
									<div class="col-lg-6" style="margin-top:10px;">
										<div class="input-group">
											<span class="input-group-addon"><i class="fa fa-user" aria-hidden="true"></i></span>
											<input type="name" class="form-control" name="name" id="name" placeholder="Enter your Name" value="">
										</div>
									</div>
									<div class="col-lg-6" style="margin-top:10px;">
										<div class="input-group">
											<span class="input-group-addon"><i class="fa fa-envelope" aria-hidden="true"></i></span>
											<input type="email" class="form-control" name="emailid" id="emailid" placeholder="Enter your Email ID" value="">
										</div>
									</div>
									<div class="col-lg-12 col-lg-offset-4">
										<div class="input-group">
											<input name="Submit" type="submit" value="Subscribe" class="btn btn-primary" style="width:150px;margin-top:20px;">
										</div> 
									</div>
                                </div>
                            </form>
                        </div>          
                    </div>
                </div>
            </div>
        </div>
        <!--News Letter Area End--> 
		<!--Brand Area Start-->
		<div class="brand-area section-padding2">
		    <div class="container">
		        <div class="row">		            
	                <div class="brand-list">
                        <div class="col-md-12">
                            <div class="single-brand">
                                <a href="#"><img src="img/brand/1.jpg" alt=""></a>
                            </div>
                        </div>
                        <div class="col-md-12">
                            <div class="single-brand">
                                <a href="#"><img src="img/brand/2.jpg" alt=""></a>
                            </div>
                        </div> 
                        <div class="col-md-12">
                            <div class="single-brand">
                                <a href="#"><img src="img/brand/3.jpg" alt=""></a>
                            </div>
                        </div>
                        <div class="col-md-12">
                            <div class="single-brand">
                                <a href="#"><img src="img/brand/4.jpg" alt=""></a>
                            </div>
                        </div>
                        <div class="col-md-12">
                            <div class="single-brand">
                                <a href="#"><img src="img/brand/5.jpg" alt=""></a>
                            </div>
                        </div>
                        <div class="col-md-12">
                            <div class="single-brand">
                                <a href="#"><img src="img/brand/6.jpg" alt=""></a>
                            </div>
                        </div>
                        <div class="col-md-12">
                            <div class="single-brand">
                                <a href="#"><img src="img/brand/7.jpg" alt=""></a>
                            </div>
                        </div>                      
	                </div>
		        </div>
		    </div>
		</div>
		<!--Brand Area End-->
		<!--Footer Area Start-->
		<div class="footer-area">
            <!--Footer Top Area Start-->
		    <div class="footer-top section-padding2">
		        <div class="container">
		            <div class="row">
		                <div class="col-xs-12 col-sm-4 col-md-3">
		                    <div class="footer-top-menu">
		                        <h3 class="footer-widget-title">Categories</h3>
		                        <ul class="toggle-footer">
		                            <li><a href="shop.html">Bedroom</a></li>
		                            <li><a href="shop.html">Livingroom</a></li>
		                            <li><a href="shop.html">Lighting</a></li>
		                            <li><a href="shop.html">Accessories</a></li>
		                        </ul>
		                    </div>
		                </div>
		                <div class="col-xs-12 col-sm-4 col-md-3">
		                    <div class="footer-top-menu">
		                        <h3 class="footer-widget-title">Information</h3>
		                        <ul class="toggle-footer">
		                            <li><a href="shop.html">Specials</a></li>
		                            <li><a href="shop.html">New products</a></li>
		                            <li><a href="shop.html">Best sellers</a></li>
		                            <li><a href="shop.html">Our stores</a></li>
		                            <li><a href="contact.html">Contact us</a></li>
		                        </ul>
		                    </div>
		                </div>
		                <div class="col-xs-12 col-sm-4 col-md-3">
		                    <div class="footer-top-menu">
		                        <h3 class="footer-widget-title">My account</h3>
		                        <ul class="toggle-footer">
		                            <li><a href="#">My orders</a></li>
		                            <li><a href="#">My credit slips</a></li>
		                            <li><a href="#">My addresses</a></li>
		                            <li><a href="#">My personal info</a></li>
		                        </ul>
		                    </div>
		                </div>
		                <div class="col-xs-12 col-sm-3 col-md-3 hidden-sm">
		                    <div class="footer-top-menu">
		                        <h3 class="footer-widget-title">EXTRAS</h3>
		                        <ul class="toggle-footer">
		                            <li><a href="#">Orders & Returns</a></li>
		                            <li><a href="#">Search Terms</a></li>
		                            <li><a href="#">Advance Search</a></li>
		                            <li><a href="#">Affiliates</a></li>
		                            <li><a href="#">Group Sales</a></li>
		                        </ul>
		                    </div>
		                </div>
		            </div>
		        </div>
		    </div>
		    <!--Footer Top Area Start-->
		    <!--Footer Middle Area Start-->
		    <div class="footer-middle section-padding2">
		        <div class="container">
		            <div class="row">
		                <div class="footer-border-right col-lg-5 col-md-5 col-sm-6 col-xs-12 ">
		                    <div class="footer-middle-content">
		                        <a href="index.html"><img src="img/logo_footer.png" alt=""></a>
		                        <p>Nam liber tempor cum soluta nobis eleifend option congue nihil imperdiet doming id quod mazim placerat facer possim assum. Typi non habent claritatem insitam; est usus legentis in iis qui facit.</p>
		                        <div class="social-icon">
		                            <ul>
		                                <li><a href="#"><i class="fa fa-facebook"></i></a></li>
		                                <li><a href="#"><i class="fa fa-instagram"></i></a></li>
		                                <li><a href="#"><i class="fa fa-youtube-play"></i></a></li>
		                                <li><a href="#"><i class="fa fa-twitter"></i></a></li>
		                                <li><a href="#"><i class="fa fa-google-plus"></i></a></li>
		                            </ul>
		                        </div>
		                    </div>
		                </div>
		                <div class="col-lg-4 col-md-4 col-sm-6 col-xs-12">
		                    <div class="contact-area">
		                        <h3 class="footer-widget-title">CONTACT US</h3>
								<div class="footer-info contact">
									<ul class="toggle-footer">
										<li>
											<i class="fa fa-map-marker"></i>
											<p>8901 Marmora Road, Glasgow D04 <br /> 89 GR, New York</p>
										</li>
										<li>
											<i class="fa fa-phone"></i>
											<p>Telephone: (+1) 866-540-3229 <br />Fax: (+1) 866-540-3229</p>
										</li>
										<li>
											<i class="fa fa-envelope-o"></i>
											Email: admin@Bootexpert.com
										</li>
										<li>
											<i class="fa fa-globe"></i>
										   Website: www.bootexpert.com
										</li>
									</ul>								
								</div>
		                    </div>
		                </div>
		                <div class="col-lg-3 col-md-3 col-sm-3 col-xs-12 hidden-sm">
		                    <div class="time-area">
		                        <h3 class="footer-widget-title">OPENING TIME</h3>
		                        <ul class="toggle-footer">
		                            <li>
		                                <span class="pull-left">Monday - Friday</span>
		                                <span class="pull-right">9:00 - 22:00</span>
		                            </li>
		                            <li>
		                                <span class="pull-left">Saturday</span>
		                                <span class="pull-right">10:00 - 24:00</span>
		                            </li>
		                            <li>
		                                <span class="pull-left">Sunday</span>
		                                <span class="pull-right">12:00 - 24:00</span>
		                            </li>
		                        </ul>
		                        <div class="paypal">
		                            <img src="img/paypal.png" alt="">
		                        </div>
		                    </div>
		                </div>
		            </div>
		        </div>
		    </div>
		    <!--Footer Middle Area Start-->
		    <!--Footer Bottom Area Start-->
		    <div class="footer-bottom-area">
		        <div class="container">
                    <div class="row">
                        <div class="col-md-12">
							<p>Copyright <a href="#" target="_blank">BootExperts</a> All rights reserved.</p>						
						</div>
                    </div>
		        </div>
		    </div>
		    <!--Footer Bottom Area End-->
		</div>
		<!--Footer Area End-->
        <!--Quickview Product Start -->
        <div id="quickview-wrapper">
            <!-- Modal -->
            <div class="modal fade" id="productModal" tabindex="-1" role="dialog">
                <div class="modal-dialog" role="document">
                    <div class="modal-content">
                        <div class="modal-header">
                            <button type="button" class="close" data-dismiss="modal" aria-label="Close"><span aria-hidden="true">&times;</span></button>
                        </div>
                        <div class="modal-body">
                            <div class="modal-product">
                                <div class="product-images">
                                    <div class="main-image images">
                                        <img alt="" src="img/featured/quickview.jpg">
                                    </div>
                                </div>
                                <div class="product-info">
                                    <h1>Diam quis cursus</h1>
                                    <div class="price-box">
                                        <p class="price"><span class="special-price"><span class="amount">$132.00</span></span></p>
                                    </div>
                                    <a href="product-details.html" class="see-all">See all features</a>
                                    <div class="quick-add-to-cart">
                                        <form method="post" class="cart">
                                            <div class="numbers-row">
                                                <input type="number" id="french-hens" value="3">
                                            </div>
                                            <button class="single_add_to_cart_button" type="submit">Add to cart</button>
                                        </form>
                                    </div>
                                    <div class="quick-desc">
                                        Lorem ipsum dolor sit amet, consectetur adipiscing elit. Nam fringilla augue nec est tristique auctor. Donec non est at libero vulputate rutrum. Morbi ornare lectus quis justo gravida semper. Nulla tellus mi, vulputate adipiscing cursus eu, suscipit id nulla.
                                    </div>
                                    <div class="social-sharing">
                                        <div class="widget widget_socialsharing_widget">
                                            <h3 class="widget-title-modal">Share this product</h3>
                                            <ul class="social-icons">
                                                <li><a target="_blank" title="Facebook" href="#" class="facebook social-icon"><i class="fa fa-facebook"></i></a></li>
                                                <li><a target="_blank" title="Twitter" href="#" class="twitter social-icon"><i class="fa fa-twitter"></i></a></li>
                                                <li><a target="_blank" title="Pinterest" href="#" class="pinterest social-icon"><i class="fa fa-pinterest"></i></a></li>
                                                <li><a target="_blank" title="Google +" href="#" class="gplus social-icon"><i class="fa fa-google-plus"></i></a></li>
                                                <li><a target="_blank" title="LinkedIn" href="#" class="linkedin social-icon"><i class="fa fa-linkedin"></i></a></li>
                                            </ul>
                                        </div>
                                    </div>
                                </div><!-- .product-info -->
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        <!--End of Quickview Product-->		
		<!-- jquery============================================ -->		
        <script src="js/vendor/jquery-1.11.3.min.js"></script>
		<!-- bootstrap JS============================================ -->		
        <script src="js/bootstrap.min.js"></script>
		<!-- wow JS============================================ -->		
        <script src="js/wow.min.js"></script>
		<!-- price-slider JS============================================ -->		
        <script src="js/jquery-price-slider.js"></script>	
        <!-- jquery Venobox js============================================ -->
        <script src="js/venobox.js"></script>	
        <!-- jquery bxslider js============================================ -->
        <script src="js/jquery.bxslider.min.js"></script>
		<!-- meanmenu JS============================================ -->		
        <script src="js/jquery.meanmenu.js"></script>
		<!-- countdown JS============================================ -->		
        <script src="js/jquery.countdown.min.js"></script>
		<!-- owl.carousel JS=========================================== -->		
        <script src="js/owl.carousel.min.js"></script>	
		<!-- Nivo slider js============================================ --> 		
		<script src="js/jquery.nivo.slider.js" type="text/javascript"></script>
		<script src="js/home.js" type="text/javascript"></script>
		<!-- scrollUp JS============================================ -->		
        <script src="js/jquery.scrollUp.min.js"></script>
		<!-- plugins JS	============================================ -->		
        <script src="js/plugins.js"></script>
		<!-- main JS ============================================ -->		
        <script src="js/main.js"></script>
		<script src="js/jquery-1.9.1.min.js"></script>
		
		<!-- custom JS ============================================ -->
		<script type="text/javascript">
		
		/* Deepak Tyagi Code Start*/
		
		function validateName() {
	        var element = document.getElementById('register_username');
	        element.value = element.value.replace(/[-= +!@#$%^&*()_{}|\:;"'?>.<,0-9]/, '');
	    }
		
		$(document).ready(function(){
			$("#register_email").blur(function(){
				 $("#text-register-msg").html("");
		         $("#register_email").css("border-color","#F0F0F0");
		         
			   	 var formInput=$('#register-form #register_email').serialize();	//alert("hi : "+formInput);
			     $.getJSON('user/checkDuplicateEmail', formInput,function(data){ //alert("data-result : "+data.result);
					 if(data.result!=0){
						$("#text-register-msg").html("<font color='red'>This Email Id is Already Registered.</font>");
			        	$("#register_email").css("border-color","#FF0000");
			        	$("#register_email").val("");
			        	$("#register_email").focus();
					 }
			 	});
			return false;
			});
			
			$("#confirm_password").click(function(e){
				$("#text-register-msg").html("Register an account");
			});
		});		
		
		/* Registration Start */
		$("#submitButton").click(function(e){
			e.preventDefault();
			if($('#register_username').val()==""){
				$("#text-register-msg").html("<font color='red'>Please enter name first </font>");     
				$("#register_username").focus();
			}else if($('#register_username').val()==""){
				
			}
			var password = $('#register_password').val();//document.getElementById('register_password').value();
	    	var confirmPassword = $('#confirm_password').val();//document.getElementById('confirm_password').val();
	        if(password!=confirmPassword){						//alert(password+"-"+confirmPassword);
	        	$("#text-register-msg").html("<font color='red'>Password Mismatched</font>");
	        	$("#confirm_password").val("");	   $("#confirm_password").focus();
	        	return false;
	        }else{
	        	var formInputs=$('#register-form').serialize();//alert("======= : "+formInputs);
				$.getJSON('user/registerUser', formInputs, function(data){
					if(data.result>0){
						$("#text-register-msg").html("<font color='green'>Registration has Successfully Completed.</font>");
			        	$("#register_username").val("");	$("#register_email").val("");
			        	$("#register_password").val("");  	$("#confirm_password").val("");
			        	
			        	setTimeout(function(){
			        		$("#text-register-msg").html("<font color='green'>Register an account</font>");
			        	},5000);
					}
				});
	        }
		});
		
		/* Registration END */
				
		/* Deepak Tyagi Code End */
		
		$(document).ready(function(e){
			$('.search-panel .dropdown-menu').find('a').click(function(e){
				e.preventDefault();
				var param = $(this).attr("href").replace("#","");
				var concept = $(this).text();
				$('.search-panel span#search_concept').text(concept);
				$('.input-group #search_param').val(param);
			});
		});
		
		$(function() {
	    
		    var $formLogin = $('#login-form');
		    var $formLost = $('#lost-form');
		    var $formRegister = $('#register-form');
		    var $divForms = $('#div-forms');
		    var $modalAnimateTime = 300;
		    var $msgAnimateTime = 150;
		    var $msgShowTime = 2000;
		    
		    $('#login_register_btn').click( function () { modalAnimate($formLogin, $formRegister) });
		    $('#register_login_btn').click( function () { modalAnimate($formRegister, $formLogin); });
		    $('#login_lost_btn').click( function () { modalAnimate($formLogin, $formLost); });
		    $('#lost_login_btn').click( function () { modalAnimate($formLost, $formLogin); });
		    $('#lost_register_btn').click( function () { modalAnimate($formLost, $formRegister); });
		    $('#register_lost_btn').click( function () { modalAnimate($formRegister, $formLost); });
		    
		    function modalAnimate ($oldForm, $newForm) {
		        var $oldH = $oldForm.height();
		        var $newH = $newForm.height();
		        $divForms.css("height",$oldH);
		        $oldForm.fadeToggle($modalAnimateTime, function(){
		            $divForms.animate({height: $newH}, $modalAnimateTime, function(){
		                $newForm.fadeToggle($modalAnimateTime);
		            });
		        });
		    }
		    
		    function msgFade ($msgId, $msgText) {
		        $msgId.fadeOut($msgAnimateTime, function() {
		            $(this).text($msgText).fadeIn($msgAnimateTime);
		        });
		    }
		    
		    function msgChange($divTag, $iconTag, $textTag, $divClass, $iconClass, $msgText) {
		        var $msgOld = $divTag.text();
		        msgFade($textTag, $msgText);
		        $divTag.addClass($divClass);
		        $iconTag.removeClass("glyphicon-chevron-right");
		        $iconTag.addClass($iconClass + " " + $divClass);
		        setTimeout(function() {
		            msgFade($textTag, $msgOld);
		            $divTag.removeClass($divClass);
		            $iconTag.addClass("glyphicon-chevron-right");
		            $iconTag.removeClass($iconClass + " " + $divClass);
		  		}, $msgShowTime);
		    }
		});
		
		</script>
    </body>
</html>