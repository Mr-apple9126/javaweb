<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<div class="header">
    <div class="container">
        <nav class="navbar navbar-default" role="navigation">
            <!-- navbar-header -->
            <div class="navbar-header">
                <button type="button" class="navbar-toggle" data-toggle="collapse" data-target="#bs-example-navbar-collapse-1">
                    <span class="sr-only">Toggle navigation</span>
                    <span class="icon-bar"></span>
                    <span class="icon-bar"></span>
                    <span class="icon-bar"></span>
                </button>
                <a class="navbar-brand" href="/index">电商网站</a>
            </div>
            <!-- //navbar-header -->

            <div class="collapse navbar-collapse" id="bs-example-navbar-collapse-1">
                <ul class="nav navbar-nav">
                    <li><a href="/index">首页</a></li>
                    <li class="dropdown">
                        <a href="#" class="dropdown-toggle" data-toggle="dropdown">
                            商品分类 <b class="caret"></b>
                        </a>
                        <ul class="dropdown-menu multi-column column-2">
                            <li>
                                <div class="row">
                                    <div class="col-sm-6">
                                        <h4>数码产品</h4>
                                        <ul>
                                            <li><a href="#">手机</a></li>
                                            <li><a href="#">电脑</a></li>
                                            <li><a href="#">相机</a></li>
                                        </ul>
                                    </div>
                                    <div class="col-sm-6">
                                        <h4>服装鞋帽</h4>
                                        <ul>
                                            <li><a href="#">男装</a></li>
                                            <li><a href="#">女装</a></li>
                                            <li><a href="#">鞋子</a></li>
                                        </ul>
                                    </div>
                                </div>
                            </li>
                        </ul>
                    </li>
                    <li><a href="#">热销</a></li>
                    <li><a href="#">新品</a></li>
                    <li class="active"><a href="#">注册</a></li>
                    <li><a href="#">登录</a></li>
                </ul>

                <div class="header-info">
                    <div class="header-right search-box">
                        <a href="javascript:;" class="search-toggle">
                            <span class="glyphicon glyphicon-search" aria-hidden="true"></span>
                        </a>
                        <div class="search">
                            <form class="navbar-form" action="/search">
                                <div class="input-group">
                                    <input type="text" class="form-control" name="keyword" placeholder="搜索商品">
                                    <span class="input-group-btn">
                                        <button type="submit" class="btn btn-default" aria-label="Search">
                                            <span class="glyphicon glyphicon-search"></span>
                                        </button>
                                    </span>
                                </div>
                            </form>
                        </div>
                    </div>
                    <div class="header-right cart">
                        <a href="goods_cart.jsp">
                            <span class="glyphicon glyphicon-shopping-cart" aria-hidden="true"></span>
                            <span class="card_num">${cartCount != null ? cartCount : 0}</span>
                        </a>
                    </div>
                    <div class="clearfix"></div>
                </div>
            </div><!-- /.navbar-collapse -->
        </nav>
    </div>
</div>
<!-- //header -->