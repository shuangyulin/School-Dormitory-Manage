export default {
	baseUrl: 'http://localhost:8080/ssm45ox8355/',
	name: '/ssm45ox8355',
	indexNav: [
		{
			name: '宿舍活动',
			url: '/index/sushehuodong',
		},
		{
			name: '公告栏',
			url: '/index/news'
		},
		{
			name: '留言板',
			url: '/index/messages'
		},
	],
	cateList: [
		{
			name: '公告栏',
			refTable: 'newstype',
			refColumn: 'typename',
		},
	]
}
