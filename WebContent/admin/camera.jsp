<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="utf-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <meta name="description" content="">
    <meta name="author" content="">

    <title>SB Admin 2 - Bootstrap Admin Theme</title>

    <!-- Bootstrap Core CSS -->
    <link href="bower_components/bootstrap/dist/css/bootstrap.min.css" rel="stylesheet">

    <!-- MetisMenu CSS -->
    <link href="bower_components/metisMenu/dist/metisMenu.min.css" rel="stylesheet">

    <!-- Custom CSS -->
    <link href="dist/css/sb-admin-2.css" rel="stylesheet">

    <!-- Custom Fonts -->
    <link href="bower_components/font-awesome/css/font-awesome.min.css" rel="stylesheet" type="text/css">

    <!-- HTML5 Shim and Respond.js IE8 support of HTML5 elements and media queries -->
    <!-- WARNING: Respond.js doesn't work if you view the page via file:// -->
    <!--[if lt IE 9]>
        <script src="https://oss.maxcdn.com/libs/html5shiv/3.7.0/html5shiv.js"></script>
        <script src="https://oss.maxcdn.com/libs/respond.js/1.4.2/respond.min.js"></script>
    <![endif]-->
    
	<link href="http://code.jquery.com/ui/1.10.4/themes/ui-lightness/jquery-ui.css" rel="stylesheet">
    
	<style>
	.tabs{
	   margin-left:25px;
	}
	/*----------------------------------------------*/
	
.ui-autocomplete {
            max-height: 100px;
            overflow-y: auto;
            /* prevent horizontal scrollbar */
            overflow-x: hidden;
            /* add padding to account for vertical scrollbar */
            padding-right: 20px;
    }
    /* IE 6 doesn't support max-height
     * we use height instead, but this forces the menu to always be this tall
     */
    * html .ui-autocomplete {
        height: 100px;
    }
 
/*--------------------------*/
	 select{
	   background:#eee;
       height: 34px;
       font-size: 14px;
	 }
	
    </style>	
	
</head>

<body>

    <div id="wrapper">

                <!-- Navigation -->
        <nav class="navbar navbar-default navbar-static-top" role="navigation" style="margin-bottom: 0">
            <div class="navbar-header">
                <button type="button" class="navbar-toggle" data-toggle="collapse" data-target=".navbar-collapse">
                    <span class="sr-only">Toggle navigation</span>
                    <span class="icon-bar"></span>
                    <span class="icon-bar"></span>
                    <span class="icon-bar"></span>
                </button>
                <a class="navbar-brand" href="index.html">Welcome To Admin Panel</a>
            </div>
            <!-- /.navbar-header -->

            <ul class="nav navbar-top-links navbar-right">
                
				<li class="dropdown">
                    <a  href="#">Home</a>
                </li>
				
				<li class="dropdown">
                    <a  href="manageCategory">Manage Category</a>
                </li>
				
				<li class="dropdown">
                    <a  href="#">Home</a>
                </li>
                
				<!-- /.dropdown -->
				
                <li class="dropdown">
                    <a class="dropdown-toggle" data-toggle="dropdown" href="#">
                        <i class="fa fa-user fa-fw"></i>  <i class="fa fa-caret-down"></i>
                    </a>
                    <ul class="dropdown-menu dropdown-user">
                        <li><a href="#"><i class="fa fa-lock fa-fw"></i> Change Password</a>
                        </li>
                        <li class="divider"></li>
                        <li><a href="login.html"><i class="fa fa-power-off fa-fw"></i> Logout</a>
                        </li>
                    </ul>
                    <!-- /.dropdown-user -->
                </li>
                <!-- /.dropdown -->
				
				
            </ul>
            <!-- /.navbar-top-links -->

            <div class="navbar-default sidebar" role="navigation">
                <div class="sidebar-nav navbar-collapse">
                    <ul class="nav" id="side-menu">
                        <li class="sidebar-search">
                                <button class="btn btn-default" type="button">
								  <a href="manageCategory" style="text-decoration: none;">
								     Refresh Category List
								  </a>
                                </button>
                            <!-- /input-group -->
                        </li>
                        <!--  ----------------------Category Start--------------------------------    --> 
                        <s:iterator value="categoryList" var="category">
                        <li>
                            <a href="#"><i class="fa fa-sitemap fa-fw"></i> <s:property value="categoryName"/> <span class="fa arrow"></span></a>
                            <ul class="nav nav-second-level">
                            
                           <!--  ----------------------Sub Category Start--------------------------------    -->  
                              <s:iterator value="subCategoryList" var="subCategory"> 
		                      <s:if test="#category.id==#subCategory.category.id">
                                <li>
                                    <a href="#"> <s:property value="subCategoryName"/> <span class="fa arrow"></span></a>
                                    <ul class="nav nav-third-level">
                              <!--  ----------------------Category Item Start--------------------------------    -->
                                     <s:iterator value="categoryItemList" var="categoryItem"> 
		                              <s:if test="#subCategory.id==#categoryItem.subCategory.id">
		                             
                                        <li>
                                            <a href="addProduct?category=<s:property value='categoryName.replaceAll(" & ", " and ")'/>&subCategory=<s:property value='subCategoryName.replaceAll(" & ", " and ")'/>&categoryItem=<s:property value='categoryItemName.replaceAll(" & ", " and ")'/>"><s:property value="categoryItemName"/></a>
                                        </li>
                                        
                                      </s:if>
                                     </s:iterator>
                               <!--  -----------------------End Category Item-------------------------------    -->
                                    </ul>
                                    <!-- /.nav-third-level -->
                                </li>
                              </s:if>
                              </s:iterator>
                           <!--  ----------------------End Sub Category--------------------------------    -->  
                            </ul>
                            <!-- /.nav-second-level -->
                        </li>
                        
                        </s:iterator>
					
					 <!--  ----------------------End Category--------------------------------    -->
					    
                    </ul>
                </div>
                <!-- /.sidebar-collapse -->
            </div>
            <!-- /.navbar-static-side -->
        </nav>

        <div id="page-wrapper">
            <div class="row">
                <div class="col-lg-12">
                    <h1 class="page-header">Camera</h1>
                </div>
                <!-- /.col-lg-12 -->
            </div>
            <!-- /.row -->
            <div class="row">
                <div class="col-lg-12">
                    <div class="panel panel-default">
                        <div class="panel-heading">
						
						<a href="#" class="tabs" id="vital_info_tab">Vital Info</a>
						<a href="#" class="tabs" id="offer_tab">Offer</a>
						<a href="#" class="tabs" id="images_tab">Images</a>
						<a href="#" class="tabs" id="descriptions_keywords_tab">Descriptions & Keywords</a>
						<a href="#" class="tabs" id="more_details_tab">More Details</a>
                            
                        </div>
                        <div class="panel-body">
                            <div class="row">
                                <div class="col-lg-9">
								
								<form class="form-horizontal" role="form">
								     
									 <div id="vital_info">
                                     <div class="form-group">
                                            <label for="inputType" class="col-sm-4 control-label">Item Title</label>
											<div class="col-sm-8">
                                            <input class="form-control" placeholder="Kingston DataTraveler 101 Gen 2 8GB USB Drive - Red">
                                            <p class="help-block">Example block-level help text here.</p>
                                        </div>
										</div>
										<div class="form-group">
                                            <label for="inputType" class="col-sm-4 control-label">Manufacturer</label>
											<div class="col-sm-8">
                                            <input class="form-control" placeholder="Ex: Hewlett Packard">
                                            <p class="help-block">Example block-level help text here.</p>
                                        </div>
										</div>
										<div class="form-group">
                                            <label for="inputType" class="col-sm-4 control-label">Brand Name</label>
											<div class="col-sm-8">
                                            <input class="form-control" placeholder="Ex: Compaq">
                                            <p class="help-block">Example block-level help text here.</p>
                                        </div>
										</div>
										<div class="form-group">
                                            <label for="inputType" class="col-sm-4 control-label">Model Number</label>
											<div class="col-sm-8">
                                            <input class="form-control" placeholder="Ex: AK3-AT1-GL-M-X, MC700LL/A">
                                            <p class="help-block">Example block-level help text here.</p>
                                        </div>
										</div>
										<div class="form-group">
                                            <label for="inputType" class="col-sm-4 control-label">Colour</label>
											<div class="col-sm-8">
                                            <input class="form-control" placeholder="Ex: red">
                                            <p class="help-block">Example block-level help text here.</p>
                                        </div>
										</div>
										<div class="form-group">
                                            <label for="inputType" class="col-sm-4 control-label">Colour Map</label>
											<div class="col-sm-8">
                                            <input class="form-control" id="color_map" placeholder="Ex: red">
										
                                            <p class="help-block">Example block-level help text here.</p>
                                        </div>
										</div>
										
										<div class="form-group">
                                            <label for="inputType" class="col-sm-4 control-label">Hardware Platform</label>
											<div class="col-sm-8">
                                            <input class="form-control" id="hardware_latform" placeholder="Linux">
                                            <p class="help-block">Example block-level help text here.</p>
                                        </div>
										</div>
										<div class="form-group">
                                            <label for="inputType" class="col-sm-4 control-label">Processor Speed</label>
											<div class="col-sm-4">
											<input class="form-control">
											</div>
											<div class="col-sm-3">
                                            <select>
                                            <option value="GHz">GHz</option>
                                             <option value="GHz">MHz</option>
                                              
                                               </select>
                                           
                                        </div>
										</div>
										
										<div class="form-group">
                                            <label for="inputType" class="col-sm-4 control-label">Size</label>
											<div class="col-sm-8">
                                            <input class="form-control" placeholder="Ex: 2T, 6X, 12, Small, X-Large, 18 months, 14 Tall, 28Wx32L">
                                            <p class="help-block">Example block-level help text here.</p>
                                        </div>
										</div>
										<div class="form-group">
                                            <label for="inputType" class="col-sm-4 control-label">AC Adapter Included</label>
											<div class="col-sm-8">
                                            <input class="form-control" placeholder="Ex: AC Adapter Included">
                                            <p class="help-block">Example block-level help text here.</p>
                                        </div>
										</div>
										<div class="form-group">
                                            <label for="inputType" class="col-sm-4 control-label">Product ID</label>
										
											<div class="col-sm-4">
											
                                            <input class="form-control">
											
                                        </div>
										
											<div class="col-sm-3">
											<select>
                                            <option value="GHz">EAN</option>
                                             <option value="GHz">GTIN</option>
											 <option value="GHz">UPC</option>
                                              
                                               </select>
                                            </div>
											</div>
										</div>
										
										
										
										
										
										<div id="offer" style="display:none;">
	                                      <div class="form-group">
                                            <label for="inputType" class="col-sm-4 control-label">SKU</label>
											<div class="col-lg-8">
                                            <input class="form-control" placeholder="Ex: 1337183618">
                                            <p class="help-block">Example block-level help text here.</p>
                                        </div>
										</div>
										<div class="form-group">
                                            <label for="inputType" class="col-sm-4 control-label">Country of Origin </label>
											<div class="col-lg-4">
                                            <input class="form-control" >
                                            </div>											
											
										</div>
										<div class="form-group">
                                            <label for="inputType" class="col-sm-4 control-label">Seller Warranty Discription </label>
											<div class="col-lg-8">
                                            <input class="form-control" placeholder="Ex: one year warranty on parts and labour">
                                            <p class="help-block">Example block-level help text here.</p>
                                        </div>
										</div>
										<div class="form-group">
                                            <label for="inputType" class="col-sm-4 control-label">Releasease Date </label>
											<div class="col-lg-8">
                                             <input type="text" id="releasease_date" class="form-control"></input>
                                              
                                        </div>
										</div>
										<div class="form-group">
                                            <label for="inputType" class="col-sm-4 control-label">Restock Date</label>
											<div class="col-lg-8">
                                             <input type="text" id="restock_date" class="form-control"></input>
                                               
                                        </div>
										</div>
									<div class="form-group">
                                            
                                            <div class="checkbox">
                                                <label for="inputType" class="col-sm-4 control-label">
												
                                                   Is Gift Wrap Available?
													</label>
													<div class="col-lg-8">
													<input type="checkbox" value="" style="width:20%">
													</div>
                                                </div>
                                            </div>
											<div class="form-group">
                                            <div class="checkbox">
                                                <label for="inputType" class="col-sm-4 control-label">
												
                                                    Is Gift Wrap Available?
													</label>
													<div class="col-lg-8">
													<input type="checkbox" value="" style="width:20%">
													</div>
                                                
                                            </div>
                                            
                                        </div>
                                        <div class="form-group">
                                            <label for="inputType" class="col-sm-4 control-label">Condition Note </label>
											<div class="col-lg-8">
											<textarea class="form-control" rows="5" placeholder="Ex: dust cover missing some scraches on the front"></textarea>
                                             
      
     
                                            </div>
                                        </div>
										<div class="form-group">
                                            <label for="inputType" class="col-sm-4 control-label">Legal Disclaimer </label>
											<div class="col-lg-8">
											<textarea class="form-control" rows="5" +placeholder="Ex: Please check local law before purchasing this product"></textarea>
                                             
      
     
                                            
                                        </div>
										</div>
										
										<div class="form-group">
                                            <label for="inputType" class="col-sm-4 control-label">Quantity</label>
											<div class="col-lg-8">
                                            
											<input type="number"  maxlength="25"  min="0" value="" >
                                            <p class="help-block">Example block-level help text here.</p>
                                        </div>
										</div>
										<div class="form-group">
                                            <label for="inputType" class="col-sm-4 control-label">Condition</label>
											<div class="col-lg-8">
											
											
                                            <select>
                                            <option value="NEW">NEW</option>
                                             <option value="OLD">OLD</option>
                                              
                                               </select>
                                            <p class="help-block">Example block-level help text here.</p>
                                        </div>
										</div>
										
										
										
										
										<div class="form-group">
                                            <label for="inputType" class="col-sm-4 control-label">Your Pricee</label>
											<div class="col-md-6">
											
							<span class="currency number-symbol" style="background:#EEE">
								Rs.</span>
							<input type="text" step="any"  pattern="-?[\d,.\ ]+" id="standard_price" value=""  size="10" placeholder="">
