	import {
		createRouter,
		createWebHashHistory
	} from 'vue-router'
	import xuesheng from '@/views/xuesheng/list'
	import zuoyepigai from '@/views/zuoyepigai/list'
	import tijiaozuoye from '@/views/tijiaozuoye/list'
	import jiaoshi from '@/views/jiaoshi/list'
	import storeup from '@/views/storeup/list'
	import config from '@/views/config/list'
	import zuoye from '@/views/zuoye/list'
	import users from '@/views/users/list'
	import jiaoshiRegister from '@/views/jiaoshi/register'
	import jiaoshiCenter from '@/views/jiaoshi/center'

export const routes = [{
		path: '/login',
		name: 'login',
		component: () => import('../views/login.vue')
	},{
		path: '/',
		name: '首页',
		component: () => import('../views/index'),
		children: [{
			path: '/',
			name: '首页',
			component: () => import('../views/HomeView.vue'),
			meta: {
				affix: true
			}
		}, {
			path: '/updatepassword',
			name: '修改密码',
			component: () => import('../views/updatepassword.vue')
		}
		
		,{
			path: '/jiaoshiCenter',
			name: '教师个人中心',
			component: jiaoshiCenter
		}
		,{
			path: '/xuesheng',
			name: '学生',
			component: xuesheng
		}
		,{
			path: '/zuoyepigai',
			name: '作业批改',
			component: zuoyepigai
		}
		,{
			path: '/tijiaozuoye',
			name: '提交作业',
			component: tijiaozuoye
		}
		,{
			path: '/jiaoshi',
			name: '教师',
			component: jiaoshi
		}
		,{
			path: '/storeup',
			name: '我的收藏',
			component: storeup
		}
		,{
			path: '/config',
			name: '轮播图',
			component: config
		}
		,{
			path: '/zuoye',
			name: '作业',
			component: zuoye
		}
		,{
			path: '/users',
			name: '管理员',
			component: users
		}
		]
	},
	{
		path: '/jiaoshiRegister',
		name: '教师注册',
		component: jiaoshiRegister
	},
]

const router = createRouter({
	history: createWebHashHistory(process.env.BASE_URL),
	routes
})

export default router
