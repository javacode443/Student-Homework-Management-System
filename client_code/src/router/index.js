import { createRouter, createWebHashHistory } from 'vue-router'
import index from '../views'
import home from '../views/pages/home.vue'
import login from '../views/pages/login.vue'
import xueshengList from '@/views/pages/xuesheng/list'
import xueshengDetail from '@/views/pages/xuesheng/formModel'
import xueshengAdd from '@/views/pages/xuesheng/formAdd'
import xueshengRegister from '@/views/pages/xuesheng/register'
import xueshengCenter from '@/views/pages/xuesheng/center'
import jiaoshiList from '@/views/pages/jiaoshi/list'
import jiaoshiDetail from '@/views/pages/jiaoshi/formModel'
import jiaoshiAdd from '@/views/pages/jiaoshi/formAdd'
import zuoyeList from '@/views/pages/zuoye/list'
import zuoyeDetail from '@/views/pages/zuoye/formModel'
import zuoyeAdd from '@/views/pages/zuoye/formAdd'
import storeupList from '@/views/pages/storeup/list'
import tijiaozuoyeList from '@/views/pages/tijiaozuoye/list'
import tijiaozuoyeDetail from '@/views/pages/tijiaozuoye/formModel'
import tijiaozuoyeAdd from '@/views/pages/tijiaozuoye/formAdd'
import zuoyepigaiList from '@/views/pages/zuoyepigai/list'
import zuoyepigaiDetail from '@/views/pages/zuoyepigai/formModel'
import zuoyepigaiAdd from '@/views/pages/zuoyepigai/formAdd'

const routes = [{
		path: '/',
		redirect: '/index/home'
	},
	{
		path: '/index',
		component: index,
		children: [{
			path: 'home',
			component: home
		}
		, {
			path: 'xueshengList',
			component: xueshengList
		}, {
			path: 'xueshengDetail',
			component: xueshengDetail
		}, {
			path: 'xueshengAdd',
			component: xueshengAdd
		}
		, {
			path: 'xueshengCenter',
			component: xueshengCenter
		}
		, {
			path: 'jiaoshiList',
			component: jiaoshiList
		}, {
			path: 'jiaoshiDetail',
			component: jiaoshiDetail
		}, {
			path: 'jiaoshiAdd',
			component: jiaoshiAdd
		}
		, {
			path: 'zuoyeList',
			component: zuoyeList
		}, {
			path: 'zuoyeDetail',
			component: zuoyeDetail
		}, {
			path: 'zuoyeAdd',
			component: zuoyeAdd
		}
		, {
			path: 'storeupList',
			component: storeupList
		}
		, {
			path: 'tijiaozuoyeList',
			component: tijiaozuoyeList
		}, {
			path: 'tijiaozuoyeDetail',
			component: tijiaozuoyeDetail
		}, {
			path: 'tijiaozuoyeAdd',
			component: tijiaozuoyeAdd
		}
		, {
			path: 'zuoyepigaiList',
			component: zuoyepigaiList
		}, {
			path: 'zuoyepigaiDetail',
			component: zuoyepigaiDetail
		}, {
			path: 'zuoyepigaiAdd',
			component: zuoyepigaiAdd
		}
		]
	},
	{
		path: '/login',
		component: login
	}
	,{
		path: '/xueshengRegister',
		component: xueshengRegister
	}
]

const router = createRouter({
  history: createWebHashHistory(process.env.BASE_URL),
  routes
})

export default router