</div>
                                        
										</div>
										<div class="form-group">
                                            <label for="inputType" class="col-sm-4 control-label">Fulfiilment latency </label>
											<div class="col-lg-8">
                                            <input type="number"  maxlength="25"  max="30" min="1" value="">
                                            <p class="help-block">Example block-level help text here.</p>
                                        </div>
										</div>
										<div class="form-group">
                                            <label for="inputType" class="col-sm-4 control-label">Sale Price</label>
											<div class="col-lg-8">
                                           <span class="currency number-symbol" style="background:#EEE">
								Rs.</span>
							<input type="text" step="any"  pattern="-?[\d,.\ ]+" id="standard_price" value=""  size="10" placeholder="">
                                            <p class="help-block">Example block-level help text here.</p>
                                        </div>
										</div>
										<div class="form-group">
										<label for="inputType" class="col-sm-4 control-label">Sale Start Date</label>
										<div class="col-lg-8">
                                             <input type="text" id="sale_start_date" class="form-control"></input>
                                               
                                        </div>
										</div>
										<div class="form-group">
										<label for="inputType" class="col-sm-4 control-label">Sale End Date</label>
										<div class="col-lg-8">
                                             <input type="text" id="sale_end_date" class="form-control"></input>
                                              </div>
										</div>
										<div class="form-group">
										<label for="inputType" class="col-sm-4 control-label">Start selling Date</label>
										<div class="col-lg-8">
                                             <input type="text" id="start_selling_date" class="form-control"></input>
                                                                                      </div>
										</div>
										
										
										
										
										
										
										
										
										
										
										
										
										
										
                                        <div class="form-group">
                                            <label for="inputType" class="col-sm-4 control-label">Fulfillment Channel</label>
											
                                            <div class="radio">
                                                
												<div class="col-lg-8">
												
                                                    <input type="radio" name="optionsRadios" id="optionsRadios1" value="option1" checked>I want to ship this item myself to the customer if it sells.
                                                </div>
												
                                            </div>
											<label for="inputType" class="col-sm-4 control-label"></label>
                                            <div class="radio">
                                                
												<div class="col-lg-8">
                                                    <input type="radio" name="optionsRadios" id="optionsRadios2" value="option2">I want Amazon to ship and provide customer service for my items if they sell. Learn more
                                                </div>
												
                                           </div>
                                           
                                        </div>
										</div>
										
										
										
										
										
										
										<div id="images" style="display:none;">
										<div class="form-group">
                                            <label for="inputType" class="col-sm-4 control-label">Color Image URL</label>
											 <div class="col-sm-8">
                                                <input class="form-control" placeholder="Kingston DataTraveler 101 Gen 2 8GB USB Drive - Red">
                                                <p class="help-block">Example block-level help text here.</p>
                                             </div>
										</div>
										<div class="form-group">
                                            <label for="inputType" class="col-sm-4 control-label">Left View Image URL</label>
											<div class="col-sm-8">
                                               <input class="form-control" placeholder="Ex: Hewlett Packard">
                                               <p class="help-block">Example block-level help text here.</p>
                                            </div>
										</div>
										<div class="form-group">
                                            <label for="inputType" class="col-sm-4 control-label">Right View Image URL</label>
											 <div class="col-sm-8">
                                                <input class="form-control" placeholder="Ex: Compaq">
                                                <p class="help-block">Example block-level help text here.</p>
                                             </div>
										</div>
										<div class="form-group">
                                            <label for="inputType" class="col-sm-4 control-label">Front View Image URL</label>
											 <div class="col-sm-8">
                                               <input class="form-control" placeholder="Ex: AK3-AT1-GL-M-X, MC700LL/A">
                                               <p class="help-block">Example block-level help text here.</p>
                                              </div>
										</div>
										<div class="form-group">
                                            <label for="inputType" class="col-sm-4 control-label">Back View Image URL</label>
											 <div class="col-sm-8">
                                                <input class="form-control" placeholder="Ex: red">
                                                <p class="help-block">Example block-level help text here.</p>
                                              </div>
										</div>
										<div class="form-group">
                                            <label for="inputType" class="col-sm-4 control-label">Top View Image URL</label>
											  <div class="col-sm-8">
                                                <input class="form-control" placeholder="Ex: red">
                                                <p class="help-block">Example block-level help text here.</p>
                                              </div>
										</div>
										
										<div class="form-group">
                                            <label for="inputType" class="col-sm-4 control-label">Bottom View Image URL</label>
											  <div class="col-sm-8">
                                                 <input class="form-control" placeholder="Linux">
                                                 <p class="help-block">Example block-level help text here.</p>
                                              </div>
										</div>
										</div>
										
										
										
										
										
										
										<div id="descriptions_keywords" style="display:none;">
										44444444444444444444444444444444444444444444444444444444
                                        <div class="form-group">
                                            <label for="inputType" class="col-sm-4 control-label">SKU</label>
											<div class="col-lg-8">
                                            <input class="form-control" placeholder="Ex: 1337183618">
                                            <p class="help-block">Example block-level help text here.</p>
                                        </div>
										</div>
										<div class="form-group">
                                            <label for="inputType" class="col-sm-4 control-label">Country of Origin </label>
											
											<div class="col-lg-8">
                                            <input type="text" class="form-control">
											</div>
											<div class="col-lg-8" id="county_of_origin_1" style="display:none">
                                            <input type="text" class="form-control">
											</div>
											<div class="col-lg-8" id="county_of_origin_2" style="display:none">
                                            <input type="text" class="form-control">
											</div>
											<div class="col-lg-8" id="county_of_origin_3" style="display:none">
                                            <input type="text" class="form-control">
											</div>
											<div class="col-lg-8" id="county_of_origin_4" style="display:none">
                                            <input type="text" class="form-control">
											</div>
											
										<a href="#" id="add_more_county_of_origin"> Add More</a>
										<a href="#" id="remove_last_county_of_origin"> Remove Last</a>
										
										</div>
										<div class="form-group">
                                            <label for="inputType" class="col-sm-4 control-label">Seller Warranty Discription </label>
											<div class="col-lg-8">
                                            <input class="form-control" placeholder="Ex: one year warranty on parts and labour">
                                            <p class="help-block">Example block-level help text here.</p>
                                        </div>
										</div>
										<div class="form-group">
                                            <label for="inputType" class="col-sm-4 control-label">Releasease Date </label>
											<div class="col-lg-8">
                                             <input type="text" id="releasease_date" class="form-control"></input>
                                              
                                        </div>
										</div>
										<div class="form-group">
                                            <label for="inputType" class="col-sm-4 control-label">Restock Date</label>
											<div class="col-lg-8">
                                             <input type="text" id="restock_date" class="form-control"></input>
                                               
                                        </div>
										</div>
									
                                        <div class="form-group">
                                            <label for="inputType" class="col-sm-4 control-label">Fulfillment Channel</label>
											
                                            <div class="radio">
                                                
												<div class="col-lg-8">
												
                                                    <input type="radio" name="optionsRadios" id="optionsRadios1" value="option1" checked>I want to ship this item myself to the customer if it sells.
                                                </div>
												
                                            </div>
											<label for="inputType" class="col-sm-4 control-label"></label>
                                            <div class="radio">
                                                
												<div class="col-lg-8">
                                                    <input type="radio" name="optionsRadios" id="optionsRadios2" value="option2">I want Amazon to ship and provide customer service for my items if they sell. Learn more
                                                </div>
												
                                           </div>
                                           
                                        </div>
                                        
                                        <button type="submit" class="btn btn-default">Submit Button</button>
                                        <button type="reset" class="btn btn-default">Reset Button</button>
										</div>
										
										
										
										
										
										
										<div id="more_details" style="display:none;">
										<div class="form-group">
                                            <label for="inputType" class="col-sm-4 control-label">Manufacturer Part Number</label>
											<div class="col-sm-8">
                                            <input type="text" class="form-control" placeholder="Ex: 263172">
                                            <p class="help-block">Example block-level help text here.</p>
                                            </div>
										</div>
										<div class="form-group">
                                            <label for="inputType" class="col-sm-4 control-label">Package Dimensions</label>
											<div class="col-sm-2">
											<span> Length</span>
                                            <input class="form-control">
											</div>
											<div class="col-sm-2">
											</span>Height</span>
											<input class="form-control" >
											</div>
											<div class="col-sm-2">
										</span>Width</</span>
											<input class="form-control">
											</div>
											<div class="col-sm-2">
											
											<select style ="margin-top:20px;">
                                            <option value="Centimeters">Centimeters</option>
                                             <option value="Feets">Feets</option>
                                              <option value="Inches">Inches</option>
											  <option value="Meters">Meters</option>
											  <option value="Milimeters">Milimeters</option>
                                               </select>
                                            
											</div>
                                        </div>
										<div class="form-group">
                                            <label for="inputType" class="col-sm-4 control-label">Weight</label>
											<div class="col-sm-2">
                                            <input class="form-control">
											</div>
											<div class="col-sm-2">
											<select>
                                            <option value="Grams">Grams</option>
                                             <option value="Kilograms">Kilograms</option>
                                              <option value="Pounds">Pounds</option>
											  </select>
											  </div>
											  </div>
											  
										<div class="form-group">
                                            <label for="inputType" class="col-sm-4 control-label">Shiping Weight</label>
											<div class="col-sm-2">
                                            <input class="form-control">
											</div>
											<div class="col-sm-2">
											<select>
                                            <option value="Grams">Grams</option>
                                             <option value="Kilograms">Kilograms</option>
                                              <option value="Pounds">Pounds</option>
											  
											  </select>
											  </div>
                                            
                                        </div>
										
										<div class="form-group">
                                            <label for="inputType" class="col-sm-4 control-label">Product Features</label>
											<div class="col-lg-8">
                                            <input type="text" class="form-control">
											</div>
											<div class="col-lg-8" id="product_features_1" style="display:none">
                                            <input type="text" class="form-control">
											</div>
											<div class="col-lg-8" id="product_features_2" style="display:none">
                                            <input type="text" class="form-control">
											</div>
											<div class="col-lg-8" id="product_features_3" style="display:none">
                                            <input type="text" class="form-control">
											</div>
											<div class="col-lg-8" id="product_features_4" style="display:none">
                                            <input type="text" class="form-control">
											</div>
											<div class="col-lg-8" id="product_features_5" style="display:none">
                                            <input type="text" class="form-control">
											</div>
											<div class="col-lg-8" id="product_features_6" style="display:none">
                                            <input type="text" class="form-control">
											</div>
											<div class="col-lg-8" id="product_features_7" style="display:none">
                                            <input type="text" class="form-control">
											</div>
											<div class="col-lg-8" id="product_features_8" style="display:none">
                                            <input type="text" class="form-control">
											</div>
											<div class="col-lg-8" id="product_features_9" style="display:none">
                                            <input type="text" class="form-control">
											</div>
											<div class="col-lg-8" id="product_features_10" style="display:none">
                                            <input type="text" class="form-control">
											</div>
											<div class="col-lg-8" id="product_features_11" style="display:none">
                                            <input type="text" class="form-control">
											</div>
											<div class="col-lg-8" id="product_features_12" style="display:none">
                                            <input type="text" class="form-control">
											</div>
											<div class="col-lg-8" id="product_features_13" style="display:none">
                                            <input type="text" class="form-control">
											</div>
											<div class="col-lg-8" id="product_features_14" style="display:none">
                                            <input type="text" class="form-control">
											</div>
											<div class="col-lg-8" id="product_features_15" style="display:none">
                                            <input type="text" class="form-control">
											</div>
											<div class="col-lg-8" id="product_features_16" style="display:none">
                                            <input type="text" class="form-control">
											</div>
											<div class="col-lg-8" id="product_features_17" style="display:none">
                                            <input type="text" class="form-control">
											</div>
											<div class="col-lg-8" id="product_features_18" style="display:none">
                                            <input type="text" class="form-control">
											</div>
											<div class="col-lg-8" id="product_features_19" style="display:none">
                                            <input type="text" class="form-control">
											</div>
											<div class="col-lg-8" id="product_features_20" style="display:none">
                                            <input type="text" class="form-control">
											</div>
											<div class="col-lg-8" id="product_features_21" style="display:none">
                                            <input type="text" class="form-control">
											</div>
											<div class="col-lg-8" id="product_features_22" style="display:none">
                                            <input type="text" class="form-control">
											</div>
											<div class="col-lg-8" id="product_features_23" style="display:none">
                                            <input type="text" class="form-control">
											</div>
											<div class="col-lg-8" id="product_features_24" style="display:none">
                                            <input type="text" class="form-control">
											</div>
											<div class="col-lg-8" id="product_features_25" style="display:none">
                                            <input type="text" class="form-control">
											</div>
											<div class="col-lg-8" id="product_features_26" style="display:none">
                                            <input type="text" class="form-control">
											</div>
											<div class="col-lg-8" id="product_features_27" style="display:none">
                                            <input type="text" class="form-control">
											</div>
											<div class="col-lg-8" id="product_features_28" style="display:none">
                                            <input type="text" class="form-control">
											</div>
											<div class="col-lg-8" id="product_features_29" style="display:none">
                                            <input type="text" class="form-control">
											</div>
											
										<a href="#"  class="col-lg-2" id="add_more_product_features"> Add More</a>
										<a href="#"  class="col-lg-2" id="remove_last_product_features"> Remove Last</a>
										</div>
										
										
										<div class="form-group">
                                            <label for="inputType" class="col-sm-4 control-label">Enclosure Material</label>
											<div class="col-lg-8">
                                            <input type="text" class="form-control">
											</div>
											<div class="col-lg-8 col-sm-offset-4" id="enclosure_material_1" style="display:none;margin-top:5px;">
                                            <input type="text" class="form-control">
											</div>
											<div class="col-lg-8 col-sm-offset-4" id="enclosure_material_2" style="display:none;margin-top:5px;">
                                            <input type="text" class="form-control">
											</div>
											<div class="col-lg-8 col-sm-offset-4" id="enclosure_material_3" style="display:none;margin-top:5px;">
                                            <input type="text" class="form-control">
											</div>
											<div class="col-lg-8 col-sm-offset-4" id="enclosure_material_4" style="display:none;margin-top:5px;">
                                            <input type="text" class="form-control">
											</div>
											<div class="col-lg-8 col-sm-offset-4" id="enclosure_material_5" style="display:none;margin-top:5px;">
                                            <input type="text" class="form-control">
											</div>
											<div class="col-lg-8 col-sm-offset-4" id="enclosure_material_6" style="display:none;margin-top:5px;">
                                            <input type="text" class="form-control">
											</div>
											<div class="col-lg-8 col-sm-offset-4" id="enclosure_material_7" style="display:none;margin-top:5px;">
                                            <input type="text" class="form-control">
											</div>
											<div class="col-lg-8 col-sm-offset-4" id="enclosure_material_8" style="display:none;margin-top:5px;">
                                            <input type="text" class="form-control">
											</div>
											<div class="col-lg-8 col-sm-offset-4" id="enclosure_material_9" style="display:none;margin-top:5px;">
                                            <input type="text" class="form-control">
											</div>
											<div class="col-lg-8 col-sm-offset-4" style="margin-top:5px;">
                                             <a href="#" id="add_more_enclosure_material"> Add More</a>
										     <a href="#" id="remove_last_enclosure_material"> Remove Last</a>
											</div>
										
										</div>
                                            <div class="form-group">
                                            <label for="inputType" class="col-sm-4 control-label">Package Dimensions</label>
											<div class="col-sm-2">
											<span> Length</span>
                                            <input class="form-control">
											</div>
											<div class="col-sm-2">
											</span>Height</span>
											<input class="form-control" >
											</div>
											<div class="col-sm-2">
										</span>Width</</span>
											<input class="form-control" >
											</div>
											<div class="col-sm-2">
											<select style ="margin-top:20px">
                                            <option value="Centimeters">Centimeters</option>
                                             <option value="Feets">Feets</option>
                                              <option value="Inches">Inches</option>
											  <option value="Meters">Meters</option>
											  <option value="milimeters">milimeters</option>
                                               </select>
											   </div>
                                         
                                        </div>
										
										<div class="form-group">
                                            <label for="inputType" class="col-sm-4 control-label">Weight</label>
											<div class="col-sm-2">
                                            <input class="form-control">
										</div>
										<div class="col-sm-2">
											<select>
                                            <option value="Grams">Grams</option>
                                             <option value="Kilograms">Kilograms</option>
                                              <option value="Pounds">Pounds</option>
											  </select>
                                            </div>
                                        </div>
										
										<div class="form-group">
                                            <label for="inputType" class="col-sm-4 control-label">Form Factor</label>
											
                                           

                                             <div class="col-lg-8">
                                            <input type="text" class="form-control" id="form_factor">
											</div>
											<div class="col-lg-8" id="form_factor_1" style="display:none">
                                            <input type="text" class="form-control" id="form_factor">
											</div>
											<div class="col-lg-8" id="form_factor_2" style="display:none">
                                            <input type="text" class="form-control" id="form_factor">
											</div>
											<div class="col-lg-8" id="form_factor_3" style="display:none">
                                            <input type="text" class="form-control" id="form_factor">
											</div>
											<div class="col-lg-8" id="form_factor_4" style="display:none">
                                            <input type="text" class="form-control" id="form_factor">
											</div>
											
										<a href="#" id="add_more_form_factor"> Add More</a>
										<a href="#" id="remove_last_form_factor" > Remove Last</a>




										   
                                        
										</div>
										<div class="form-group">
                                            <label for="inputType" class="col-sm-4 control-label">Media Types</label>
											
										
										<div class="col-lg-8">
                                            <input type="text" class="form-control" id="media_type">
											</div>
											<div class="col-lg-8" id="media_types_1" style="display:none">
                                            <input type="text" class="form-control" id="media_type">
											</div>
											<div class="col-lg-8" id="media_types_2" style="display:none">
                                            <input type="text" class="form-control" id="media_type">
											</div>
											<div class="col-lg-8" id="media_types_3" style="display:none">
                                            <input type="text" class="form-control" id="media_type">
											</div>
											<div class="col-lg-8" id="media_types_4" style="display:none">
                                            <input type="text" class="form-control" id="media_type">
											</div>
											<div class="col-lg-8" id="media_types_5" style="display:none">
                                            <input type="text" class="form-control" id="media_type">
											</div>
											<div class="col-lg-8" id="media_types_6" style="display:none">
                                            <input type="text" class="form-control" id="media_type">
											</div>
											<div class="col-lg-8" id="media_types_7" style="display:none">
                                            <input type="text" class="form-control" id="media_type">
											</div>
											<div class="col-lg-8" id="media_types_8" style="display:none">
                                            <input type="text" class="form-control" id="media_type">
											</div>
											<div class="col-lg-8" id="media_types_9" style="display:none">
                                            <input type="text" class="form-control" id="media_type">
											</div>
											
										<a href="#" id="add_more_media_types"> Add More</a>
										<a href="#" id="remove_last_media_types" > Remove Last</a>
										
										
										</div>
										<div class="form-group">
                                            <label for="inputType" class="col-sm-4 control-label">Output Wattage</label>
											<div class="col-sm-2">
                                            <input class="form-control" >
											</div>
											<div class="col-sm-2">
											<select>
                                            <option value="GHz">Watts</option>
                                             
											  </select>
                                            </div>
                                        </div>
										<div class="form-group">
                                            <label for="inputType" class="col-sm-4 control-label">Automatic Backup Software Included</label>
											<div class="col-sm-8">
                                            <input class="form-control" placeholder="Comes with Pocket Quicken and Avantgo">
                                            <p class="help-block">Example block-level help text here.</p>
                                        </div>
										</div>
										<div class="form-group">
                                            <label for="inputType" class="col-sm-4 control-label">Operating Systems</label>
											
										
										<div class="col-lg-8">
                                            <input type="text" class="form-control" id="operating_systems">
											</div>
											<div class="col-lg-8" id="operating_systems_1" style="display:none">
                                            <input type="text" class="form-control" id="operating_systems">
											</div>
											
											
										<a href="#" id="add_more_operating_systems"> Add More</a>
										<a href="#" id="remove_last_operating_systems" > Remove Last</a>
										
										
										
										
										</div>
										<div class="form-group">
										
                                            <label for="inputType" class="col-sm-4 control-label">Compatible Devices</label>
											
										
										<div class="col-lg-8">
                                            <input type="text" class="form-control" >
											</div>
											<div class="col-lg-8" id="compatible_devices_1" style="display:none">
                                            <input type="text" class="form-control" >
											</div>
											<div class="col-lg-8" id="compatible_devices_2" style="display:none">
                                            <input type="text" class="form-control" >
											</div>
											<div class="col-lg-8" id="compatible_devices_3" style="display:none">
                                            <input type="text" class="form-control" >
											</div>
											<div class="col-lg-8" id="compatible_devices_4" style="display:none">
                                            <input type="text" class="form-control">
											</div>
											<div class="col-lg-8" id="compatible_devices_5" style="display:none">
                                            <input type="text" class="form-control">
											</div>
											<div class="col-lg-8" id="compatible_devices_6" style="display:none">
                                            <input type="text" class="form-control">
											</div>
											<div class="col-lg-8" id="compatible_devices_7" style="display:none">
                                            <input type="text" class="form-control">
											</div>
											<div class="col-lg-8" id="compatible_devices_8" style="display:none">
                                            <input type="text" class="form-control">
											</div>
											<div class="col-lg-8" id="compatible_devices_9" style="display:none">
                                            <input type="text" class="form-control">
											</div>
											<div class="col-lg-8" id="compatible_devices_10" style="display:none">
                                            <input type="text" class="form-control">
											</div>
											<div class="col-lg-8" id="compatible_devices_11" style="display:none">
                                            <input type="text" class="form-control">
											</div>
											<div class="col-lg-8" id="compatible_devices_12" style="display:none">
                                            <input type="text" class="form-control">
											</div>
											<div class="col-lg-8" id="compatible_devices_13" style="display:none">
                                            <input type="text" class="form-control">
											</div>
											<div class="col-lg-8" id="compatible_devices_14" style="display:none">
                                            <input type="text" class="form-control">
											</div>
											<div class="col-lg-8" id="compatible_devices_15" style="display:none">
                                            <input type="text" class="form-control">
											</div>
											<div class="col-lg-8" id="compatible_devices_16" style="display:none">
                                            <input type="text" class="form-control">
											</div>
											<div class="col-lg-8" id="compatible_devices_17" style="display:none">
                                            <input type="text" class="form-control">
											</div>
											<div class="col-lg-8" id="compatible_devices_18" style="display:none">
                                            <input type="text" class="form-control">
											</div>
											<div class="col-lg-8" id="compatible_devices_19" style="display:none">
                                            <input type="text" class="form-control">
											</div>
											<div class="col-lg-8" id="compatible_devices_20" style="display:none">
                                            <input type="text" class="form-control">
											</div>
											<div class="col-lg-8" id="compatible_devices_21" style="display:none">
                                            <input type="text" class="form-control">
											</div>
											<div class="col-lg-8" id="compatible_devices_22" style="display:none">
                                            <input type="text" class="form-control">
											</div>
											<div class="col-lg-8" id="compatible_devices_23" style="display:none">
                                            <input type="text" class="form-control">
											</div>
											<div class="col-lg-8" id="compatible_devices_24" style="display:none">
                                            <input type="text" class="form-control">
											</div>
											<div class="col-lg-8" id="compatible_devices_25" style="display:none">
                                            <input type="text" class="form-control">
											</div>
											<div class="col-lg-8" id="compatible_devices_26" style="display:none">
                                            <input type="text" class="form-control">
											</div>
											<div class="col-lg-8" id="compatible_devices_27" style="display:none">
                                            <input type="text" class="form-control">
											</div>
											<div class="col-lg-8" id="compatible_devices_28" style="display:none">
                                            <input type="text" class="form-control">
											</div>
											<div class="col-lg-8" id="compatible_devices_29" style="display:none">
                                            <input type="text" class="form-control">
											</div>

											
										<a href="#" id="add_more_compatible_devices"> Add More</a>
										<a href="#" id="remove_last_compatible_devices"> Remove Last</a>
										
										
										
										</div>
										<div class="form-group">
                                            <label for="inputType" class="col-sm-4 control-label">Remote Control Type</label>
											<div class="col-sm-8">
                                            <input class="form-control" placeholder="Ex: Universal">
                                            <p class="help-block">Example block-level help text here.</p>
                                        </div>
										</div>
										<div class="form-group">
                                            <label for="inputType" class="col-sm-4 control-label">Box Contents</label>
											
										
										<div class="col-lg-8">
                                            <input class="form-control">
											</div>
											<div class="col-lg-8" id="box_contents_1" style="display:none">
                                            <input class="form-control" >
											</div>
											<div class="col-lg-8" id="box_contents_2" style="display:none">
                                            <input type="text" class="form-control" id="operating_systems">
											</div>
											
											
										<a href="#" id="add_more_box_contents"> Add More</a>
										<a href="#" id="remove_last_box_contents"> Remove Last</a>
										
										
										
										
										</div>
										<div class="form-group">
                                            <label for="inputType" class="col-sm-4 control-label">Number of Items</label>
											<div class="col-sm-8">
                                            <input class="form-control" style ="width:20%">
                                            <p class="help-block">Example block-level help text here.</p>
                                        </div>
										</div>
										
										<div class="form-group">
                                            <label for="inputType" class="col-sm-4 control-label">Audio Output Mode</label>
											
										
										<div class="col-lg-8">
                                            <input type="text" class="form-control" >
											</div>
											<div class="col-lg-8" id="audio_output_modes_1" style="display:none">
                                            <input type="text" class="form-control" id="audio_output_mode" >
											</div>
											
											
										<a href="#" id="add_more_audio_output_mode"> Add More</a>
										<a href="#" id="remove_last_audio_output_mode" > Remove Last</a>
										
										
										
										</div>
										<div class="form-group">
                                            <label for="inputType" class="col-sm-4 control-label">Tuner Type</label>
											<div class="col-sm-8">
                                            <input class="form-control" id="tuner_type">
                                          
                                        </div>
										</div>
										<div class="form-group">
                                            <label for="inputType" class="col-sm-4 control-label"> Hard Drive Interface</label>
											
											<div class="col-sm-4">
                                            <input type="text" class="form-control">
											</div>
											<div class="col-sm-4">
                                            <input class="form-control" id="hard_drive_interface">
                                        
										
										</div>
										<div class="col-sm-8" id="hard_drive_interface_1" style="display:none">
											<div class="col-sm-4" >
                                            <input type="text" class="form-control">
											</div>
											<div class="col-sm-4">
                                            <input class="form-control" id="hard_drive_interface">
                                        </div>
										
										</div>
										<div class="col-sm-8" id="hard_drive_interface_2" style="display:none">
											<div class="col-sm-4">
                                            <input type="text" class="form-control">
											</div>
											<div class="col-sm-4">
                                            <input class="form-control" id="hard_drive_interface">
                                        </div>
										</div>
										
										<div class="col-sm-8" id="hard_drive_interface_1" style="display:none">
											<div class="col-sm-4">
                                            <input type="text" class="form-control">
											</div>
											<div class="col-sm-4">
                                            <input class="form-control" id="hard_drive_interface">
                                        </div>
										</div>
										<a href="#" id="add_more_hard_drive_interface"> Add More</a>
										<a href="#" id="remove_last_hard_drive_interface" > Remove Last</a>
										</div>
										
										
										
										<div class="form-group">
                                            <label for="inputType" class="col-sm-4 control-label">Amplifier Type</label>
											<div class="col-sm-8">
                                            <input class="form-control" id="amplifier_type">
                                            
                                        </div>
										</div>
										<div class="form-group">
                                            <label for="inputType" class="col-sm-4 control-label">Has Color Screen</label>
											<div class="col-sm-8">
                                            <input type="checkbox" value="" style="width:20%">
                                            <p class="help-block">Example block-level help text here.</p>
                                        </div>
										</div>
										<div class="form-group">
                                            <label for="inputType" class="col-sm-4 control-label">Number of Audio Channels </label>
											<div class="col-sm-8">
                                            <input class="form-control" id="number_of_audio_channels">
                                            
                                        </div>
										</div>
										<div class="form-group">
                                               <label for="inputType" class="col-sm-4 control-label">core_material_type</label>
											<div class="col-sm-8">
                                            <input class="form-control" placeholder="">
                                            <p class="help-block">Example block-level help text here.</p>
                                        </div>
										</div>
										<div class="form-group">
                                            <label for="inputType" class="col-sm-4 control-label">System Ram type</label>
											<div class="col-sm-8">
											
											
											<select>
	                                             <option value="">
			                                  - Select -</option>
	                                         <option value="72_pin_edo_simm">
			                                         72_pin_edo_simm</option>
	                                       <option value="ddr2_sdram">
			                                ddr2_sdram</option>
	                                <option value="ddr3_sdram">
			                           ddr3_sdram</option>
	                                  <option value="ddr_dram">
			                              ddr_dram</option>
	                                        <option value="ddr_sdram">
			                                     ddr_sdram</option>
	                                        <option value="dimm">
			                                      DIMM</option>
	                                                    <option value="dram">
			                                       dram</option>
	                                             <option value="edo_dram">
			                                          edo_dram</option>
	                                              <option value="eeprom">
			                                           eeprom</option>
	                                                    <option value="eprom">
			                                                  eprom</option>
	                                                     <option value="fpm_dram">
			                                                       fpm_dram</option>
	                                                      <option value="fpm_ram">
			                                               fpm_ram</option>
	                                                     <option value="l2_cache">
			                                                 l2_cache</option>
	                                                <option value="micro_dimm">
			                                                     micro_dimm</option>
	                                                        <option value="pc2_4200">
			                                                      pc2_4200</option>
	                                                        <option value="pc2_4300">
			                                               pc2_4300</option>
	                                                    <option value="pc2_5300">
			                                                      pc2_5300</option>
	                                                     <option value="pc2_5400">
			                                                     pc2_5400</option>
	                                                       <option value="pc2_6000">
			                                                      pc2_6000</option>
	                                                      <option value="pc_100_sdram">
			                                                pc_100_sdram</option>
	                                                           <option value="pc_1066">
			                                                   pc_1066</option>
	                                                  <option value="pc_133_sdram">
			                                                  pc_133_sdram</option>
	                                                  <option value="pc_1600">
			                                              pc_1600</option>
	                                            <option value="pc_2100_ddr">
			                                             pc_2100_ddr</option>
	                                               <option value="pc_2700_ddr">
			                                             pc_2700_ddr</option>
	                                                   <option value="pc_3000">
			                                                pc_3000</option>
	                                          <option value="pc_3200_ddr">
			                                        pc_3200_ddr</option>
	                                            <option value="pc_3500_ddr">
			                                       pc_3500_ddr</option>
	                                       <option value="pc_3700">
			                                     pc_3700</option>
	                                          <option value="pc_4000_ddr">
			                               pc_4000_ddr</option>
	                                             <option value="pc_4200">
			                                       pc_4200</option>
	                                                 <option value="pc_4300">
			                                           pc_4300</option>
	                                              <option value="pc_4400">
			                                         pc_4400</option>
	                                          <option value="pc_66_sdram">
			                               pc_66_sdram</option>
	                                      <option value="pc_800">
			                                  pc_800</option>
	                                     <option value="rambus">
			                                   rambus</option>
	                                          <option value="rdram">
			                                  rdram</option>
	                                    <option value="rimm">
			                                  rimm</option>
	                               <option value="sdram">
			                               sdram</option>
	                                <option value="sgram">
			                              sgram</option>
	                                 <option value="simm">
			                                  SIMM</option>
	                                   <option value="sipp">
			                               SIPP</option>
	                                     <option value="sldram">
			                                sldram</option>
	                                    <option value="sodimm">
			                                sodimm</option>
	                                      <option value="sorimm">
			                                      sorimm</option>
	                                       <option value="sram">
			                                 sram</option>
	                                <option value="vram">
			                               vram</option>
	                                  <option value="wram">
			                               wram</option>
	                                        
											  </select>
                                            </div>
											
											
											<div class="col-sm-8" id="system_ram_type_1" style="display:none">
											
											
											<select>
	                                             <option value="">
			                                  - Select -</option>
	                                         <option value="72_pin_edo_simm">
			                                         72_pin_edo_simm</option>
	                                       <option value="ddr2_sdram">
			                                ddr2_sdram</option>
	                                <option value="ddr3_sdram">
			                           ddr3_sdram</option>
	                                  <option value="ddr_dram">
			                              ddr_dram</option>
	                                        <option value="ddr_sdram">
			                                     ddr_sdram</option>
	                                        <option value="dimm">
			                                      DIMM</option>
	                                                    <option value="dram">
			                                       dram</option>
	                                             <option value="edo_dram">
			                                          edo_dram</option>
	                                              <option value="eeprom">
			                                           eeprom</option>
	                                                    <option value="eprom">
			                                                  eprom</option>
	                                                     <option value="fpm_dram">
			                                                       fpm_dram</option>
	                                                      <option value="fpm_ram">
			                                               fpm_ram</option>
	                                                     <option value="l2_cache">
			                                                 l2_cache</option>
	                                                <option value="micro_dimm">
			                                                     micro_dimm</option>
	                                                        <option value="pc2_4200">
			                                                      pc2_4200</option>
	                                                        <option value="pc2_4300">
			                                               pc2_4300</option>
	                                                    <option value="pc2_5300">
			                                                      pc2_5300</option>
	                                                     <option value="pc2_5400">
			                                                     pc2_5400</option>
	                                                       <option value="pc2_6000">
			                                                      pc2_6000</option>
	                                                      <option value="pc_100_sdram">
			                                                pc_100_sdram</option>
	                                                           <option value="pc_1066">
			                                                   pc_1066</option>
	                                                  <option value="pc_133_sdram">
			                                                  pc_133_sdram</option>
	                                                  <option value="pc_1600">
			                                              pc_1600</option>
	                                            <option value="pc_2100_ddr">
			                                             pc_2100_ddr</option>
	                                               <option value="pc_2700_ddr">
			                                             pc_2700_ddr</option>
	                                                   <option value="pc_3000">
			                                                pc_3000</option>
	                                          <option value="pc_3200_ddr">
			                                        pc_3200_ddr</option>
	                                            <option value="pc_3500_ddr">
			                                       pc_3500_ddr</option>
	                                       <option value="pc_3700">
			                                     pc_3700</option>
	                                          <option value="pc_4000_ddr">
			                               pc_4000_ddr</option>
	                                             <option value="pc_4200">
			                                       pc_4200</option>
	                                                 <option value="pc_4300">
			                                           pc_4300</option>
	                                              <option value="pc_4400">
			                                         pc_4400</option>
	                                          <option value="pc_66_sdram">
			                               pc_66_sdram</option>
	                                      <option value="pc_800">
			                                  pc_800</option>
	                                     <option value="rambus">
			                                   rambus</option>
	                                          <option value="rdram">
			                                  rdram</option>
	                                    <option value="rimm">
			                                  rimm</option>
	                               <option value="sdram">
			                               sdram</option>
	                                <option value="sgram">
			                              sgram</option>
	                                 <option value="simm">
			                                  SIMM</option>
	                                   <option value="sipp">
			                               SIPP</option>
	                                     <option value="sldram">
			                                sldram</option>
	                                    <option value="sodimm">
			                                sodimm</option>
	                                      <option value="sorimm">
			                                      sorimm</option>
	                                       <option value="sram">
			                                 sram</option>
	                                <option value="vram">
			                               vram</option>
	                                  <option value="wram">
			                               wram</option>
	                                        
											  </select>
                                            </div>
											<div class="col-sm-8" id="system_ram_type_2" style="display:none">
											
											
											<select>
	                                             <option value="">
			                                  - Select -</option>
	                                         <option value="72_pin_edo_simm">
			                                         72_pin_edo_simm</option>
	                                       <option value="ddr2_sdram">
			                                ddr2_sdram</option>
	                                <option value="ddr3_sdram">
			                           ddr3_sdram</option>
	                                  <option value="ddr_dram">
			                              ddr_dram</option>
	                                        <option value="ddr_sdram">
			                                     ddr_sdram</option>
	                                        <option value="dimm">
			                                      DIMM</option>
	                                                    <option value="dram">
			                                       dram</option>
	                                             <option value="edo_dram">
			                                          edo_dram</option>
	                                              <option value="eeprom">
			                                           eeprom</option>
	                                                    <option value="eprom">
			                                                  eprom</option>
	                                                     <option value="fpm_dram">
			                                                       fpm_dram</option>
	                                                      <option value="fpm_ram">
			                                               fpm_ram</option>
	                                                     <option value="l2_cache">
			                                                 l2_cache</option>
	                                                <option value="micro_dimm">
			                                                     micro_dimm</option>
	                                                        <option value="pc2_4200">
			                                                      pc2_4200</option>
	                                                        <option value="pc2_4300">
			                                               pc2_4300</option>
	                                                    <option value="pc2_5300">
			                                                      pc2_5300</option>
	                                                     <option value="pc2_5400">
			                                                     pc2_5400</option>
	                                                       <option value="pc2_6000">
			                                                      pc2_6000</option>
	                                                      <option value="pc_100_sdram">
			                                                pc_100_sdram</option>
	                                                           <option value="pc_1066">
			                                                   pc_1066</option>
	                                                  <option value="pc_133_sdram">
			                                                  pc_133_sdram</option>
	                                                  <option value="pc_1600">
			                                              pc_1600</option>
	                                            <option value="pc_2100_ddr">
			                                             pc_2100_ddr</option>
	                                               <option value="pc_2700_ddr">
			                                             pc_2700_ddr</option>
	                                                   <option value="pc_3000">
			                                                pc_3000</option>
	                                          <option value="pc_3200_ddr">
			                                        pc_3200_ddr</option>
	                                            <option value="pc_3500_ddr">
			                                       pc_3500_ddr</option>
	                                       <option value="pc_3700">
			                                     pc_3700</option>
	                                          <option value="pc_4000_ddr">
			                               pc_4000_ddr</option>
	                                             <option value="pc_4200">
			                                       pc_4200</option>
	                                                 <option value="pc_4300">
			                                           pc_4300</option>
	                                              <option value="pc_4400">
			                                         pc_4400</option>
	                                          <option value="pc_66_sdram">
			                               pc_66_sdram</option>
	                                      <option value="pc_800">
			                                  pc_800</option>
	                                     <option value="rambus">
			                                   rambus</option>
	                                          <option value="rdram">
			                                  rdram</option>
	                                    <option value="rimm">
			                                  rimm</option>
	                               <option value="sdram">
			                               sdram</option>
	                                <option value="sgram">
			                              sgram</option>
	                                 <option value="simm">
			                                  SIMM</option>
	                                   <option value="sipp">
			                               SIPP</option>
	                                     <option value="sldram">
			                                sldram</option>
	                                    <option value="sodimm">
			                                sodimm</option>
	                                      <option value="sorimm">
			                                      sorimm</option>
	                                       <option value="sram">
			                                 sram</option>
	                                <option value="vram">
			                               vram</option>
	                                  <option value="wram">
			                               wram</option>
	                                        
											  </select>
                                            </div>
											<div class="col-sm-8" id="system_ram_type_3" style="display:none">
											
											
											<select>
	                                             <option value="">
			                                  - Select -</option>
	                                         <option value="72_pin_edo_simm">
			                                         72_pin_edo_simm</option>
	                                       <option value="ddr2_sdram">
			                                ddr2_sdram</option>
	                                <option value="ddr3_sdram">
			                           ddr3_sdram</option>
	                                  <option value="ddr_dram">
			                              ddr_dram</option>
	                                        <option value="ddr_sdram">
			                                     ddr_sdram</option>
	                                        <option value="dimm">
			                                      DIMM</option>
	                                                    <option value="dram">
			                                       dram</option>
	                                             <option value="edo_dram">
			                                          edo_dram</option>
	                                              <option value="eeprom">
			                                           eeprom</option>
	                                                    <option value="eprom">
			                                                  eprom</option>
	                                                     <option value="fpm_dram">
			                                                       fpm_dram</option>
	                                                      <option value="fpm_ram">
			                                               fpm_ram</option>
	                                                     <option value="l2_cache">
			                                                 l2_cache</option>
	                                                <option value="micro_dimm">
			                                                     micro_dimm</option>
	                                                        <option value="pc2_4200">
			                                                      pc2_4200</option>
	                                                        <option value="pc2_4300">
			                                               pc2_4300</option>
	                                                    <option value="pc2_5300">
			                                                      pc2_5300</option>
	                                                     <option value="pc2_5400">
			                                                     pc2_5400</option>
	                                                       <option value="pc2_6000">
			                                                      pc2_6000</option>
	                                                      <option value="pc_100_sdram">
			                                                pc_100_sdram</option>
	                                                           <option value="pc_1066">
			                                                   pc_1066</option>
	                                                  <option value="pc_133_sdram">
			                                                  pc_133_sdram</option>
	                                                  <option value="pc_1600">
			                                              pc_1600</option>
	                                            <option value="pc_2100_ddr">
			                                             pc_2100_ddr</option>
	                                               <option value="pc_2700_ddr">
			                                             pc_2700_ddr</option>
	                                                   <option value="pc_3000">
			                                                pc_3000</option>
	                                          <option value="pc_3200_ddr">
			                                        pc_3200_ddr</option>
	                                            <option value="pc_3500_ddr">
			                                       pc_3500_ddr</option>
	                                       <option value="pc_3700">
			                                     pc_3700</option>
	                                          <option value="pc_4000_ddr">
			                               pc_4000_ddr</option>
	                                             <option value="pc_4200">
			                                       pc_4200</option>
	                                                 <option value="pc_4300">
			                                           pc_4300</option>
	                                              <option value="pc_4400">
			                                         pc_4400</option>
	                                          <option value="pc_66_sdram">
			                               pc_66_sdram</option>
	                                      <option value="pc_800">
			                                  pc_800</option>
	                                     <option value="rambus">
			                                   rambus</option>
	                                          <option value="rdram">
			                                  rdram</option>
	                                    <option value="rimm">
			                                  rimm</option>
	                               <option value="sdram">
			                               sdram</option>
	                                <option value="sgram">
			                              sgram</option>
	                                 <option value="simm">
			                                  SIMM</option>
	                                   <option value="sipp">
			                               SIPP</option>
	                                     <option value="sldram">
			                                sldram</option>
	                                    <option value="sodimm">
			                                sodimm</option>
	                                      <option value="sorimm">
			                                      sorimm</option>
	                                       <option value="sram">
			                                 sram</option>
	                                <option value="vram">
			                               vram</option>
	                                  <option value="wram">
			                               wram</option>
	                                        
											  </select>
                                            </div>
											<div class="col-sm-8" id="system_ram_type_4" style="display:none">
											
											
											<select>
	                                             <option value="">
			                                  - Select -</option>
	                                         <option value="72_pin_edo_simm">
			                                         72_pin_edo_simm</option>
	                                       <option value="ddr2_sdram">
			                                ddr2_sdram</option>
	                                <option value="ddr3_sdram">
			                           ddr3_sdram</option>
	                                  <option value="ddr_dram">
			                              ddr_dram</option>
	                                        <option value="ddr_sdram">
			                                     ddr_sdram</option>
	                                        <option value="dimm">
			                                      DIMM</option>
	                                                    <option value="dram">
			                                       dram</option>
	                                             <option value="edo_dram">
			                                          edo_dram</option>
	                                              <option value="eeprom">
			                                           eeprom</option>
	                                                    <option value="eprom">
			                                                  eprom</option>
	                                                     <option value="fpm_dram">
			                                                       fpm_dram</option>
	                                                      <option value="fpm_ram">
			                                               fpm_ram</option>
	                                                     <option value="l2_cache">
			                                                 l2_cache</option>
	                                                <option value="micro_dimm">
			                                                     micro_dimm</option>
	                                                        <option value="pc2_4200">
			                                                      pc2_4200</option>
	                                                        <option value="pc2_4300">
			                                               pc2_4300</option>
	                                                    <option value="pc2_5300">
			                                                      pc2_5300</option>
	                                                     <option value="pc2_5400">
			                                                     pc2_5400</option>
	                                                       <option value="pc2_6000">
			                                                      pc2_6000</option>
	                                                      <option value="pc_100_sdram">
			                                                pc_100_sdram</option>
	                                                           <option value="pc_1066">
			                                                   pc_1066</option>
	                                                  <option value="pc_133_sdram">
			                                                  pc_133_sdram</option>
	                                                  <option value="pc_1600">
			                                              pc_1600</option>
	                                            <option value="pc_2100_ddr">
			                                             pc_2100_ddr</option>
	                                               <option value="pc_2700_ddr">
			                                             pc_2700_ddr</option>
	                                                   <option value="pc_3000">
			                                                pc_3000</option>
	                                          <option value="pc_3200_ddr">
			                                        pc_3200_ddr</option>
	                                            <option value="pc_3500_ddr">
			                                       pc_3500_ddr</option>
	                                       <option value="pc_3700">
			                                     pc_3700</option>
	                                          <option value="pc_4000_ddr">
			                               pc_4000_ddr</option>
	                                             <option value="pc_4200">
			                                       pc_4200</option>
	                                                 <option value="pc_4300">
			                                           pc_4300</option>
	                                              <option value="pc_4400">
			                                         pc_4400</option>
	                                          <option value="pc_66_sdram">
			                               pc_66_sdram</option>
	                                      <option value="pc_800">
			                                  pc_800</option>
	                                     <option value="rambus">
			                                   rambus</option>
	                                          <option value="rdram">
			                                  rdram</option>
	                                    <option value="rimm">
			                                  rimm</option>
	                               <option value="sdram">
			                               sdram</option>
	                                <option value="sgram">
			                              sgram</option>
	                                 <option value="simm">
			                                  SIMM</option>
	                                   <option value="sipp">
			                               SIPP</option>
	                                     <option value="sldram">
			                                sldram</option>
	                                    <option value="sodimm">
			                                sodimm</option>
	                                      <option value="sorimm">
			                                      sorimm</option>
	                                       <option value="sram">
			                                 sram</option>
	                                <option value="vram">
			                               vram</option>
	                                  <option value="wram">
			                               wram</option>
	                                        
											  </select>
                                            </div>
											<div class="col-sm-8"  id="system_ram_type_5" style="display:none">
											
											
											<select>
	                                             <option value="">
			                                  - Select -</option>
	                                         <option value="72_pin_edo_simm">
			                                         72_pin_edo_simm</option>
	                                       <option value="ddr2_sdram">
			                                ddr2_sdram</option>
	                                <option value="ddr3_sdram">
			                           ddr3_sdram</option>
	                                  <option value="ddr_dram">
			                              ddr_dram</option>
	                                        <option value="ddr_sdram">
			                                     ddr_sdram</option>
	                                        <option value="dimm">
			                                      DIMM</option>
	                                                    <option value="dram">
			                                       dram</option>
	                                             <option value="edo_dram">
			                                          edo_dram</option>
	                                              <option value="eeprom">
			                                           eeprom</option>
	                                                    <option value="eprom">
			                                                  eprom</option>
	                                                     <option value="fpm_dram">
			                                                       fpm_dram</option>
	                                                      <option value="fpm_ram">
			                                               fpm_ram</option>
	                                                     <option value="l2_cache">
			                                                 l2_cache</option>
	                                                <option value="micro_dimm">
			                                                     micro_dimm</option>
	                                                        <option value="pc2_4200">
			                                                      pc2_4200</option>
	                                                        <option value="pc2_4300">
			                                               pc2_4300</option>
	                                                    <option value="pc2_5300">
			                                                      pc2_5300</option>
	                                                     <option value="pc2_5400">
			                                                     pc2_5400</option>
	                                                       <option value="pc2_6000">
			                                                      pc2_6000</option>
	                                                      <option value="pc_100_sdram">
			                                                pc_100_sdram</option>
	                                                           <option value="pc_1066">
			                                                   pc_1066</option>
	                                                  <option value="pc_133_sdram">
			                                                  pc_133_sdram</option>
	                                                  <option value="pc_1600">
			                                              pc_1600</option>
	                                            <option value="pc_2100_ddr">
			                                             pc_2100_ddr</option>
	                                               <option value="pc_2700_ddr">
			                                             pc_2700_ddr</option>
	                                                   <option value="pc_3000">
			                                                pc_3000</option>
	                                          <option value="pc_3200_ddr">
			                                        pc_3200_ddr</option>
	                                            <option value="pc_3500_ddr">
			                                       pc_3500_ddr</option>
	                                       <option value="pc_3700">
			                                     pc_3700</option>
	                                          <option value="pc_4000_ddr">
			                               pc_4000_ddr</option>
	                                             <option value="pc_4200">
			                                       pc_4200</option>
	                                                 <option value="pc_4300">
			                                           pc_4300</option>
	                                              <option value="pc_4400">
			                                         pc_4400</option>
	                                          <option value="pc_66_sdram">
			                               pc_66_sdram</option>
	                                      <option value="pc_800">
			                                  pc_800</option>
	                                     <option value="rambus">
			                                   rambus</option>
	                                          <option value="rdram">
			                                  rdram</option>
	                                    <option value="rimm">
			                                  rimm</option>
	                               <option value="sdram">
			                               sdram</option>
	                                <option value="sgram">
			                              sgram</option>
	                                 <option value="simm">
			                                  SIMM</option>
	                                   <option value="sipp">
			                               SIPP</option>
	                                     <option value="sldram">
			                                sldram</option>
	                                    <option value="sodimm">
			                                sodimm</option>
	                                      <option value="sorimm">
			                                      sorimm</option>
	                                       <option value="sram">
			                                 sram</option>
	                                <option value="vram">
			                               vram</option>
	                                  <option value="wram">
			                               wram</option>
	                                        
											  </select>
                                            </div>
											<div class="col-sm-8"  id="system_ram_type_6" style="display:none">
											
											
											<select>
	                                             <option value="">
			                                  - Select -</option>
	                                         <option value="72_pin_edo_simm">
			                                         72_pin_edo_simm</option>
	                                       <option value="ddr2_sdram">
			                                ddr2_sdram</option>
	                                <option value="ddr3_sdram">
			                           ddr3_sdram</option>
	                                  <option value="ddr_dram">
			                              ddr_dram</option>
	                                        <option value="ddr_sdram">
			                                     ddr_sdram</option>
	                                        <option value="dimm">
			                                      DIMM</option>
	                                                    <option value="dram">
			                                       dram</option>
	                                             <option value="edo_dram">
			                                          edo_dram</option>
	                                              <option value="eeprom">
			                                           eeprom</option>
	                                                    <option value="eprom">
			                                                  eprom</option>
	                                                     <option value="fpm_dram">
			                                                       fpm_dram</option>
	                                                      <option value="fpm_ram">
			                                               fpm_ram</option>
	                                                     <option value="l2_cache">
			                                                 l2_cache</option>
	                                                <option value="micro_dimm">
			                                                     micro_dimm</option>
	                                                        <option value="pc2_4200">
			                                                      pc2_4200</option>
	                                                        <option value="pc2_4300">
			                                               pc2_4300</option>
	                                                    <option value="pc2_5300">
			                                                      pc2_5300</option>
	                                                     <option value="pc2_5400">
			                                                     pc2_5400</option>
	                                                       <option value="pc2_6000">
			                                                      pc2_6000</option>
	                                                      <option value="pc_100_sdram">
			                                                pc_100_sdram</option>
	                                                           <option value="pc_1066">
			                                                   pc_1066</option>
	                                                  <option value="pc_133_sdram">
			                                                  pc_133_sdram</option>
	                                                  <option value="pc_1600">
			                                              pc_1600</option>
	                                            <option value="pc_2100_ddr">
			                                             pc_2100_ddr</option>
	                                               <option value="pc_2700_ddr">
			                                             pc_2700_ddr</option>
	                                                   <option value="pc_3000">
			                                                pc_3000</option>
	                                          <option value="pc_3200_ddr">
			                                        pc_3200_ddr</option>
	                                            <option value="pc_3500_ddr">
			                                       pc_3500_ddr</option>
	                                       <option value="pc_3700">
			                                     pc_3700</option>
	                                          <option value="pc_4000_ddr">
			                               pc_4000_ddr</option>
	                                             <option value="pc_4200">
			                                       pc_4200</option>
	                                                 <option value="pc_4300">
			                                           pc_4300</option>
	                                              <option value="pc_4400">
			                                         pc_4400</option>
	                                          <option value="pc_66_sdram">
			                               pc_66_sdram</option>
	                                      <option value="pc_800">
			                                  pc_800</option>
	                                     <option value="rambus">
			                                   rambus</option>
	                                          <option value="rdram">
			                                  rdram</option>
	                                    <option value="rimm">
			                                  rimm</option>
	                               <option value="sdram">
			                               sdram</option>
	                                <option value="sgram">
			                              sgram</option>
	                                 <option value="simm">
			                                  SIMM</option>
	                                   <option value="sipp">
			                               SIPP</option>
	                                     <option value="sldram">
			                                sldram</option>
	                                    <option value="sodimm">
			                                sodimm</option>
	                                      <option value="sorimm">
			                                      sorimm</option>
	                                       <option value="sram">
			                                 sram</option>
	                                <option value="vram">
			                               vram</option>
	                                  <option value="wram">
			                               wram</option>
	                                        
											  </select>
                                            </div>
											<a href="#" id="add_more_system_ram_type"> Add More</a>
										<a href="#" id="remove_last_system_ram_type"> Remove Last</a>
                                        </div>
										
										<div class="form-group">
                                            <label for="inputType" class="col-sm-4 control-label">Computer Wireless Type</label>
											<div class="col-sm-8">
                                             
											 
											 <select>
	<option value="">
			- Select -</option>
	<option value="2.4_ghz_radio_frequency">
			2.4_ghz_radio_frequency</option>
	<option value="5.8_ghz_radio_frequency">
			5.8_ghz_radio_frequency</option>
	<option value="802_11_A">
			802_11_A</option>
	<option value="802_11_B">
			802_11_B</option>
	<option value="802_11_G">
			802_11_G</option>
	<option value="802_11_N">
			802_11_N</option>
	<option value="802_11_AB">
			802_11_AB</option>
	<option value="802_11_ABG">
			802_11_ABG</option>
	<option value="802_11_AG">
			802_11_AG</option>
	<option value="802_11_BGN">
			802_11_BGN</option>
	<option value="802_11_G_108Mbps">
			802_11_G_108Mbps</option>
	<option value="900_mhz_radio_frequency">
			900_mhz_radio_frequency</option>
	<option value="bluetooth">
			bluetooth</option>
	<option value="dect">
			dect</option>
	<option value="dect_6.0">
			dect_6.0</option>
	<option value="infrared">
			infrared</option>
	<option value="irda">
			irda</option>
	<option value="radio_frequency">
			radio_frequency</option>
	</select>
											 
                                            </div>
											
											<div class="col-sm-8" id="computer_wireless_type_1" style="display:none">
                                             
											 
											 <select>
	<option value="">
			- Select -</option>
	<option value="2.4_ghz_radio_frequency">
			2.4_ghz_radio_frequency</option>
	<option value="5.8_ghz_radio_frequency">
			5.8_ghz_radio_frequency</option>
	<option value="802_11_A">
			802_11_A</option>
	<option value="802_11_B">
			802_11_B</option>
	<option value="802_11_G">
			802_11_G</option>
	<option value="802_11_N">
			802_11_N</option>
	<option value="802_11_AB">
			802_11_AB</option>
	<option value="802_11_ABG">
			802_11_ABG</option>
	<option value="802_11_AG">
			802_11_AG</option>
	<option value="802_11_BGN">
			802_11_BGN</option>
	<option value="802_11_G_108Mbps">
			802_11_G_108Mbps</option>
	<option value="900_mhz_radio_frequency">
			900_mhz_radio_frequency</option>
	<option value="bluetooth">
			bluetooth</option>
	<option value="dect">
			dect</option>
	<option value="dect_6.0">
			dect_6.0</option>
	<option value="infrared">
			infrared</option>
	<option value="irda">
			irda</option>
	<option value="radio_frequency">
			radio_frequency</option>
	</select>
											 
                                            </div>
											
											<div class="col-sm-8" id="computer_wireless_type_2" style="display:none">
                                             
											 
											 <select>
	<option value="">
			- Select -</option>
	<option value="2.4_ghz_radio_frequency">
			2.4_ghz_radio_frequency</option>
	<option value="5.8_ghz_radio_frequency">
			5.8_ghz_radio_frequency</option>
	<option value="802_11_A">
			802_11_A</option>
	<option value="802_11_B">
			802_11_B</option>
	<option value="802_11_G">
			802_11_G</option>
	<option value="802_11_N">
			802_11_N</option>
	<option value="802_11_AB">
			802_11_AB</option>
	<option value="802_11_ABG">
			802_11_ABG</option>
	<option value="802_11_AG">
			802_11_AG</option>
	<option value="802_11_BGN">
			802_11_BGN</option>
	<option value="802_11_G_108Mbps">
			802_11_G_108Mbps</option>
	<option value="900_mhz_radio_frequency">
			900_mhz_radio_frequency</option>
	<option value="bluetooth">
			bluetooth</option>
	<option value="dect">
			dect</option>
	<option value="dect_6.0">
			dect_6.0</option>
	<option value="infrared">
			infrared</option>
	<option value="irda">
			irda</option>
	<option value="radio_frequency">
			radio_frequency</option>
	</select>
											 
                                            </div>
											<a href="#" id="add_more_computer_wireless_type"> Add More</a>
										<a href="#" id="remove_last_computer_wireless_type"> Remove Last</a>
											
                                        </div>
										<div class="form-group">
                                            <label for="inputType" class="col-sm-4 control-label">RAM Size</label>
											<div class="col-sm-2">
                                            <input class="form-control">
											</div>
											<div class="col-sm-2">
											
											<select>
	<option value="">
			- Select -</option>
	<option value="GB">
			GB</option>
	<option value="KB">
			KB</option>
	<option value="MB">
			MB</option>
	<option value="TB">
			TB</option>
	
											  </select>
                                            </div>
                                        </div>
										<div class="form-group">
                                            <label for="inputType" class="col-sm-4 control-label"> Hard Drive Size</label>
											<div class="col-sm-8">
											<div class="col-sm-2">
                                            <input class="form-control">
											</div>
											<div class="col-sm-2">
											
											<select>
	                               <option value="">
			                - Select -</option>
	                       <option value="GB">
			                      GB</option>
	                              <option value="KB">
			                        KB</option>
	                            <option value="MB">
			                     MB</option>
	                               <option value="TB">
			                    TB</option>
	                                    </select>
											
                                           </div>
										   </div>
										   
										   <div class="col-sm-8" id="hard_Drive_size_1" style="display:none">
											<div class="col-sm-2">
                                            <input class="form-control">
											</div>
											<div class="col-sm-2">
											
											<select>
	                               <option value="">
			                - Select -</option>
	                       <option value="GB">
			                      GB</option>
	                              <option value="KB">
			                        KB</option>
	                            <option value="MB">
			                     MB</option>
	                               <option value="TB">
			                    TB</option>
	                                    </select>
											
                                           </div>
										   </div>
										   
										   <div class="col-sm-8" id="hard_Drive_size_2" style="display:none">
											<div class="col-sm-2">
                                            <input class="form-control">
											</div>
											<div class="col-sm-2">
											
											<select>
	                               <option value="">
			                - Select -</option>
	                       <option value="GB">
			                      GB</option>
	                              <option value="KB">
			                        KB</option>
	                            <option value="MB">
			                     MB</option>
	                               <option value="TB">
			                    TB</option>
	                                    </select>
											
                                           </div>
										   </div>
										   
										   <div class="col-sm-8" id="hard_Drive_size_3" style="display:none">
											<div class="col-sm-2">
                                            <input class="form-control">
											</div>
											<div class="col-sm-2">
											
											<select>
	                               <option value="">
			                - Select -</option>
	                       <option value="GB">
			                      GB</option>
	                              <option value="KB">
			                        KB</option>
	                            <option value="MB">
			                     MB</option>
	                               <option value="TB">
			                    TB</option>
	                                    </select>
											
                                           </div>
										   </div>
										   
										   <div class="col-sm-8" id="hard_Drive_size_4" style="display:none">
											<div class="col-sm-2">
                                            <input class="form-control">
											</div>
											<div class="col-sm-2">
											
											<select>
	                               <option value="">
			                - Select -</option>
	                       <option value="GB">
			                      GB</option>
	                              <option value="KB">
			                        KB</option>
	                            <option value="MB">
			                     MB</option>
	                               <option value="TB">
			                    TB</option>
	                                    </select>
											
                                           </div>
										   </div>
										   
										   <div class="col-sm-8" id="hard_Drive_size_5" style="display:none">
											<div class="col-sm-2">
                                            <input class="form-control">
											</div>
											<div class="col-sm-2">
											
											<select>
	                               <option value="">
			                - Select -</option>
	                       <option value="GB">
			                      GB</option>
	                              <option value="KB">
			                        KB</option>
	                            <option value="MB">
			                     MB</option>
	                               <option value="TB">
			                    TB</option>
	                                    </select>
											
                                           </div>
										   </div>
										   
										   <div class="col-sm-8" id="hard_Drive_size_6" style="display:none">
											<div class="col-sm-2">
                                            <input class="form-control">
											</div>
											<div class="col-sm-2">
											
											<select>
	                               <option value="">
			                - Select -</option>
	                       <option value="GB">
			                      GB</option>
	                              <option value="KB">
			                        KB</option>
	                            <option value="MB">
			                     MB</option>
	                               <option value="TB">
			                    TB</option>
	                                    </select>
											
                                           </div>
										   </div>
										   
										   <div class="col-sm-8" id="hard_Drive_size_7" style="display:none">
											<div class="col-sm-2">
                                            <input class="form-control">
											</div>
											<div class="col-sm-2">
											
											<select>
	                               <option value="">
			                - Select -</option>
	                       <option value="GB">
			                      GB</option>
	                              <option value="KB">
			                        KB</option>
	                            <option value="MB">
			                     MB</option>
	                               <option value="TB">
			                    TB</option>
	                                    </select>
											
                                           </div>
										   </div>
										   <a href="#" id="add_more_hard_Drive_size"> Add More</a>
										<a href="#" id="remove_last_hard_Drive_size"> Remove Last</a>
                                        </div>
										<div class="form-group">
                                            <label for="inputType" class="col-sm-4 control-label">Native Resolution</label>
											<div class="col-sm-8">
                                            <input class="form-control" placeholder="Ex: 640*480">
                                            <p class="help-block">Example block-level help text here.</p>
                                        </div></div>
										<div class="form-group">
                                            <label for="inputType" class="col-sm-4 control-label">Dvd or Blu-ray Type</label>
											<div class="col-sm-8">
                                            <input class="form-control" id="dvd_or_blu-ray_type">
                                            
                                        </div>
										</div>
										<div class="form-group">
                                            <label for="inputType" class="col-sm-4 control-label">Energy Efficiency Features</label>
										<div class="col-sm-8">
                                            <input class="form-control" placeholder="Ex: Standly Power Shutoff">
                                            <p class="help-block">Example block-level help text here.</p>
                                        </div>
										</div>
										<div class="form-group">
                                            <label for="inputType" class="col-sm-4 control-label">eu_energy_label_efficiency_class</label>
											<div class="col-sm-2">
                                            <input class="form-control">
											</div>
											<div class="col-sm-2">
											
											  <select>
	<option value="">
			- Select -</option>
	<option value="a_plus_plus_plus">
			A+++</option>
	<option value="a_plus_plus">
			A++</option>
	<option value="a_plus">
			A+</option>
	<option value="a">
			A</option>
	<option value="b">
			B</option>
	<option value="c">
			C</option>
	<option value="d">
			D</option>
	<option value="e">
			E</option>
	<option value="f">
			F</option>
	<option value="g">
			G</option>
	<option value="c_to_d">
			C to D</option>
	<option value="a_plus_plus_to_d">
			A++ to D</option>
	<option value="a_to_c">
			A to C</option>
	<option value="a_plus_plus_to_a_plus">
			A++ to A+</option>
	<option value="b_to_d">
			B to D</option>
	<option value="a_plus_plus_to_e">
			A++ to E</option>
	<option value="a_plus_plus_to_b">
			A++ to B</option>
	<option value="b_to_c">
			B to C</option>
	<option value="a_plus_to_d">
			A+ to D</option>
	<option value="a_plus_plus_to_c">
			A++ to C</option>
	<option value="c_to_e">
			C to E</option>
	<option value="a_plus_to_c">
			A+ to C</option>
	<option value="a_to_b">
			A to B</option>
	<option value="a_plus_to_e">
			A+ to E</option>
	<option value="a_to_e">
			A to E</option>
	<option value="a_plus_plus_to_a">
			A++ to A</option>
	<option value="a_plus_to_b">
			A+ to B</option>
	<option value="a_plus_to_a">
			A+ to A</option>
	<option value="d_to_e">
			D to E</option>
	<option value="b_to_e">
			B to E</option>
	<option value="a_to_d">
			A to D</option>
	</select>
											 
											
											  </select>
                                            </div>
                                        </div>
										<div class="form-group">
                                            <label for="inputType" class="col-sm-4 control-label">Energy Specifications Standard</label>
											<div class="col-sm-8">
                                            <input class="form-control" placeholder="Ex: Energy Star Complaint">
                                            <p class="help-block">Example block-level help text here.</p>
                                        </div>
										</div>
										<div class="form-group">
                                            <label for="inputType" class="col-sm-4 control-label">Surge Protection Rating</label>
											<div class="col-sm-2">
                                            <input class="form-control">
		                                      </div>
		                                  <div class="col-sm-2">
										  
										  <select>
	<option value="">
			- Select -</option>
	<option value="joules">
			Joules</option>
	<option value="kilojoules">
			Kilojoules</option>
	<option value="watts">
			Watts</option>
	</select>
									
											
                                            </div>
                                        </div>
										<div class="form-group">
                                            <label for="inputType" class="col-sm-4 control-label">Power Source</label>
											<div class="col-sm-8">
                                     <input class="form-control" id="power_source">
                                            <p class="help-block">Example block-level help text here.</p>
                                        </div>
										</div>
										<div class="form-group">
                                            <label for="inputType" class="col-sm-4 control-label">Voltage</label>
											<div class="col-sm-2">
                                            <input class="form-control">
											</div>
											<div class="col-sm-2">
											
											<select>
	<option value="">
			- Select -</option>
	<option value="nanovolts">
			nanovolts</option>
	<option value="kilovolts">
			kilovolts</option>
	<option value="microvolts">
			microvolts</option>
	<option value="millivolts">
			millivolts</option>
	<option value="volts">
			Volts</option>
	</select>
											
											
                                            </div>
                                        </div>
										<div class="form-group">
                                            <label for="inputType" class="col-sm-4 control-label">Wattage</label>
											<div class="col-sm-2">
                                            <input class="form-control">
											</div>
											<div class="col-sm-2">
											
											<select id="wattage_unit_of_measure" name="wattage_unit_of_measure" class="">
	<option value="">
			- Select -</option>
	<option value="watts">
			Watts</option>
	</select>
											
											
                                            </div>
                                        </div>
										<div class="form-group">
                                            <label for="inputType" class="col-sm-4 control-label">Battery Average Life</label>
											<div class="col-sm-2">
                                            <input class="form-control">
											</div>
											<div class="col-sm-2">
							
							<select>
	<option value="">
			- Select -</option>
	<option value="days">
			days</option>
	<option value="hours">
			hours</option>
	<option value="minutes">
			minutes</option>
	<option value="months">
			months</option>
	<option value="seconds">
			seconds</option>
	<option value="weeks">
			weeks</option>
	<option value="years">
			years</option>
	</select>
						
                                            </div>
                                        </div>
										<div class="form-group">
                                            <label for="inputType" class="col-sm-4 control-label">Lithium Battery Energy Content</label>
											<div class="col-sm-2">
                                            <input class="form-control">
											</div>
											
											<div class="col-sm-2">
											
											<select>
	<option value="">
			- Select -</option>
	<option value="watt_hours">
			Watt Hours</option>
	</select>
			
                                            </div>
                                        </div>
										<div class="form-group">
                                            <label for="inputType" class="col-sm-4 control-label">Lithium Battery Packaging</label>
											<div class="col-sm-2">
                                            <input class="form-control">
											</div>
											<div class="col-sm-2">
											
											<select>
	<option value="">
			- Select -</option>
	<option value="batteries_contained_in_equipment">
			Batteries contained in equipment</option>
	<option value="batteries_only">
			Batteries only</option>
	<option value="batteries_packed_with_equipment">
			Batteries packed with equipment</option>
	</select>
											                                           
                                            </div>
                                        </div>
										<div class="form-group">
                                            <label for="inputType" class="col-sm-4 control-label">Lithium Battery Voltage</label>
											<div class="col-sm-8">
                                            <input class="form-control">
                                            <p class="help-block">Example block-level help text here.</p>
                                        </div>
										</div>
										<div class="form-group">
                                            <label for="inputType" class="col-sm-4 control-label">Number Of Batteries Required</label>
											<div class="col-sm-8">
                                            <input class="form-control" >
                                            <p class="help-block">Example block-level help text here.</p>
                                        </div>
										</div>
										<div class="form-group">
                                            <label for="inputType" class="col-sm-4 control-label">Battery Type </label>
											<div class="col-sm-8">
                                            <select>
                                            <option value="12v">
			12v Battery</option>
	<option value="9v">
			battery_type_9v</option>
	<option value="a">
			battery_type_a</option>
	<option value="aa">
			battery_type_aa</option>
	<option value="aaa">
			battery_type_aaa</option>
	<option value="aaaa">
			AAAA Battery</option>
	<option value="c">
			battery_type_c</option>
	<option value="cr123a">
			battery_type_cr123a</option>
	<option value="cr2">
			battery_type_cr2</option>
	<option value="cr5">
			battery_type_cr5</option>
	<option value="d">
			battery_type_d</option>
	<option value="lithium_ion">
			battery_type_lithium_ion</option>
	<option value="lithium_metal">
			battery_type_lithium_metal</option>
	<option value="p76">
			battery_type_p76</option>
	<option value="product_specific">
			
											  </select>
                                            </div>
                                        </div>
										
										<div class="form-group">
                                            
                                            <div class="checkbox">
                                                <label for="inputType" class="col-sm-4 control-label">Are Batteries Included?
												</label>
												<div class="col-sm-8">
                                                    <input type="checkbox" value="" style="width:15%">
                                                
                                            </div>
                                            
                                            </div>
											</div>
                                            
                                        
										
										
										<div class="form-group">
                                            <label for="inputType" class="col-sm-4 control-label">Display Technology </label>
										<div class="col-sm-8">
                                            <input class="form-control" id="display_technology ">
                                            
                                        </div>
										</div>
										<div class="form-group">
                                            <label for="inputType" class="col-sm-4 control-label">Screen Size</label>
										<div class="col-sm-2">
                                            <input class="form-control" >
											</div>
											<div class="col-sm-2">
											<select>
                                            <option value="GHz">Centimeters</option>
                                             <option value="GHz">Feet</option>
                                              <option value="GHz">Inches</option>
											  <option value="GHz">Meters</option>
                                             <option value="GHz">Millimeters</option>
											  </select>
                                            </div>
                                        </div>
										<div class="form-group">
                                            <label for="inputType" class="col-sm-4 control-label">Maximum Display Resolution</label>
											<div class="col-sm-8">
                                            <input class="form-control" id="maximum_display_resolution">
                                           
                                        </div>
										</div>
										<div class="form-group">
                                            <label for="inputType" class="col-sm-4 control-label">Network Connectivity Technology</label>
											<div class="col-sm-8">
                                            <input class="form-control" id="network_connectivity_technology"">
                                           
                                        </div>
										</div>
										<div class="form-group">
                                            <label for="inputType" class="col-sm-4 control-label">Connector Types</label>
											<div class="col-sm-8">
                                            <input class="form-control" connector_types>
                                            
                                        </div>
										</div>
										<div class="form-group">
                                            <label for="inputType" class="col-sm-4 control-label">Flash Memory Installed Size Unit of Measure</label>
											<div class="col-sm-2">
                                            <input class="form-control">
											</div>
											<div class="col-sm-2">
											<select>
                                            <option value="GHz">KB</option>
                                             <option value="GHz">MB</option>
                                              <option value="GHz">GB</option>
											  <option value="GHz">TB</option>
                                             
											  </select>
                                            </div>
                                        </div>
										<div class="form-group">
                                            <label for="inputType" class="col-sm-4 control-label">Digital Storage Capacity</label>
											<div class="col-sm-2">
                                            <input class="form-control">
											</div>
											<div class="col-sm-2">
											<select>
                                            <option value="GHz">KB</option>
                                             <option value="GHz">MB</option>
                                              <option value="GHz">GB</option>
											  <option value="GHz">TB</option>
                                             
											  </select>
                                            </div>
                                        </div>
										<div class="form-group">
                                            <label for="inputType" class="col-sm-4 control-label">Available Memory Slots</label>
											<div class="col-sm-8">
                                            <input class="form-control" placeholder="Ex: 2 dimm / 2DDR">
                                            <p class="help-block">Example block-level help text here.</p>
                                        </div>
										</div>
										<div class="form-group">
                                            <label for="inputType" class="col-sm-4 control-label">Safety Warnings </label>
											<div class="col-sm-8">
                                            <input class="form-control" placeholder="Content under air pressure. Keep Containe">
                                            <p class="help-block">Example block-level help text here.</p>
                                        </div>
										</div>
										<div class="form-group">
                                            <label for="inputType" class="col-sm-4 control-label">Maximum Aggregate Ship Quantity</label>
											<div class="col-sm-8">
                                            <input class="form-control" type="number" maxlength="25"  min="1" value="">
											
										</div>
                                        </div>
										
										<div class="form-group">
										
                                            <label for="inputType" class="col-sm-4 control-label">Launch Date</label>
											
                                             <div id="datetimepicker" class="input-append date col-sm-8">
											 <input type="text" id="launch_date" class="form-control"></input>
                                             
                                                
                                                  </div>
                                       
										</div>
										
										<div class="form-group">
                                            
                                            <div class="checkbox">
                                                <label for="inputType" class="col-sm-4 control-label">Is Discontinued By Manufacturer
												</label>
												<div class="col-sm-8">
                                                    <input type="checkbox" value="" style="width:15%">
                                                
                                            </div>
                                            
                                            </div>
											</div>
										
										<div class="form-group">
                                            
                                            <div class="checkbox">
                                                <label for="inputType" class="col-sm-4 control-label">Assembly Required
												</label>
												<div class="col-sm-8">
                                                    <input type="checkbox" value="" style="width:15%">
                                                
                                            </div>
                                            
                                            </div>
											</div>
										
										
										
										
											
										<div class="form-group">
                                            <label for="inputType" class="col-sm-4 control-label">Notebook Display Technology</label>
											<div class="col-sm-8">
                                            <input class="form-control" id="notebook_display_technology">
                                           
                                        </div>
										</div>
										<div class="form-group">
                                            <label for="inputType" class="col-sm-4 control-label">BufferSize </label>
											<div class="col-sm-2">
                                            <input class="form-control" >
											</div>
											<div class="col-sm-2">
											<select>
                                            <option value="GHz">KB</option>
                                             <option value="GHz">MB</option>
                                              <option value="GHz">GB</option>
											  <option value="GHz">TB</option>
                                             
											  </select>
                                            </div>
                                        </div>
										<div class="form-group">
                                            <label for="inputType" class="col-sm-4 control-label">Processor Type</label>
											<div class="col-sm-4">
											<input class="form-control">
											</div>
											<div class="col-sm-4">
											<input class="form-control">
                                            <input class="form-control" id="processor_type">
                                            
                                        </div>
										</div>
										<div class="form-group">
                                            <label for="inputType" class="col-sm-4 control-label">Hard Disk Description</label>
											<div class="col-sm-8">
                                            <input class="form-control" id="hard_disk_description">
                                            
                                        </div>
										</div>
										<div class="form-group">
                                            <label for="inputType" class="col-sm-4 control-label">DriveMemory Storage Capacity</label>
											<div class="col-sm-2">
                                            <input class="form-control" >
											</div>
											<div class="col-sm-2">
											<select>
                                            <option value="GHz">KB</option>
                                             <option value="GHz">MB</option>
                                              <option value="GHz">GB</option>
											  <option value="GHz">TB</option>
                                             
											  </select>
                                            </div>
                                        </div>
										<div class="form-group">
                                            <label for="inputType" class="col-sm-4 control-label">Number of Lithium ion Cells</label>
											<div class="col-sm-8">
                                            <input class="form-control" type="number" maxlength="25" size="10" min="1" value="" style="width:15%">
                                            <p class="help-block">Example block-level help text here.</p>
                                        </div>
										</div>
										<div class="form-group">
                                            
                                            <div class="checkbox">
                                                <label for="inputType" class="col-sm-4 control-label">
                                                    Is Portable
                                                </label>
												<input type="checkbox" value="" style="width:15%">
                                            </div>
                                            
                                            </div>
											
											<div class="form-group">
                                            <label for="inputType" class="col-sm-4 control-label">HardDisk Rotational Speed </label>
											<div class="col-sm-2">
                                            <input class="form-control" >
											</div>
											<div class="col-sm-2">
											<select>
                                            <option value="GHz">RPM</option>
                                             
                                             
											  </select>
                                            </div>
                                        </div>
											
											
											
										<div class="form-group">
                                            <label for="inputType" class="col-sm-4 control-label">Optical Device Type</label>
											<div class="col-sm-8">
                                            <input class="form-control" id="optical_device_type">
                                           
                                        </div>
										</div>
										<div class="form-group">
                                            <label for="inputType" class="col-sm-4 control-label">MfrWarranty Description Parts</label>
                                            
                                            <div class="col-sm-8">
											<textarea class="form-control"  rows="5" placeholder="Ex: Replacement parts provided free the first year"></textarea>                  
											<p class="help-block">Example block-level help text here.</p>
                                        </div>
										</div>
										<div class="form-group">
                                            <label for="inputType" class="col-sm-4 control-label">ink_color</label>
											<div class="col-sm-8">
                                            <input class="form-control" id="ink_color" >
                                            
                                        </div>
										
										<div class="col-sm-8" id="ink_color_1" style="display:none">
                                            <input class="form-control" id="ink_color" >
                                            
                                        </div>
										<div class="col-sm-8" id="ink_color_2" style="display:none">
                                            <input class="form-control" id="ink_color" >
                                            
                                        </div>
										<div class="col-sm-8" id="ink_color_3" style="display:none">
                                            <input class="form-control" id="ink_color" >
                                            
                                        </div>
										<div class="col-sm-8" id="ink_color_4" style="display:none">
                                            <input class="form-control" id="ink_color" >
                                            
                                        </div>
										<a href="#" id="add_more_ink_color"> Add More</a>
										<a href="#" id="remove_last_ink_color"> Remove Last</a>
										</div>
										
										<div class="form-group">
                                            <label for="inputType" class="col-sm-4 control-label">Data Transfer Rate</label>
											<div class="col-sm-2">
                                            <input class="form-control">
											</div>
											<div class="col-sm-2">
											<select>
                                            <option value="GHz">Kilobytes-per-second</option>
                                             <option value="GHz">Megabytes-per-second</option>
                                              <option value="GHz">Pages-per-second</option>
											  
                                             
											  </select>
                                            </div>
                                        </div>
										
										<div class="form-group">
                                            <label for="inputType" class="col-sm-4 control-label">Additional Drives</label>
											<div class="col-sm-8">
                                            <select>
                                            
											  
	<option value="">
			- Select -</option>
	<option value="blu_ray">
			blu_ray</option>
	<option value="cd_rw">
			cd_rw</option>
	<option value="dvd">
			dvd</option>
	<option value="dvd_cd_rw">
			dvd_cd_rw</option>
	<option value="dvd_plus_minus_rw">
			dvd_plus_minus_rw</option>
	<option value="dvd_plus_rw">
			dvd_plus_rw</option>
	<option value="dvd_r">
			dvd_r</option>
	<option value="dvd_ram">
			dvd_ram</option>
	<option value="dvd_rom">
			dvd_rom</option>
	<option value="floppy">
			floppy</option>
	<option value="ide_tape_drive">
			ide_tape_drive</option>
	<option value="thumb_drive">
			thumb_drive</option>
	</select>
											  
                                            </div>
											
											<div class="col-sm-8" id="additional_drives_1" style="display:none">
                                            <select>
                                            
											  
	<option value="">
			- Select -</option>
	<option value="blu_ray">
			blu_ray</option>
	<option value="cd_rw">
			cd_rw</option>
	<option value="dvd">
			dvd</option>
	<option value="dvd_cd_rw">
			dvd_cd_rw</option>
	<option value="dvd_plus_minus_rw">
			dvd_plus_minus_rw</option>
	<option value="dvd_plus_rw">
			dvd_plus_rw</option>
	<option value="dvd_r">
			dvd_r</option>
	<option value="dvd_ram">
			dvd_ram</option>
	<option value="dvd_rom">
			dvd_rom</option>
	<option value="floppy">
			floppy</option>
	<option value="ide_tape_drive">
			ide_tape_drive</option>
	<option value="thumb_drive">
			thumb_drive</option>
	</select>
											  
                                            </div>
											
											<div class="col-sm-8" id="additional_drives_2" style="display:none">
                                            <select>
                                            
											  
	<option value="">
			- Select -</option>
	<option value="blu_ray">
			blu_ray</option>
	<option value="cd_rw">
			cd_rw</option>
	<option value="dvd">
			dvd</option>
	<option value="dvd_cd_rw">
			dvd_cd_rw</option>
	<option value="dvd_plus_minus_rw">
			dvd_plus_minus_rw</option>
	<option value="dvd_plus_rw">
			dvd_plus_rw</option>
	<option value="dvd_r">
			dvd_r</option>
	<option value="dvd_ram">
			dvd_ram</option>
	<option value="dvd_rom">
			dvd_rom</option>
	<option value="floppy">
			floppy</option>
	<option value="ide_tape_drive">
			ide_tape_drive</option>
	<option value="thumb_drive">
			thumb_drive</option>
	</select>
											  
                                            </div>
											
											<div class="col-sm-8" id="additional_drives_3" style="display:none">
                                            <select>
                                            
											  
	<option value="">
			- Select -</option>
	<option value="blu_ray">
			blu_ray</option>
	<option value="cd_rw">
			cd_rw</option>
	<option value="dvd">
			dvd</option>
	<option value="dvd_cd_rw">
			dvd_cd_rw</option>
	<option value="dvd_plus_minus_rw">
			dvd_plus_minus_rw</option>
	<option value="dvd_plus_rw">
			dvd_plus_rw</option>
	<option value="dvd_r">
			dvd_r</option>
	<option value="dvd_ram">
			dvd_ram</option>
	<option value="dvd_rom">
			dvd_rom</option>
	<option value="floppy">
			floppy</option>
	<option value="ide_tape_drive">
			ide_tape_drive</option>
	<option value="thumb_drive">
			thumb_drive</option>
	</select>
											  
                                            </div>
											
											<div class="col-sm-8" id="additional_drives_4" style="display:none">
                                            <select>
                                            
											  
	<option value="">
			- Select -</option>
	<option value="blu_ray">
			blu_ray</option>
	<option value="cd_rw">
			cd_rw</option>
	<option value="dvd">
			dvd</option>
	<option value="dvd_cd_rw">
			dvd_cd_rw</option>
	<option value="dvd_plus_minus_rw">
			dvd_plus_minus_rw</option>
	<option value="dvd_plus_rw">
			dvd_plus_rw</option>
	<option value="dvd_r">
			dvd_r</option>
	<option value="dvd_ram">
			dvd_ram</option>
	<option value="dvd_rom">
			dvd_rom</option>
	<option value="floppy">
			floppy</option>
	<option value="ide_tape_drive">
			ide_tape_drive</option>
	<option value="thumb_drive">
			thumb_drive</option>
	</select>
											  
                                            </div>
											
											<div class="col-sm-8" id="additional_drives_5" style="display:none">
                                            <select>
                                            
											  
	<option value="">
			- Select -</option>
	<option value="blu_ray">
			blu_ray</option>
	<option value="cd_rw">
			cd_rw</option>
	<option value="dvd">
			dvd</option>
	<option value="dvd_cd_rw">
			dvd_cd_rw</option>
	<option value="dvd_plus_minus_rw">
			dvd_plus_minus_rw</option>
	<option value="dvd_plus_rw">
			dvd_plus_rw</option>
	<option value="dvd_r">
			dvd_r</option>
	<option value="dvd_ram">
			dvd_ram</option>
	<option value="dvd_rom">
			dvd_rom</option>
	<option value="floppy">
			floppy</option>
	<option value="ide_tape_drive">
			ide_tape_drive</option>
	<option value="thumb_drive">
			thumb_drive</option>
	</select>
											  
                                            </div>
											
											<div class="col-sm-8" id="additional_drives_6" style="display:none">
                                            <select>
                                            
											  
	<option value="">
			- Select -</option>
	<option value="blu_ray">
			blu_ray</option>
	<option value="cd_rw">
			cd_rw</option>
	<option value="dvd">
			dvd</option>
	<option value="dvd_cd_rw">
			dvd_cd_rw</option>
	<option value="dvd_plus_minus_rw">
			dvd_plus_minus_rw</option>
	<option value="dvd_plus_rw">
			dvd_plus_rw</option>
	<option value="dvd_r">
			dvd_r</option>
	<option value="dvd_ram">
			dvd_ram</option>
	<option value="dvd_rom">
			dvd_rom</option>
	<option value="floppy">
			floppy</option>
	<option value="ide_tape_drive">
			ide_tape_drive</option>
	<option value="thumb_drive">
			thumb_drive</option>
	</select>
											  
                                            </div>
											
											<div class="col-sm-8" id="additional_drives_7" style="display:none">
                                            <select>
                                            
											  
	<option value="">
			- Select -</option>
	<option value="blu_ray">
			blu_ray</option>
	<option value="cd_rw">
			cd_rw</option>
	<option value="dvd">
			dvd</option>
	<option value="dvd_cd_rw">
			dvd_cd_rw</option>
	<option value="dvd_plus_minus_rw">
			dvd_plus_minus_rw</option>
	<option value="dvd_plus_rw">
			dvd_plus_rw</option>
	<option value="dvd_r">
			dvd_r</option>
	<option value="dvd_ram">
			dvd_ram</option>
	<option value="dvd_rom">
			dvd_rom</option>
	<option value="floppy">
			floppy</option>
	<option value="ide_tape_drive">
			ide_tape_drive</option>
	<option value="thumb_drive">
			thumb_drive</option>
	</select>
											  
                                            </div>
											
											<div class="col-sm-8" id="additional_drives_8" style="display:none">
                                            <select>
                                            
											  
	<option value="">
			- Select -</option>
	<option value="blu_ray">
			blu_ray</option>
	<option value="cd_rw">
			cd_rw</option>
	<option value="dvd">
			dvd</option>
	<option value="dvd_cd_rw">
			dvd_cd_rw</option>
	<option value="dvd_plus_minus_rw">
			dvd_plus_minus_rw</option>
	<option value="dvd_plus_rw">
			dvd_plus_rw</option>
	<option value="dvd_r">
			dvd_r</option>
	<option value="dvd_ram">
			dvd_ram</option>
	<option value="dvd_rom">
			dvd_rom</option>
	<option value="floppy">
			floppy</option>
	<option value="ide_tape_drive">
			ide_tape_drive</option>
	<option value="thumb_drive">
			thumb_drive</option>
	</select>
											  
                                            </div>
											
											<div class="col-sm-8" id="additional_drives_9" style="display:none">
                                            <select>
                                            
											  
	<option value="">
			- Select -</option>
	<option value="blu_ray">
			blu_ray</option>
	<option value="cd_rw">
			cd_rw</option>
	<option value="dvd">
			dvd</option>
	<option value="dvd_cd_rw">
			dvd_cd_rw</option>
	<option value="dvd_plus_minus_rw">
			dvd_plus_minus_rw</option>
	<option value="dvd_plus_rw">
			dvd_plus_rw</option>
	<option value="dvd_r">
			dvd_r</option>
	<option value="dvd_ram">
			dvd_ram</option>
	<option value="dvd_rom">
			dvd_rom</option>
	<option value="floppy">
			floppy</option>
	<option value="ide_tape_drive">
			ide_tape_drive</option>
	<option value="thumb_drive">
			thumb_drive</option>
	</select>
											  
                                            </div>
											
											<a href="#" id="add_more_additional_drives"> Add More</a>
										<a href="#" id="remove_last_additional_drives"> Remove Last</a>
                                        </div>
										<div class="form-group">
                                            <label for="inputType" class="col-sm-4 control-label">Battery Charge Time</label>
											<div class="col-sm-2">
                                            <input class="form-control" >
											</div>
											<div class="col-sm-2">
											<select>
                                           <option value="Seconds">Seconds</option>
                                             <option value="Minutes">Minutes</option>
                                              <option value="hours">hours</option>
											  <option value="Days">Days</option>
                                             <option value="weeks">weeks</option>
                                              <option value="Months">Months</option>
											  </select>
                                            </div>
                                        </div>
										<div class="form-group">
                                            <label for="inputType" class="col-sm-4 control-label">Lithium Battery Weight </label>
											<div class="col-sm-2">
                                            <input class="form-control" >
											</div>
											<div class="col-sm-2">
											<select>
                                           <option value="Seconds">Seconds</option>
                                             <option value="Minutes">Minutes</option>
                                              <option value="hours">hours</option>
											  <option value="Days">Days</option>
                                             <option value="weeks">weeks</option>
                                              <option value="Months">Months</option>
											  </select>
                                            </div>
                                        </div>
										<div class="form-group">
                                            <label for="inputType" class="col-sm-4 control-label">U Rack Size</label>
											<div class="col-sm-8">
                                            <input class="form-control" >
                                            <p class="help-block">Example block-level help text here.</p>
                                        </div>
										</div>
										<div class="form-group">
                                            <label for="inputType" class="col-sm-4 control-label">List Price with Tax for Display</label>
											<div class="col-md-6">
											
							<span class="currency number-symbol" style="background:#EEE">
								Rs.</span>
							<input type="text" step="any"  pattern="-?[\d,.\ ]+"  value=""  size="10" placeholder="">
