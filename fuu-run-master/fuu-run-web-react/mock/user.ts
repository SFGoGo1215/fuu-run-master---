import { Request, Response } from 'express';

const waitTime = (time: number = 100) => {
  return new Promise((resolve) => {
    setTimeout(() => {
      resolve(true);
    }, time);
  });
};

async function getFakeCaptcha(req: Request, res: Response) {
  await waitTime(2000);
  return res.json('captcha-xxx');
}

const { ANT_DESIGN_PRO_ONLY_DO_NOT_USE_IN_YOUR_PRODUCTION } = process.env;

/**
 * 当前用户的权限，如果为空代表没登录
 * current user access， if is '', user need login
 * 如果是 pro 的预览，默认是有权限的
 */
let access = ANT_DESIGN_PRO_ONLY_DO_NOT_USE_IN_YOUR_PRODUCTION === 'site' ? 'admin' : '';

const getAccess = () => {
  return access;
};

// 代码中会兼容本地 service mock 以及部署站点的静态数据
export default {
  // 支持值为 Object 和 Array
  'GET /api/currentUser': (req: Request, res: Response) => {
    if (!getAccess()) {
      res.status(401).send({
        data: {
          isLogin: false,
        },
        errorCode: '401',
        errorMessage: '请先登录！',
        success: true,
      });
      return;
    }
    res.send({
      success: true,
      data: {
        name: 'Serati Ma',
        avatar: 'https://gw.alipayobjects.com/zos/antfincdn/XAosXuNZyF/BiazfanxmamNRoxxVxka.png',
        userid: '00000001',
        email: 'antdesign@alipay.com',
        signature: '海纳百川，有容乃大',
        title: '交互专家',
        group: '蚂蚁金服－某某某事业群－某某平台部－某某技术部－UED',
        tags: [
          {
            key: '0',
            label: '很有想法的',
          },
          {
            key: '1',
            label: '专注设计',
          },
          {
            key: '2',
            label: '辣~',
          },
          {
            key: '3',
            label: '大长腿',
          },
          {
            key: '4',
            label: '川妹子',
          },
          {
            key: '5',
            label: '海纳百川',
          },
        ],
        notifyCount: 12,
        unreadCount: 11,
        country: 'China',
        access: getAccess(),
        geographic: {
          province: {
            label: '浙江省',
            key: '330000',
          },
          city: {
            label: '杭州市',
            key: '330100',
          },
        },
        address: '西湖区工专路 77 号',
        phone: '0752-268888888',
      },
    });
  },
  // GET POST 可省略
  'GET /api/users': [
    {
      key: '1',
      name: 'John Brown',
      age: 32,
      address: 'New York No. 1 Lake Park',
    },
    {
      key: '2',
      name: 'Jim Green',
      age: 42,
      address: 'London No. 1 Lake Park',
    },
    {
      key: '3',
      name: 'Joe Black',
      age: 32,
      address: 'Sidney No. 1 Lake Park',
    },
  ],
  'POST /api/login/account': async (req: Request, res: Response) => {
    const { password, username, type } = req.body;
    await waitTime(2000);
    if (password === 'ant.design' && username === 'admin') {
      res.send({
        status: 'ok',
        type,
        currentAuthority: 'admin',
      });
      access = 'admin';
      return;
    }
    if (password === 'ant.design' && username === 'user') {
      res.send({
        status: 'ok',
        type,
        currentAuthority: 'user',
      });
      access = 'user';
      return;
    }
    if (type === 'mobile') {
      res.send({
        status: 'ok',
        type,
        currentAuthority: 'admin',
      });
      access = 'admin';
      return;
    }

    res.send({
      status: 'error',
      type,
      currentAuthority: 'guest',
    });
    access = 'guest';
  },
  'POST /api/login/outLogin': (req: Request, res: Response) => {
    access = '';
    res.send({ data: {}, success: true });
  },
  'POST /api/register': (req: Request, res: Response) => {
    res.send({ status: 'ok', currentAuthority: 'user', success: true });
  },
  'GET /api/500': (req: Request, res: Response) => {
    res.status(500).send({
      timestamp: 1513932555104,
      status: 500,
      error: 'error',
      message: 'error',
      path: '/base/category/list',
    });
  },
  // Carousel API mock
  'GET /dev/carousel': (req: Request, res: Response) => {
    res.send({
      data: [
        'http://static.singoval.com/karrecy-fuu-run/2025/03/06/bab257d740f14abbbcd1e605a131cce1png',
        'http://static.singoval.com/karrecy-fuu-run/2025/03/06/aa76e46925d64c8480a354545148d153jpg',
      ],
      success: true,
    });
  },
  // Order list API mock
  'GET /dev/order/order/list/user': (req: Request, res: Response) => {
    const orderQuery = req.query.orderQuery;
    let status: string | undefined;
    if (typeof orderQuery === 'string') {
      try {
        const parsed = JSON.parse(orderQuery);
        status = parsed.status;
      } catch {
        status = undefined;
      }
    }
    
    // Mock order data
    const mockOrders = [
      {
        id: '1234567890',
        serviceType: 0,
        tag: '普通',
        status: 1,
        startAddress: {
          title: '学生宿舍A栋',
          detail: '3号楼412室'
        },
        endAddress: {
          title: '学校超市',
          detail: '入口左侧收银台'
        },
        totalAmount: 15.50,
        createTime: new Date(Date.now() - 3600000).toISOString(),
        timeAgo: '1小时前'
      },
      {
        id: '0987654321',
        serviceType: 1,
        tag: '加急',
        status: 10,
        startAddress: {
          title: '图书馆',
          detail: '一楼大厅'
        },
        endAddress: {
          title: '教师公寓',
          detail: '5号楼201室'
        },
        totalAmount: 25.00,
        createTime: new Date(Date.now() - 86400000).toISOString(),
        timeAgo: '1天前'
      },
      {
        id: '1122334455',
        serviceType: 2,
        tag: '普通',
        status: 2,
        startAddress: {
          title: '食堂',
          detail: '二楼餐厅'
        },
        endAddress: {
          title: '实验楼',
          detail: '302实验室'
        },
        totalAmount: 20.00,
        createTime: new Date(Date.now() - 1800000).toISOString(),
        timeAgo: '30分钟前'
      },
      {
        id: '2233445566',
        serviceType: 0,
        tag: '普通',
        status: 1,
        startAddress: {
          title: '学生宿舍B栋',
          detail: '7号楼503室'
        },
        endAddress: {
          title: '学校门口快递站',
          detail: '中通快递柜'
        },
        totalAmount: 12.00,
        createTime: new Date(Date.now() - 7200000).toISOString(),
        timeAgo: '2小时前'
      }
    ];
    
    // Filter orders by status if provided
    const filteredOrders = status ? mockOrders.filter(order => order.status === parseInt(status as string)) : mockOrders;
    
    res.send({
      code: 200,
      rows: filteredOrders,
      total: filteredOrders.length,
      success: true
    });
  },
  'GET /api/404': (req: Request, res: Response) => {
    res.status(404).send({
      timestamp: 1513932643431,
      status: 404,
      error: 'Not Found',
      message: 'No message available',
      path: '/base/category/list/2121212',
    });
  },
  'GET /api/403': (req: Request, res: Response) => {
    res.status(403).send({
      timestamp: 1513932555104,
      status: 403,
      error: 'Forbidden',
      message: 'Forbidden',
      path: '/base/category/list',
    });
  },
  'GET /api/401': (req: Request, res: Response) => {
    res.status(401).send({
      timestamp: 1513932555104,
      status: 401,
      error: 'Unauthorized',
      message: 'Unauthorized',
      path: '/base/category/list',
    });
  },

  'GET  /api/login/captcha': getFakeCaptcha,
};
