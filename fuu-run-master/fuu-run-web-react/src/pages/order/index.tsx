import { PageContainer } from '@ant-design/pro-layout';
import { useRef, useState, useEffect } from 'react';
import type { ActionType } from '@ant-design/pro-table';
import { Button, Tag, message, Tabs, Input, Spin, Empty } from 'antd';
import { listUser as listOrders } from '@/services/test-swagger/orderController';
import { SearchOutlined } from '@ant-design/icons';
import dayjs from 'dayjs';
import relativeTime from 'dayjs/plugin/relativeTime';
import 'dayjs/locale/zh-cn';
import { history } from 'umi';

// 配置dayjs
import ProTable from '@ant-design/pro-table';
dayjs.extend(relativeTime);
dayjs.locale('zh-cn');

const { TabPane } = Tabs;

const OrderList: React.FC = () => {
  const actionRef = useRef<ActionType>();
  const [activeTab, setActiveTab] = useState<string>('all');
  const [searchText, setSearchText] = useState<string>('');
  const [loading, setLoading] = useState<boolean>(true);
  const [orders, setOrders] = useState<API.OrderMain[]>([]);
  const [total, setTotal] = useState<number>(0);

  // 查看详情
  const handleViewDetail = (orderId: string) => {
    history.push(`/order/detail/${orderId}`);
  };

  // 获取订单列表
  const fetchOrders = async () => {
    setLoading(true);
    try {
      const response = await listOrders({
        pageQuery: {
          pageSize: 10,
          pageNum: 1,
        },
        orderQuery: {
          status: activeTab === 'pending' ? 1 : undefined,
          id: searchText ? searchText : undefined,
        },
      });
      
      if (response.code === 200) {
        const formattedOrders = response.rows?.map(order => ({
          ...order,
          timeAgo: dayjs(order.createTime).fromNow(),
        })) || [];
        
        setOrders(formattedOrders);
        setTotal(response.total || 0);
      }
    } catch (error) {
      message.error('获取订单列表失败，请重试');
    } finally {
      setLoading(false);
    }
  };

  // 初始加载和标签页切换时获取订单
  useEffect(() => {
    fetchOrders();
  }, [activeTab, searchText]);

  // 获取服务类型标签
  const getServiceTypeTag = (serviceType: number) => {
    const tags = {
      0: { color: '#e9f7ff', textColor: '#248fce', text: '帮取送' },
      1: { color: '#f9e2c0', textColor: '#ef940d', text: '帮买' },
      2: { color: '#f9dfff', textColor: '#e077ec', text: '万能帮' },
    };
    const tag = tags[serviceType as keyof typeof tags] || { color: '#f0f0f0', textColor: '#666', text: '未知' };
    return (
      <Tag style={{ backgroundColor: tag.color, color: tag.textColor }}>
        {tag.text}
      </Tag>
    );
  };

  // 获取订单状态
  const getOrderStatus = (status: number) => {
    const statusMap = {
      0: '待支付',
      1: '待接单',
      2: '进行中',
      3: '已送达',
      4: '已取消',
      10: '已完成',
      11: '已申诉',
    };
    return statusMap[status as keyof typeof statusMap] || '未知状态';
  };

  // 渲染订单卡片
  const renderOrderCard = (order: API.OrderMain) => {
    return (
      <div key={order.id} className="order-card">
        <div className="order-header">
          {getServiceTypeTag(order.serviceType)}
          <span className="order-tag">{order.tag}</span>
          <span className="order-status">{getOrderStatus(order.status)}</span>
        </div>
        
        <div className="order-address">
          <div className="address-item">
            <span className="address-icon">📍</span>
            <span className="address-text">
              {order.startAddress?.title}{order.startAddress?.detail}
            </span>
          </div>
          <div className="address-item">
            <span className="address-icon">📌</span>
            <span className="address-text">
              {order.endAddress?.title}{order.endAddress?.detail}
            </span>
          </div>
        </div>
        
        <div className="order-footer">
          <span className="order-time">{order.timeAgo}</span>
          <div className="order-actions">
            <span className="order-amount">¥{order.totalAmount}</span>
            <Button 
              type="primary" 
              size="small" 
              onClick={() => handleViewDetail(order.id)}
            >
              查看详情
            </Button>
          </div>
        </div>
      </div>
    );
  };

  return (
    <PageContainer>
      <div style={{ marginBottom: 16, display: 'flex', justifyContent: 'flex-end', alignItems: 'center' }}>
        <Input
          placeholder="搜索订单号"
          prefix={<SearchOutlined />}
          style={{ width: 200 }}
          value={searchText}
          onChange={(e) => setSearchText(e.target.value)}
        />
      </div>

      <Tabs 
        activeKey={activeTab} 
        onChange={setActiveTab}
        style={{ marginBottom: 16 }}
      >
        <TabPane tab="全部订单" key="all" />
        <TabPane tab="待接单" key="pending" />
      </Tabs>

      <div className="order-list">
        <Spin spinning={loading}>
          {loading ? null : orders.length > 0 ? (
            orders.map(renderOrderCard)
          ) : (
            <Empty description="暂无订单" />
          )}
        </Spin>
      </div>

      <style jsx>{`
        .order-list {
          background-color: #f8f8f8;
          padding: 16px;
          border-radius: 8px;
        }
        
        .order-card {
          background-color: #fff;
          border-radius: 8px;
          padding: 16px;
          margin-bottom: 16px;
          box-shadow: 0 2px 8px rgba(0, 0, 0, 0.08);
        }
        
        .order-header {
          display: flex;
          align-items: center;
          margin-bottom: 12px;
        }
        
        .order-tag {
          margin-left: 8px;
          color: #1890ff;
          font-size: 14px;
        }
        
        .order-status {
          margin-left: auto;
          font-size: 14px;
          font-weight: 500;
        }
        
        .order-address {
          margin-bottom: 12px;
        }
        
        .address-item {
          display: flex;
          align-items: flex-start;
          margin-bottom: 8px;
          font-size: 14px;
          color: #333;
        }
        
        .address-icon {
          margin-right: 8px;
          font-size: 16px;
        }
        
        .address-text {
          flex: 1;
          line-height: 1.5;
        }
        
        .order-footer {
          display: flex;
          justify-content: space-between;
          align-items: center;
          padding-top: 12px;
          border-top: 1px solid #f0f0f0;
        }
        
        .order-time {
          font-size: 12px;
          color: #999;
        }
        
        .order-actions {
          display: flex;
          align-items: center;
        }
        
        .order-amount {
          margin-right: 12px;
          font-size: 16px;
          font-weight: 500;
          color: #ff4d4f;
        }
      `}</style>
    </PageContainer>
  );
};

export default OrderList;