</div>
										</div>
										<div class="form-group">
                                            <label for="inputType" class="col-sm-4 control-label">Optical Storage Installed Quantity</label>
											<div class="col-sm-8">
                                            <input class="form-control" >
                                            <p class="help-block">Example block-level help text here.</p>
                                        </div>
										</div>
										<div class="form-group">
                                            <label for="inputType" class="col-sm-4 control-label">Processor Brand</label>
											<div class="col-sm-8">
                                            <input class="form-control" id="processor_brand">
                                           
                                        </div>
										</div>
										<div class="form-group">
                                            <label for="inputType" class="col-sm-4 control-label">Processor Count</label>
											<div class="col-sm-8">
                                            <input class="form-control" >
                                            <p class="help-block">Example block-level help text here.</p>
                                        </div>
										</div>
										<div class="form-group">
                                            <label for="inputType" class="col-sm-4 control-label">BatteryAverage Life Standby</label>
											<div class="col-sm-2">
                                            <input class="form-control" >
											</div>
											<div class="col-sm-2">
											<select>
                                           <option value="Seconds">Seconds</option>
                                             <option value="Minutes">Minutes</option>
                                              <option value="hours">hours</option>
											  <option value="Days">Days</option>
                                             <option value="weeks">weeks</option>
                                              <option value="Months">Months</option>
											  </select>
                                            </div>
                                        </div>
										<div class="form-group">
                                            <label for="inputType" class="col-sm-4 control-label">Manufacturer Warranty Description labor</label>
											<div class="col-sm-8">
											<textarea class="form-control"  rows="5" placeholder="Ex: All labor cost covered for 90 days from the date of purchase."></textarea>
                                           
                                            <p class="help-block">Example block-level help text here.</p>
                                        </div>
										</div>
										<div class="form-group">
                                            <label for="inputType" class="col-sm-4 control-label">Processor Socket</label>
											<div class="col-sm-8">
                                            <input class="form-control" id="processor_socket">
                                            
                                        </div>
										</div>
										<div class="form-group">
                                            <label for="inputType" class="col-sm-4 control-label">Graphics Description</label>
											<div class="col-sm-8">
                                            <input class="form-control" placeholder="Ex: voodoo 9.21">
                                           
                                        </div>
										<div class="col-sm-8">
                                            <input class="form-control" id="graphics_description_1" style="display:none" placeholder="Ex: voodoo 9.21">
                                           
                                        </div>
										<a href="#" id="add_more_graphics_description"> Add More</a>
										<a href="#" id="remove_last_graphics_description"> Remove Last</a>
										</div>
										<div class="form-group">
                                            <label for="inputType" class="col-sm-4 control-label">Graphics Ram Size</label>
											<div class="col-sm-8" >
											<div class="col-sm-2">
                                            <input class="form-control" value="" >
											</div>
											<div class="col-sm-2">
											<select>
                                            <option value="GHz">KB</option>
                                             <option value="GHz">MB</option>
                                              <option value="GHz">GB</option>
											  <option value="GHz">TB</option></select>
                                            </div>
                                        </div>
										
										<div class="col-sm-8" id="graphics_ram_size_1" style="display:none">
											<div class="col-sm-2">
                                            <input class="form-control" value="" >
											</div>
											<div class="col-sm-2">
											<select>
                                            <option value="GHz">KB</option>
                                             <option value="GHz">MB</option>
                                              <option value="GHz">GB</option>
											  <option value="GHz">TB</option></select>
                                            </div>
                                        </div>
										<a href="#" id="add_more_graphics_ram_size"> Add More</a>
										<a href="#" id="remove_last_graphics_ram_size"> Remove Last</a>
										</div>
										<div class="form-group">
                                            <label for="inputType" class="col-sm-4 control-label">Number of Lithium Metal Cells</label>
											<div class="col-sm-8">
                                            <input class="form-control" >
                                            <p class="help-block">Example block-level help text here.</p>
                                        </div>
										</div>
										<div class="form-group">
                                            
                                            <div class="checkbox">
                                                <label for="inputType" class="col-sm-4 control-label">
												
                                                    Are Batteries Required
                                                </label>
												<input type="checkbox" value="" style="width:15%">
                                            </div>
                                            
                                            </div>
										<div class="form-group">
                                            <label for="inputType" class="col-sm-4 control-label">Manufacturer Warranty Type</label>
											<div class="col-sm-8">
                                            <input class="form-control" id="manufacturer_warranty_type">
                                            
                                        </div>
										</div>
										<div class="form-group">
                                            <label for="inputType" class="col-sm-4 control-label">Graphics Co Processor</label>
											<div class="col-sm-8">
                                            <input class="form-control" placeholder="Kingston DataTraveler 101 Gen 2 8GB USB Drive - Red">
                                            <p class="help-block">Example block-level help text here.</p>
                                        </div>
										</div>
										<div class="form-group">
                                            <label for="inputType" class="col-sm-4 control-label">Graphics Ram Type</label>
											<div class="col-sm-8">
											
		<select>
	<option value="">
			- Select -</option>
	<option value="72_pin_edo_simm">
			72_pin_edo_simm</option>
	<option value="ddr2_sdram">
			ddr2_sdram</option>
	<option value="ddr3_sdram">
			ddr3_sdram</option>
	<option value="ddr_dram">
			ddr_dram</option>
	<option value="ddr_sdram">
			ddr_sdram</option>
	<option value="dimm">
			DIMM</option>
	<option value="dram">
			dram</option>
	<option value="edo_dram">
			edo_dram</option>
	<option value="eeprom">
			eeprom</option>
	<option value="eprom">
			eprom</option>
	<option value="fpm_dram">
			fpm_dram</option>
	<option value="fpm_ram">
			fpm_ram</option>
	<option value="l2_cache">
			l2_cache</option>
	<option value="micro_dimm">
			micro_dimm</option>
	<option value="pc2_4200">
			pc2_4200</option>
	<option value="pc2_4300">
			pc2_4300</option>
	<option value="pc2_5300">
			pc2_5300</option>
	<option value="pc2_5400">
			pc2_5400</option>
	<option value="pc2_6000">
			pc2_6000</option>
	<option value="pc_100_sdram">
			pc_100_sdram</option>
	<option value="pc_1066">
			pc_1066</option>
	<option value="pc_133_sdram">
			pc_133_sdram</option>
	<option value="pc_1600">
			pc_1600</option>
	<option value="pc_2100_ddr">
			pc_2100_ddr</option>
	<option value="pc_2700_ddr">
			pc_2700_ddr</option>
	<option value="pc_3000">
			pc_3000</option>
	<option value="pc_3200_ddr">
			pc_3200_ddr</option>
	<option value="pc_3500_ddr">
			pc_3500_ddr</option>
	<option value="pc_3700">
			pc_3700</option>
	<option value="pc_4000_ddr">
			pc_4000_ddr</option>
	<option value="pc_4200">
			pc_4200</option>
	<option value="pc_4300">
			pc_4300</option>
	<option value="pc_4400">
			pc_4400</option>
	<option value="pc_66_sdram">
			pc_66_sdram</option>
	<option value="pc_800">
			pc_800</option>
	<option value="rambus">
			rambus</option>
	<option value="rdram">
			rdram</option>
	<option value="rimm">
			rimm</option>
	<option value="sdram">
			sdram</option>
	<option value="sgram">
			sgram</option>
	<option value="simm">
			SIMM</option>
	<option value="sipp">
			SIPP</option>
	<option value="sldram">
			sldram</option>
	<option value="sodimm">
			sodimm</option>
	<option value="sorimm">
			sorimm</option>
	<option value="sram">
			sram</option>
	<option value="vram">
			vram</option>
	<option value="wram">
			wram</option>
	</select>
  
                                         </div>
										 <div class="col-sm-8" id="graphics_ram_type_1" style="display:none">
											
		<select>
	<option value="">
			- Select -</option>
	<option value="72_pin_edo_simm">
			72_pin_edo_simm</option>
	<option value="ddr2_sdram">
			ddr2_sdram</option>
	<option value="ddr3_sdram">
			ddr3_sdram</option>
	<option value="ddr_dram">
			ddr_dram</option>
	<option value="ddr_sdram">
			ddr_sdram</option>
	<option value="dimm">
			DIMM</option>
	<option value="dram">
			dram</option>
	<option value="edo_dram">
			edo_dram</option>
	<option value="eeprom">
			eeprom</option>
	<option value="eprom">
			eprom</option>
	<option value="fpm_dram">
			fpm_dram</option>
	<option value="fpm_ram">
			fpm_ram</option>
	<option value="l2_cache">
			l2_cache</option>
	<option value="micro_dimm">
			micro_dimm</option>
	<option value="pc2_4200">
			pc2_4200</option>
	<option value="pc2_4300">
			pc2_4300</option>
	<option value="pc2_5300">
			pc2_5300</option>
	<option value="pc2_5400">
			pc2_5400</option>
	<option value="pc2_6000">
			pc2_6000</option>
	<option value="pc_100_sdram">
			pc_100_sdram</option>
	<option value="pc_1066">
			pc_1066</option>
	<option value="pc_133_sdram">
			pc_133_sdram</option>
	<option value="pc_1600">
			pc_1600</option>
	<option value="pc_2100_ddr">
			pc_2100_ddr</option>
	<option value="pc_2700_ddr">
			pc_2700_ddr</option>
	<option value="pc_3000">
			pc_3000</option>
	<option value="pc_3200_ddr">
			pc_3200_ddr</option>
	<option value="pc_3500_ddr">
			pc_3500_ddr</option>
	<option value="pc_3700">
			pc_3700</option>
	<option value="pc_4000_ddr">
			pc_4000_ddr</option>
	<option value="pc_4200">
			pc_4200</option>
	<option value="pc_4300">
			pc_4300</option>
	<option value="pc_4400">
			pc_4400</option>
	<option value="pc_66_sdram">
			pc_66_sdram</option>
	<option value="pc_800">
			pc_800</option>
	<option value="rambus">
			rambus</option>
	<option value="rdram">
			rdram</option>
	<option value="rimm">
			rimm</option>
	<option value="sdram">
			sdram</option>
	<option value="sgram">
			sgram</option>
	<option value="simm">
			SIMM</option>
	<option value="sipp">
			SIPP</option>
	<option value="sldram">
			sldram</option>
	<option value="sodimm">
			sodimm</option>
	<option value="sorimm">
			sorimm</option>
	<option value="sram">
			sram</option>
	<option value="vram">
			vram</option>
	<option value="wram">
			wram</option>
	</select>

      
                                         </div>
										 
										 
										 <a href="#" id="add_more_graphics_ram_type"> Add More</a>
										<a href="#" id="remove_last_graphics_ram_type"> Remove Last</a>
                                        </div>
										<div class="form-group">
                                            <label for="inputType" class="col-sm-4 control-label">Graphics Card Interface</label>
											<div class="col-sm-8">
                                            
											
											
		<select>
	<option value="">
			- Select -</option>
	<option value="agp">
			AGP</option>
	<option value="integrated">
			Integrated</option>
	<option value="pci">
			pci</option>
	<option value="pci_e">
			PCI_E</option>
	<option value="unknown">
			unknown</option>
	</select>

