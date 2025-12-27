<%@ taglib prefix="s" uri="/struts-tags" %>
<!doctype html>
<html class="no-js" lang="">
    <head>
        <meta charset="utf-8">
        <meta http-equiv="x-ua-compatible" content="ie=edge">
        <title>My account || Goetze</title>
        <meta name="description" content="">
        <meta name="viewport" content="width=device-width, initial-scale=1">
		<!-- favicon
		============================================ -->		
        <link rel="shortcut icon" type="image/x-icon" href="../img/favicon.ico">		
		<!-- Google Fonts
		============================================ -->
		<link href='../https://fonts.googleapis.com/css?family=Poppins:400,500,700,300,600' rel='stylesheet' type='text/css'>	   
		<!-- Bootstrap CSS
		============================================ -->		
        <link rel="stylesheet" href="../css/bootstrap.min.css">
		<!-- Font Awesome CSS
		============================================ -->
        <link rel="stylesheet" href="../css/font-awesome.min.css">
		<!-- Stroke 7 Icon CSS
		============================================ -->
        <link rel="stylesheet" href="../css/pe-icon-7-stroke.css">
		<!-- owl.carousel CSS
		============================================ -->
        <link rel="stylesheet" href="../css/owl.carousel.css">
        <link rel="stylesheet" href="../css/owl.theme.css">
        <link rel="stylesheet" href="../css/owl.transitions.css">
		<!-- nivo slider CSS
		============================================ -->
		<link rel="stylesheet" href="../js/css/nivo-slider.css" type="text/css" />
		<link rel="stylesheet" href="../js/css/preview.css" type="text/css" media="screen" />	        
		<!-- jquery-ui CSS
		============================================ -->
        <link rel="stylesheet" href="../css/jquery-ui.css">
		<!-- meanmenu CSS
		============================================ -->
        <link rel="stylesheet" href="../css/meanmenu.min.css">
		<!-- animate CSS
		============================================ -->
        <link rel="stylesheet" href="../css/animate.css">
		<!-- bxslider CSS
		============================================ -->
        <link rel="stylesheet" href="../css/jquery.bxslider.css">
		<!-- Venobox CSS
		============================================ -->	
        <link rel="stylesheet" href="../css/venobox.css" media="screen" />
		<!-- normalize CSS
		============================================ -->
        <link rel="stylesheet" href="../css/normalize.css">
		<!-- main CSS
		============================================ -->
        <link rel="stylesheet" href="../css/main.css">
		<!-- style CSS
		============================================ -->
        <link rel="stylesheet" href="../css/style.css">
		<!-- responsive CSS
		============================================ -->
        <link rel="stylesheet" href="../css/responsive.css">
		<!-- modernizr JS
		============================================ -->		
        <script src="../js/vendor/modernizr-2.8.3.min.js"></script>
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
										<a href="user/accountDetail" title="Sell">
										  <i class="fa fa-inr" aria-hidden="true"></i>
										   Sell
										</a>
										<a href="user/accountDetail" title="Download App">
										  <i class="fa fa-mobile fa-2 aria-hidden=" aria-hidden="true"></i>
										   Download App
										</a>
										<a href="user/accountDetail" title="Track Order">
										   <i class="fa fa-map-marker" aria-hidden="true"></i>
										   Track Order
										</a>
										<a href="user/accountDetail" title="My account">
										   <i class="fa fa-user"></i> 
										   My account
										</a>
										<a href="user/accountDetail" role="button" data-toggle="modal" data-target="#login-modal"><i class="fa fa-unlock-alt"></i> Sign in</a>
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
														<form id="login-form">
															<div class="modal-body">
																<div id="div-login-msg">
																	<div id="icon-login-msg" class="fa fa-chevron-right"></div>
																	<span id="text-login-msg">Type your email and password.</span>
																</div>
																<input id="login_username" class="form-control" type="text" placeholder="E-Mail" required>
																<input id="login_password" class="form-control" type="password" placeholder="Password" required>
																<div class="checkbox" style="text-align:left;">
																	<label>
																		<input type="checkbox"> Remember me
																	</label>
																</div>
															</div>
															<div class="modal-footer">
																<div>
																	<button type="submit" class="btn btn-primary btn-lg btn-block">Login</button>
																</div>
																<div style="margin:15px 0px;">
																	<center>
																		<label>
																			Or Login With
																		</label>
																	</center>
																	<div class="col-xs-12 col-sm-12">
																		<div class="onl_login" style="margin:10px 0px;">
																			<div class="row onl_socialButtons">
																				<div class="col-xs-6 col-sm-6">
																					<a href="user/accountDetail" class="btn btn-block onl_btn-facebook" data-toggle="tooltip" data-placement="top" title="Facebook">
																					  <i class="fa fa-facebook fa-2x"></i>
																					  <span class="hidden-xs"></span>
																					</a>
																				</div>
																				<div class="col-xs-6 col-sm-6">
																					<a href="user/accountDetail" class="btn btn-block onl_btn-google-plus" data-toggle="tooltip" data-placement="top" title="Google Plus">
																					  <i class="fa fa-google-plus fa-2x"></i>
																					  <span class="hidden-xs"></span>
																					</a>
																				</div>
																			</div>
																		</div>
																	</div>
																</div>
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
																<input id="register_username" class="form-control" type="text" placeholder="E-Mail" required>
																<input id="register_email" class="form-control" type="text" placeholder="Password" required>
																<input id="register_password" class="form-control" type="password" placeholder="Re-Enter Password" required>
															</div>
															<div class="modal-footer">
																<div>
																	<button type="submit" class="btn btn-primary btn-lg btn-block">Register</button>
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
        <!-- Breadcrumbs Area Start -->
        <div class="breadcrumbs-area">
            <div class="container">
                <div class="row">
                    <div class="col-lg-12 col-md-12 col-sm-12 col-xs-12">
                        <div class="breadcrumb-single">
                            <ul class="breadcrumbs">
                                <li><a href="index.html" title="Return to Home">
                                    <i class="fa fa-home"></i>
                                    Home
                                </a></li>
                                <li>
                                    <span>></span>
                                </li>
                                <li>My account </li>
                            </ul>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        <!-- Breadcrumbs Area End -->		
		<!-- My Account Area Start -->
		<div class="my-account-area section-padding2">
			<div class="container">
				<div class="row">
					<div class="col-md-12">
						<h1 class="heading-title">Procced to Checkout </h1>
						<p>Welcome to your account. Here you can manage all of your personal information and orders.</p>
					</div>
				</div>
				<div class="row">
					<div class="addresses-lists">
						<div class="col-xs-12 col-sm-6 col-lg-6">
							<div class="panel-group" id="accordion" role="tablist" aria-multiselectable="true">
								<div class="panel panel-default">
									<div class="panel-heading" role="tab" id="headingOne">
										<h4 class="panel-title">
											<a role="button" data-toggle="collapse" data-parent="#accordion" href="#collapseOne" aria-expanded="true" aria-controls="collapseOne">
												<i class="fa fa-building"></i>
											   <span>Add my first address</span>
											</a>
										</h4>
									</div><!--for default open first tab replace this class with "panel-collapse collapse in" from"panel-collapse collapse" -->
									<div id="collapseOne" class="panel-collapse collapse" role="tabpanel" aria-labelledby="headingOne">
										<div class="panel-body">
											<div class="coupon-info">
												<h1 class="heading-title">Your addresses </h1>
												<p class="coupon-text">To add a new address, please fill out the form below.</p>
												<p class="required">*Required field</p>
												<form action="#">
													<p class="form-row">
														<label>Your Full Name<span class="required">*</span></label>
														<input type="text" />
													</p>
													<p class="form-row">
														<label>Address<span class="required">*</span></label>
														<input type="text" />
													</p>
													<p class="form-row">
														<label>City<span class="required">*</span></label>
														<input type="text" />
													</p>
													<div class="country-select shop-select">
														<label>Country <span class="required">*</span></label>
														<select>
															<option value="volvo">Bangladesh</option>
															<option value="saab">Algeria</option>
															<option value="mercedes">Afghanistan</option>
															<option value="audi">Ghana</option>
															<option value="audi2">Albania</option>
															<option value="audi3">Bahrain</option>
															<option value="audi4">Colombia</option>
															<option value="audi5">Dominican Republic</option>
														</select> 										
													</div>
													<p class="form-row">
														<label>Mobile phone<span class="required">*</span></label>
														<input type="text" />
													</p>
													<p class="required">** You must register at least one phone number.</p>
													<p class="form-row order-notes">
														<label>Additional information</label>
														<textarea></textarea>
													</p>
													<p class="form-row">
														<label>Please assign an address title for future reference.<span class="required">*</span></label>
														<input type="text" />
													</p>
													<a title="Save" class="btn btn-default button button-small" href="index.html">
														<span>
															  Save
															<i class="fa fa-chevron-right"></i>
														</span>
													</a>
												</form>
											</div>
										</div>
									</div>
								</div>
								<div class="panel panel-default">
									<div class="panel-heading" role="tab" id="headingTwo">
										<h4 class="panel-title">
											<a class="collapsed" role="button" data-toggle="collapse" data-parent="#accordion" href="#collapseTwo" aria-expanded="false" aria-controls="collapseTwo">
												<i class="fa fa-list-ol"></i>
												<span>My credit slips</span>
											</a>
										</h4>
									</div>
									<div id="collapseTwo" class="panel-collapse collapse" role="tabpanel" aria-labelledby="headingTwo">
										<div class="panel-body">
											<div class="coupon-info">
												<h1 class="heading-title">Order history </h1>
												<p class="coupon-text">Here are the orders you've placed since your account was created.</p>
												<div class="order-history">
													<p class="alert">You have not placed any orders.</p>
												</div>
											</div>
										</div>
									</div>
								</div>
								<div class="panel panel-default">
									<div class="panel-heading" role="tab" id="headingThree">
										<h4 class="panel-title">
											<a class="collapsed" role="button" data-toggle="collapse" data-parent="#accordion" href="#collapseThree" aria-expanded="false" aria-controls="collapseThree">
												<i class="fa fa-file-o"></i>
												<span>My addresses</span>
											</a>
										</h4>
									</div>
									<div id="collapseThree" class="panel-collapse collapse" role="tabpanel" aria-labelledby="headingThree">
										<div class="panel-body">
											<div class="coupon-info">
												<h1 class="heading-title">Order history </h1>
												<p class="coupon-text">Here are the orders you've placed since your account was created.</p>
												<div class="order-history">
													<p class="alert">You have not placed any orders.</p>
												</div>
											</div>
										</div>
									</div>
								</div>
								<div class="panel panel-default">
									<div class="panel-heading" role="tab" id="headingFour">
										<h4 class="panel-title">
											<a class="collapsed" role="button" data-toggle="collapse" data-parent="#accordion" href="#collapseFour" aria-expanded="false" aria-controls="collapseFour">
												<i class="fa fa-building"></i>
												<span>My personal information</span>
											</a>
										</h4>
									</div>
									<div id="collapseFour" class="panel-collapse collapse" role="tabpanel" aria-labelledby="headingFour">
										<div class="panel-body">
											<div class="coupon-info">
												<h1 class="heading-title">Your personal information</h1>
												<p class="coupon-text">Please be sure to update your personal information if it has changed.</p>
												<p class="required">*Required field</p>
												<form action="#">
													<p class="form-row">
														<label><span class="required">*</span>Social title</label>
														<div class="radio-inline">
															<label class="top">
																<span class="checked">
																	<input type="radio" /> 
																</span>
																Mr.
															</label>
														</div>
														<div class="radio-inline">
															<label class="top">
																<span class="checked">
																	<input type="radio" /> 
																</span>
																Mrs.
															</label>
														</div>
													</p>
													<p class="form-row">
														<label><span class="required">*</span>Your Full Name</label>
														<input type="text" />
													</p>
													<p class="form-row">
														<label><span class="required">*</span>E-mail address</label>
														<input type="text" />
													</p>
													<div class="country-select shop-select">
														<label>Date of Birth</label>
														<div class="row">
															<div class="col-xs-4">
																<select>
																	<option>1</option>
																	<option>2</option>
																	<option>3</option>
																	<option>4</option>
																	<option>5</option>
																	<option>6</option>
																	<option>7</option>
																	<option>8</option>
																	<option>9</option>
																	<option>10</option>
																	<option>11</option>
																	<option>12</option>
																	<option>13</option>
																	<option>14</option>
																	<option>15</option>
																	<option>16</option>
																	<option>17</option>
																	<option>18</option>
																	<option>19</option>
																	<option>20</option>
																	<option>21</option>
																	<option>22</option>
																	<option>23</option>
																	<option>24</option>
																	<option>25</option>
																	<option>26</option>
																	<option>27</option>
																	<option>28</option>
																	<option>29</option>
																	<option>30</option>
																</select> 																
															</div>
															<div class="col-xs-4">
																<select>
																	<option>January</option>
																	<option>February </option>
																	<option>March </option>
																	<option>April </option>
																	<option>May </option>
																	<option>June </option>
																	<option>July </option>
																	<option>August </option>
																	<option>September </option>
																	<option>October </option>
																	<option>November </option>
																	<option>December </option>
																</select> 																
															</div>
															<div class="col-xs-4">
																<select>
																	<option>1990</option>
																	<option>1991</option>
																	<option>1992</option>
																	<option>1993</option>
																	<option>1994</option>
																	<option>1995</option>
																	<option>1996</option>
																	<option>1997</option>
																	<option>1998</option>
																	<option>1999</option>
																	<option>2000</option>
																	<option>2001</option>
																	<option>2002</option>
																	<option>2003</option>
																	<option>2004</option>
																	<option>2005</option>
																	<option>2006</option>
																	<option>2007</option>
																	<option>2008</option>
																	<option>2009</option>
																	<option>2010</option>
																	<option>2011</option>
																	<option>2012</option>
																	<option>2013</option>
																	<option>2014</option>
																	<option>2016</option>
																	<option>2016</option>
																	<option>2017</option>
																	<option>2018</option>
																	<option>2019</option>
																	<option>2020</option>
																</select> 																
															</div>
														</div>										
													</div>
													<p class="form-row">
														<label><span class="required">*</span>Current Password</label>
														<input type="text" />
													</p>
													<p class="form-row">
														<label>New Password</label>
														<input type="text" />
													</p>
													<p class="form-row">
														<label>Confirmation</label>
														<input type="text" />
													</p>
													<div class="checkbox">
														<label>
															<span><input type="checkbox" /></span>
															Sign up for our newsletter!
														</label>
													</div>
													<div class="checkbox">
														<label>
															<span><input type="checkbox" /></span>
															Receive special offers from our partners!
														</label>
													</div>
													<a title="Save" class="btn btn-default button button-small" href="index.html">
														<span>
															  Save
															<i class="fa fa-chevron-right"></i>
														</span>
													</a>
												</form>
											</div>
										</div>
									</div>
								</div>
							</div>
						</div>
						<div class="col-xs-12 col-sm-6 col-lg-6">
							<div class="myaccount-link-list">								
								<div class="panel panel-default">
									<div class="panel-heading">
										<h4 class="panel-title">
											<a  href="wishlist.html">
												<i class="fa fa-heart"></i>
												<span>My wishlists</span>
											</a>
										</h4>
									</div>
								</div>
								<div class="panel panel-default">
									<div class="panel-heading">
										<h4 class="panel-title">
											<a  href="cart.html">
												<i class="fa fa-list-ol"></i>
												<span>Order history and details</span>
											</a>
										</h4>
									</div>
								</div>
							</div>
						</div>
					</div>
				</div>
				<div class="row">
					<div class="col-md-12">
						<div class="create-account-button pull-left">
							<a href="index.html" class="btn btn-default button button-small" title="Home">
								<span>
									<i class="fa fa-chevron-left"></i>
									  Home
								</span>
							</a>
						</div>
					</div>
				</div>
			</div>
		</div>
		<!-- My Account Area End -->
		<!--Brand Area Start-->
		<div class="brand-area section-padding2">
		    <div class="container">
		        <div class="row">		            
	                <div class="brand-list">
                        <div class="col-md-12">
                            <div class="single-brand">
                                <a href="http://bootexperts.com/"><img src="img/brand/1.jpg" alt=""></a>
                            </div>
                        </div>
                        <div class="col-md-12">
                            <div class="single-brand">
                                <a href="http://bootexperts.com/"><img src="img/brand/2.jpg" alt=""></a>
                            </div>
                        </div> 
                        <div class="col-md-12">
                            <div class="single-brand">
                                <a href="http://bootexperts.com/"><img src="img/brand/3.jpg" alt=""></a>
                            </div>
                        </div>
                        <div class="col-md-12">
                            <div class="single-brand">
                                <a href="http://bootexperts.com/"><img src="img/brand/4.jpg" alt=""></a>
                            </div>
                        </div>
                        <div class="col-md-12">
                            <div class="single-brand">
                                <a href="http://bootexperts.com/"><img src="img/brand/5.jpg" alt=""></a>
                            </div>
                        </div>
                        <div class="col-md-12">
                            <div class="single-brand">
                                <a href="http://bootexperts.com/"><img src="img/brand/6.jpg" alt=""></a>
                            </div>
                        </div>
                        <div class="col-md-12">
                            <div class="single-brand">
                                <a href="http://bootexperts.com/"><img src="img/brand/7.jpg" alt=""></a>
                            </div>
                        </div>                      
	                </div>
		        </div>
		    </div>
		</div>
		<!--Brand Area End-->
		<!--News Letter Area Start-->	
		<div class="news-letter-area section-padding">
		    <div class="container">
		        <div class="row">
		            <div class="col-lg-7 col-md-7  col-sm-7 col-xs-12">
						<div class="banner-image">
							<a href="#">
								<img src="img/news-letter.jpg" alt="">
							</a>
						</div>		                
		            </div>
		            <div class="col-lg-5 col-md-5 col-sm-5 col-xs-12">
		                <div class="letter-box">
		                    <div class="letter-title">
		                        <h4>Newsletter</h4>
		                        <i class="fa fa-envelope-o"></i>
		                    </div>
		                    <p>Subscribe to our email newsletter & receive updates right in your inbox.</p>
		                    <form  class="search-box" action="#" method="POST">
		                        <div>
									<input type="text" name="s" id="search-letter" value="Enter your e-mail">
		                            <button type="submit" id="search-letter-btn" class="btn btn-search">
                                        <i class="fa fa-paper-plane-o"></i>
                                    </button>
		                        </div>
		                    </form>
		                </div>
		            </div>
		        </div>
		    </div>
		</div>
		<!--News Letter Area End-->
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
							<p>Copyright <a href="http://bootexperts.com/" target="_blank">BootExperts</a> All rights reserved.</p>						
						</div>
                    </div>
		        </div>
		    </div>
		    <!--Footer Bottom Area End-->
		</div>
		<!--Footer Area End-->
		<!-- jquery
		============================================ -->		
        <script src="js/vendor/jquery-1.11.3.min.js"></script>
		<!-- bootstrap JS
		============================================ -->	
        <script src="js/bootstrap.min.js"></script>
		<!-- wow JS
		============================================ -->		
        <script src="js/wow.min.js"></script>
		<!-- price-slider JS
		============================================ -->		
        <script src="js/jquery-price-slider.js"></script>	
        <!-- jquery Venobox js
		============================================ -->
        <script src="js/venobox.js"></script>	
        <!-- jquery bxslider js
		============================================ -->
        <script src="js/jquery.bxslider.min.js"></script>
		<!-- meanmenu JS
		============================================ -->		
        <script src="js/jquery.meanmenu.js"></script>
		<!-- countdown JS
		============================================ -->		
        <script src="js/jquery.countdown.min.js"></script>
		<!-- owl.carousel JS
		============================================ -->		
        <script src="js/owl.carousel.min.js"></script>	
		<!-- Nivo slider js
		============================================ --> 		
		<script src="js/jquery.nivo.slider.js" type="text/javascript"></script>
		<script src="js/home.js" type="text/javascript"></script>
		<!-- scrollUp JS
		============================================ -->		
        <script src="js/jquery.scrollUp.min.js"></script>
		<!-- plugins JS
		============================================ -->		
        <script src="js/plugins.js"></script>
		<!-- main JS
		============================================ -->		
        <script src="js/main.js"></script>
		
