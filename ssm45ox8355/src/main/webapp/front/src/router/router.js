import VueRouter from 'vue-router'
//引入组件
import Index from '../pages'
import Home from '../pages/home/home'
import Login from '../pages/login/login'
import Register from '../pages/register/register'
import Center from '../pages/center/center'
import Messages from '../pages/messages/list'
import Storeup from '../pages/storeup/list'
import News from '../pages/news/news-list'
import NewsDetail from '../pages/news/news-detail'
import payList from '../pages/pay'

import suguanList from '../pages/suguan/list'
import suguanDetail from '../pages/suguan/detail'
import suguanAdd from '../pages/suguan/add'
import sushexinxiList from '../pages/sushexinxi/list'
import sushexinxiDetail from '../pages/sushexinxi/detail'
import sushexinxiAdd from '../pages/sushexinxi/add'
import xueshengList from '../pages/xuesheng/list'
import xueshengDetail from '../pages/xuesheng/detail'
import xueshengAdd from '../pages/xuesheng/add'
import baoxiuleixingList from '../pages/baoxiuleixing/list'
import baoxiuleixingDetail from '../pages/baoxiuleixing/detail'
import baoxiuleixingAdd from '../pages/baoxiuleixing/add'
import sushebaoxiuList from '../pages/sushebaoxiu/list'
import sushebaoxiuDetail from '../pages/sushebaoxiu/detail'
import sushebaoxiuAdd from '../pages/sushebaoxiu/add'
import susheweixiuList from '../pages/susheweixiu/list'
import susheweixiuDetail from '../pages/susheweixiu/detail'
import susheweixiuAdd from '../pages/susheweixiu/add'
import sushehuodongList from '../pages/sushehuodong/list'
import sushehuodongDetail from '../pages/sushehuodong/detail'
import sushehuodongAdd from '../pages/sushehuodong/add'
import huodongbaomingList from '../pages/huodongbaoming/list'
import huodongbaomingDetail from '../pages/huodongbaoming/detail'
import huodongbaomingAdd from '../pages/huodongbaoming/add'
import susheweishengList from '../pages/susheweisheng/list'
import susheweishengDetail from '../pages/susheweisheng/detail'
import susheweishengAdd from '../pages/susheweisheng/add'
import shuidianjiaofeiList from '../pages/shuidianjiaofei/list'
import shuidianjiaofeiDetail from '../pages/shuidianjiaofei/detail'
import shuidianjiaofeiAdd from '../pages/shuidianjiaofei/add'
import fangkeshenbaoList from '../pages/fangkeshenbao/list'
import fangkeshenbaoDetail from '../pages/fangkeshenbao/detail'
import fangkeshenbaoAdd from '../pages/fangkeshenbao/add'
import weiguifenleiList from '../pages/weiguifenlei/list'
import weiguifenleiDetail from '../pages/weiguifenlei/detail'
import weiguifenleiAdd from '../pages/weiguifenlei/add'
import weiguidengjiList from '../pages/weiguidengji/list'
import weiguidengjiDetail from '../pages/weiguidengji/detail'
import weiguidengjiAdd from '../pages/weiguidengji/add'
import tongzhixinxiList from '../pages/tongzhixinxi/list'
import tongzhixinxiDetail from '../pages/tongzhixinxi/detail'
import tongzhixinxiAdd from '../pages/tongzhixinxi/add'
import newstypeList from '../pages/newstype/list'
import newstypeDetail from '../pages/newstype/detail'
import newstypeAdd from '../pages/newstype/add'
import aboutusList from '../pages/aboutus/list'
import aboutusDetail from '../pages/aboutus/detail'
import aboutusAdd from '../pages/aboutus/add'
import systemintroList from '../pages/systemintro/list'
import systemintroDetail from '../pages/systemintro/detail'
import systemintroAdd from '../pages/systemintro/add'

const originalPush = VueRouter.prototype.push
VueRouter.prototype.push = function push(location) {
	return originalPush.call(this, location).catch(err => err)
}