</div>
<div class="col-sm-8" id="graphics_card_1nterface_1" style="display:none">
                                            
											
											
		<select>
	<option value="">
			- Select -</option>
	<option value="agp">
			AGP</option>
	<option value="integrated">
			Integrated</option>
	<option value="pci">
			pci</option>
	<option value="pci_e">
			PCI_E</option>
	<option value="unknown">
			unknown</option>
	</select>

</div>
                                              <a href="#" id="add_more_graphics_card_1nterface"> Add More</a>
										<a href="#" id="remove_last_graphics_card_1nterface"> Remove Last</a>
</div>											
											
                                       
                                        </div>
                                        
                                        <button type="submit" class="btn btn-default">Submit Button</button>
                                        <button type="reset" class="btn btn-default">Reset Button</button>
										</div>
										
                                    </form>
                                </div>
                                <!-- /.col-lg-6 (nested) -->
                                
                                <!-- /.col-lg-6 (nested) -->
                            </div>
                            <!-- /.row (nested) -->
                        </div>
                        <!-- /.panel-body -->
                    </div>
                    <!-- /.panel -->
                </div>
                <!-- /.col-lg-12 -->
            </div>
            <!-- /.row -->
        </div>
        <!-- /#page-wrapper -->

    </div>
    <!-- /#wrapper -->

    <!-- jQuery--> 
    <script src="bower_components/jquery/dist/jquery.min.js"></script>

    <!-- Bootstrap Core JavaScript -->
    <script src="bower_components/bootstrap/dist/js/bootstrap.min.js"></script>

    <!-- Metis Menu Plugin JavaScript -->
    <script src="bower_components/metisMenu/dist/metisMenu.min.js"></script>

    <!-- Custom Theme JavaScript -->
    <script src="dist/js/sb-admin-2.js"></script>
	
    <script src="http://code.jquery.com/ui/1.10.4/jquery-ui.js"></script>
	 
	 
	 <script>