<script type="text/javascript">
		$(document).ready(function(e){
			$('.search-panel .dropdown-menu').find('a').click(function(e) {
				e.preventDefault();
				var param = $(this).attr("href").replace("#","");
				var concept = $(this).text();
				$('.search-panel span#search_concept').text(concept);
				$('.input-group #search_param').val(param);
			});
		});
		</script>
		<script>
	$(function() {
    
    var $formLogin = $('#login-form');
    var $formLost = $('#lost-form');
    var $formRegister = $('#register-form');
    var $divForms = $('#div-forms');
    var $modalAnimateTime = 300;
    var $msgAnimateTime = 150;
    var $msgShowTime = 2000;

    $("form").submit(function () {
        switch(this.id) {
            case "login-form":
                var $lg_username=$('#login_username').val();
                var $lg_password=$('#login_password').val();
                if ($lg_username == "ERROR") {
                    msgChange($('#div-login-msg'), $('#icon-login-msg'), $('#text-login-msg'), "error", "glyphicon-remove", "Login error");
                } else {
                    msgChange($('#div-login-msg'), $('#icon-login-msg'), $('#text-login-msg'), "success", "glyphicon-ok", "Login OK");
                }
                return false;
                break;
            case "lost-form":
                var $ls_email=$('#lost_email').val();
                if ($ls_email == "ERROR") {
                    msgChange($('#div-lost-msg'), $('#icon-lost-msg'), $('#text-lost-msg'), "error", "glyphicon-remove", "Send error");
                } else {
                    msgChange($('#div-lost-msg'), $('#icon-lost-msg'), $('#text-lost-msg'), "success", "glyphicon-ok", "Send OK");
                }
                return false;
                break;
            case "register-form":
                var $rg_username=$('#register_username').val();
                var $rg_email=$('#register_email').val();
                var $rg_password=$('#register_password').val();
                if ($rg_username == "ERROR") {
                    msgChange($('#div-register-msg'), $('#icon-register-msg'), $('#text-register-msg'), "error", "glyphicon-remove", "Register error");
                } else {
                    msgChange($('#div-register-msg'), $('#icon-register-msg'), $('#text-register-msg'), "success", "glyphicon-ok", "Register OK");
                }
                return false;
                break;
            default:
                return false;
        }
        return false;
    });
    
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
	
	<script>
/* affix the navbar after scroll below header */
$('#nav').affix({
      offset: {
        top: $('header').height()-$('#nav').height()
      }
});	

/* highlight the top nav as scrolling occurs */
$('body').scrollspy({ target: '#nav' })

/* smooth scrolling for scroll to top */
$('.scroll-top').click(function(){
  $('body,html').animate({scrollTop:0},1000);
})

/* smooth scrolling for nav sections */
$('#nav .navbar-nav li>a').click(function(){
  var link = $(this).attr('href');
  var posi = $(link).offset().top+20;
  $('body,html').animate({scrollTop:posi},700);
})
</script>
    </body>
</html>