//配置路由
export default new VueRouter({
	routes:[
		{
      path: '/',
      redirect: '/index/home'
    },
		{
			path: '/index',
			component: Index,
			children:[
				{
					path: 'home',
					component: Home
				},
				{
					path: 'center',
					component: Center,
				},
				{
					path: 'pay',
					component: payList,
				},
				{
					path: 'messages',
					component: Messages
				},
				{
					path: 'storeup',
					component: Storeup
				},
				{
					path: 'news',
					component: News
				},
				{
					path: 'newsDetail',
					component: NewsDetail
				},
				{
					path: 'suguan',
					component: suguanList
				},
				{
					path: 'suguanDetail',
					component: suguanDetail
				},
				{
					path: 'suguanAdd',
					component: suguanAdd
				},
				{
					path: 'sushexinxi',
					component: sushexinxiList
				},
				{
					path: 'sushexinxiDetail',
					component: sushexinxiDetail
				},
				{
					path: 'sushexinxiAdd',
					component: sushexinxiAdd
				},
				{
					path: 'xuesheng',
					component: xueshengList
				},
				{
					path: 'xueshengDetail',
					component: xueshengDetail
				},
				{
					path: 'xueshengAdd',
					component: xueshengAdd
				},
				{
					path: 'baoxiuleixing',
					component: baoxiuleixingList
				},
				{
					path: 'baoxiuleixingDetail',
					component: baoxiuleixingDetail
				},
				{
					path: 'baoxiuleixingAdd',
					component: baoxiuleixingAdd
				},
				{
					path: 'sushebaoxiu',
					component: sushebaoxiuList
				},
				{
					path: 'sushebaoxiuDetail',
					component: sushebaoxiuDetail
				},
				{
					path: 'sushebaoxiuAdd',
					component: sushebaoxiuAdd
				},
				{
					path: 'susheweixiu',
					component: susheweixiuList
				},
				{
					path: 'susheweixiuDetail',
					component: susheweixiuDetail
				},
				{
					path: 'susheweixiuAdd',
					component: susheweixiuAdd
				},
				{
					path: 'sushehuodong',
					component: sushehuodongList
				},
				{
					path: 'sushehuodongDetail',
					component: sushehuodongDetail
				},
				{
					path: 'sushehuodongAdd',
					component: sushehuodongAdd
				},
				{
					path: 'huodongbaoming',
					component: huodongbaomingList
				},
				{
					path: 'huodongbaomingDetail',
					component: huodongbaomingDetail
				},
				{
					path: 'huodongbaomingAdd',
					component: huodongbaomingAdd
				},
				{
					path: 'susheweisheng',
					component: susheweishengList
				},
				{
					path: 'susheweishengDetail',
					component: susheweishengDetail
				},
				{
					path: 'susheweishengAdd',
					component: susheweishengAdd
				},
				{
					path: 'shuidianjiaofei',
					component: shuidianjiaofeiList
				},
				{
					path: 'shuidianjiaofeiDetail',
					component: shuidianjiaofeiDetail
				},
				{
					path: 'shuidianjiaofeiAdd',
					component: shuidianjiaofeiAdd
				},
				{
					path: 'fangkeshenbao',
					component: fangkeshenbaoList
				},
				{
					path: 'fangkeshenbaoDetail',
					component: fangkeshenbaoDetail
				},
				{
					path: 'fangkeshenbaoAdd',
					component: fangkeshenbaoAdd
				},
				{
					path: 'weiguifenlei',
					component: weiguifenleiList
				},
				{
					path: 'weiguifenleiDetail',
					component: weiguifenleiDetail
				},
				{
					path: 'weiguifenleiAdd',
					component: weiguifenleiAdd
				},
				{
					path: 'weiguidengji',
					component: weiguidengjiList
				},
				{
					path: 'weiguidengjiDetail',
					component: weiguidengjiDetail
				},
				{
					path: 'weiguidengjiAdd',
					component: weiguidengjiAdd
				},
				{
					path: 'tongzhixinxi',
					component: tongzhixinxiList
				},
				{
					path: 'tongzhixinxiDetail',
					component: tongzhixinxiDetail
				},
				{
					path: 'tongzhixinxiAdd',
					component: tongzhixinxiAdd
				},
				{
					path: 'newstype',
					component: newstypeList
				},
				{
					path: 'newstypeDetail',
					component: newstypeDetail
				},
				{
					path: 'newstypeAdd',
					component: newstypeAdd
				},
				{
					path: 'aboutus',
					component: aboutusList
				},
				{
					path: 'aboutusDetail',
					component: aboutusDetail
				},
				{
					path: 'aboutusAdd',
					component: aboutusAdd
				},
				{
					path: 'systemintro',
					component: systemintroList
				},
				{
					path: 'systemintroDetail',
					component: systemintroDetail
				},
				{
					path: 'systemintroAdd',
					component: systemintroAdd
				},
			]
		},
		{
			path: '/login',
			component: Login
		},
		{
			path: '/register',
			component: Register
		},
	]
})