$(document).ready(function() {
      //-----------------------------------initialize datepicker-------------------------------------
	  $('#releasease_date,#restock_date,#sale_start_date,#sale_end_date,#start_selling_date,#launch_date').datepicker({
	     dateFormat: 'dd/mm/yy'  
      });
	  //-----------------------------------Hide & Show Tabs-------------------------------------
	  $("#vital_info_tab").click(function(){
	    $("#vital_info").css("display","block");
		$("#offer").css("display","none");
		$("#images").css("display","none");
		$("#descriptions_keywords").css("display","none");
		$("#more_details").css("display","none");
	  });
	  $("#offer_tab").click(function(){
	    $("#vital_info").css("display","none");
		$("#offer").css("display","block");
		$("#images").css("display","none");
		$("#descriptions_keywords").css("display","none");
		$("#more_details").css("display","none");
	  });
	  $("#images_tab").click(function(){
	    $("#vital_info").css("display","none");
		$("#offer").css("display","none");
		$("#images").css("display","block");
		$("#descriptions_keywords").css("display","none");
		$("#more_details").css("display","none");
	  });
	  $("#descriptions_keywords_tab").click(function(){
	    $("#vital_info").css("display","none");
		$("#offer").css("display","none");
		$("#images").css("display","none");
		$("#descriptions_keywords").css("display","block");
		$("#more_details").css("display","none");
	  });
	  $("#more_details_tab").click(function(){
	    $("#vital_info").css("display","none");
		$("#offer").css("display","none");
		$("#images").css("display","none");
		$("#descriptions_keywords").css("display","none");
		$("#more_details").css("display","block");
	  });
	  //-----------------------------------Add More Element & Remove Last Element-------------------------------------
	  var countCountyOfOrigin=1;
	  $("#add_more_county_of_origin").click(function(){ 
	    if(countCountyOfOrigin<=3){
		    countCountyOfOrigin++;
		    $("#county_of_origin_"+countCountyOfOrigin).css("display","block");
		}
	  });
	  $("#remove_last_county_of_origin").click(function(){
	  if(countCountyOfOrigin>=2){
	     $("#county_of_origin_"+countCountyOfOrigin).css("display","none");
		 countCountyOfOrigin--;
	   }
	  });
	  
	  
	  var countProductFeatures=1;
	  $("#add_more_product_features").click(function(){ 
	    if(countProductFeatures<=29){
		    countProductFeatures++;
		    $("#product_features_"+countProductFeatures).css("display","block");
		}
	  });
	  $("#remove_last_product_features").click(function(){
	  if(countProductFeatures>=2){
	     $("#product_features_"+countProductFeatures).css("display","none");
		 countProductFeatures--;
	   }
	  });
	  
	  var countEnclosureMaterial=1;
	  $("#add_more_enclosure_material").click(function(){ 
	    if(countEnclosureMaterial<=9){
		    countEnclosureMaterial++;
		    $("#enclosure_material_"+countEnclosureMaterial).css("display","block");
		}
	  });
	  $("#remove_last_enclosure_material").click(function(){
	  if(countEnclosureMaterial>=2){
	     $("#enclosure_material_"+countEnclosureMaterial).css("display","none");
		 countEnclosureMaterial--;
	   }
	  });
	  
	  var countFormFactor=1;
	  $("#add_more_form_factor").click(function(){ 
	    if(countFormFactor<=4){
		    countFormFactor++;
		    $("#form_factor_"+countFormFactor).css("display","block");
		}
	  });
	  $("#remove_last_form_factor").click(function(){
	  if(countFormFactor>=2){
	     $("#form_factor_"+countFormFactor).css("display","none");
		 countFormFactor--;
	   }
	  });
	  
	  var countMediaTypes=1;
	  $("#add_more_media_types").click(function(){ 
	    if(countMediaTypes<=9){
		    countMediaTypes++;
		    $("#media_types_"+countMediaTypes).css("display","block");
		}
	  });
	  $("#remove_last_media_types").click(function(){
	  if(countMediaTypes>=2){
	     $("#media_types_"+countMediaTypes).css("display","none");
		 countMediaTypes--;
	   }
	  });
	  
	  
	  var countOperatingSystems=1;
	  $("#add_more_operating_systems").click(function(){ 
	    if(countOperatingSystems<=2){
		    countOperatingSystems++;
		    $("#operating_systems_"+countOperatingSystems).css("display","block");
		}
	  });
	  $("#remove_last_operating_systems").click(function(){
	  if(countOperatingSystems>=2){
	     $("#operating_systems_"+countOperatingSystems).css("display","none");
		 countOperatingSystems--;
	   }
	  });
	  
	  var countCompatibleDevices=1;
	  $("#add_more_compatible_devices").click(function(){ 
	    if(countCompatibleDevices<=29){
		    countCompatibleDevices++;
		    $("#compatible_devices_"+countCompatibleDevices).css("display","block");
		}
	  });
	  $("#remove_last_compatible_devices").click(function(){
	  if(countCompatibleDevices>=2){
	     $("#compatible_devices_"+countCompatibleDevices).css("display","none");
		 countCompatibleDevices--;
	   }
	  });
	  
	  var countBoxContents=1;
	  $("#add_more_box_contents").click(function(){ 
	    if(countBoxContents<=2){
		    countBoxContents++;
		    $("#box_contents_"+countBoxContents).css("display","block");
		}
	  });
	  $("#remove_last_box_contents").click(function(){
	  if(countBoxContents>=2){
	     $("#box_contents_"+countBoxContents).css("display","none");
		 countBoxContents--;
	   }
	  });
	  
	  var countAudioOutputModes=1;
	  $("#add_more_audio_output_modes").click(function(){ 
	    if(countAudioOutputModes<=2){
		    countAudioOutputModes++;
		    $("#audio_output_modes_"+countAudioOutputModes).css("display","block");
		}
	  });
	  $("#remove_last_audio_output_modes").click(function(){
	  if(countAudioOutputModes>=2){
	     $("#audio_output_modes_"+countAudioOutputModes).css("display","none");
		 countAudioOutputModes--;
	   }
	  });
	  
	  var countHardDriveInterface=1;
	  $("#add_more_hard_drive_interface").click(function(){ 
	    if(countHardDriveInterface<=3){
		    countHardDriveInterface++;
		    $("#hard_drive_interface_"+countHardDriveInterface).css("display","block");
		}
	  });
	  $("#remove_last_hard_drive_interface").click(function(){
	  if(countHardDriveInterface>=2){
	     $("#hard_drive_interface_"+countHardDriveInterface).css("display","none");
		 countHardDriveInterface--;
	   }
	  });
	  
	  var countSystemRamType=1;
	  $("#add_more_system_ram_type").click(function(){ 
	    if(countSystemRamType<=6){
		    countSystemRamType++;
		    $("#system_ram_type_"+countSystemRamType).css("display","block");
		}
	  });
	  $("#remove_last_system_ram_type").click(function(){
	  if(countSystemRamType>=2){
	     $("#system_ram_type_"+countSystemRamType).css("display","none");
		 countSystemRamType--;
	   }
	  });
	  
	  var countComputerWirelessType=1;
	  $("#add_more_computer_wireless_type").click(function(){ 
	    if(countComputerWirelessType<=2){
		    countComputerWirelessType++;
		    $("#computer_wireless_type_"+countComputerWirelessType).css("display","block");
		}
	  });
	  $("#remove_last_computer_wireless_type").click(function(){
	  if(countComputerWirelessType>=2){
	     $("#computer_wireless_type_"+countComputerWirelessType).css("display","none");
		 countComputerWirelessType--;
	   }
	  });
	  
	  var countHardDrivesize=1;
	  $("#add_more_hard_Drive_size").click(function(){ 
	    if(countHardDrivesize<=7){
		    countHardDrivesize++;
		    $("#hard_Drive_size_"+countHardDrivesize).css("display","block");
		}
	  });
	  $("#remove_last_hard_Drive_size").click(function(){
	  if(countHardDrivesize>=2){
	     $("#hard_Drive_size_"+countHardDrivesize).css("display","none");
		 countHardDrivesize--;
	   }
	  });
	  
	  var countInkColor=1;
	  $("#add_more_ink_color").click(function(){ 
	    if(countInkColor<=4){
		    countInkColor++;
		    $("#ink_color_"+countInkColor).css("display","block");
		}
	  });
	  $("#remove_last_ink_color").click(function(){
	  if(countInkColor>=2){
	     $("#ink_color_"+countInkColor).css("display","none");
		 countInkColor--;
	   }
	  });
	  
	  var countAdditionalDrives=1;
	  $("#add_more_additional_drives").click(function(){ 
	    if(countAdditionalDrives<=9){
		    countAdditionalDrives++;
		    $("#additional_drives_"+countAdditionalDrives).css("display","block");
		}
	  });
	  $("#remove_last_additional_drives").click(function(){
	  if(countAdditionalDrives>=2){
	     $("#additional_drives_"+countAdditionalDrives).css("display","none");
		 countAdditionalDrives--;
	   }
	  });
	  
	  var countGraphicsDescription=1;
	  $("#add_more_graphics_description").click(function(){ 
	    if(countGraphicsDescription<=1){
		    countGraphicsDescription++;
		    $("#graphics_description_"+countGraphicsDescription).css("display","block");
		}
	  });
	  $("#remove_last_graphics_description").click(function(){
	  if(countGraphicsDescription>=2){
	     $("#graphics_description_"+countGraphicsDescription).css("display","none");
		 countGraphicsDescription--;
	   }
	  });
	  
	  var countGraphicsRamSize=1;
	  $("#add_more_graphics_ram_size").click(function(){ 
	    if(countGraphicsRamSize<=1){
		    countGraphicsRamSize++;
		    $("#graphics_ram_size_"+countGraphicsRamSize).css("display","block");
		}
	  });
	  $("#remove_last_graphics_ram_size").click(function(){
	  if(countGraphicsRamSize>=2){
	     $("#graphics_ram_size_"+countGraphicsRamSize).css("display","none");
		 countGraphicsRamSize--;
	   }
	  });
	  
	  var countGraphicsRamType=1;
	  $("#add_more_graphics_ram_type").click(function(){ 
	    if(countGraphicsRamType<=1){
		    countGraphicsRamType++;
		    $("#graphics_ram_type_"+countGraphicsRamType).css("display","block");
		}
	  });
	  $("#remove_last_graphics_ram_type").click(function(){
	  if(countGraphicsRamType>=2){
	     $("#graphics_ram_type_"+countGraphicsRamType).css("display","none");
		 countGraphicsRamType--;
	   }
	  });
	  
	  var countGraphicsCardInterface=1;
	  $("#add_more_graphics_card_1nterface").click(function(){ 
	    if(countGraphicsCardInterface<=1){
		    countGraphicsCardInterface++;
		    $("#graphics_card_1nterface_"+countGraphicsCardInterface).css("display","block");
		}
	  });
	  $("#remove_last_graphics_card_1nterface").click(function(){
	  if(countGraphicsCardInterface>=2){
	     $("#graphics_card_1nterface_"+countGraphicsCardInterface).css("display","none");
		 countGraphicsCardInterface--;
	   }
	  });
	  
	  //----------------------Auto Completer-------------------------
	   var myList = [ "Avellino", "Enna", "Frosinone","Avellino", "Enna", "Frosinone","Avellino", "Enna", "Frosinone","Avellino", "Enna", "Frosinone","Avellino", "Enna", "Frosinone","Avellino", "Enna", "Frosinone","Avellino", "Enna", "Frosinone" ];

$('#color_map,#hardware_latform,#country_of_origin,#form_factor,#media_type,#operating_systems,#audio_output_mode,#tuner_type,#hard_drive_interface,#amplifier_type,#number_of_audio_channels,#dvd_or_blu-ray_type,#power_source,#display_technology,#maximum_display_resolution,#network_connectivity_technology,#notebook_display_technology,#processor_type,#hard_disk_description,#optical_device_type,#ink_color,#processor_brand,#processor_socket,#manufacturer_warranty_type ').autocomplete({
    minLength: 0,
    source: function(request, response) {            
        var data = $.grep(myList, function(value) {
            return value.substring(0, request.term.length).toLowerCase() == request.term.toLowerCase();
        });            

        response(data);
    }
}).focus(function () {
    $(this).autocomplete("search", "");
});
});
</script>


</body>

</html>
