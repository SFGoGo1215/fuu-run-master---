import { PageContainer } from '@ant-design/pro-components';
import { Card, Carousel, Grid, Typography, Space, theme } from 'antd';
import React, { useEffect, useState } from 'react';
import { DownOutlined } from '@ant-design/icons';
import { getCarouselImages } from '@/services/test-swagger/loginController';

const { Title, Paragraph } = Typography;
const { useToken } = theme;

// Mock data for carousel
const carouselImages = [
  'http://static.singoval.com/karrecy-fuu-run/2025/03/06/bab257d740f14abbbcd1e605a131cce1png',
  'http://static.singoval.com/karrecy-fuu-run/2025/03/06/aa76e46925d64c8480a354545148d153jpg',
];

// Mock data for weather
const mockWeather = {
  weather: '晴天',
  temperature: '25',
};

// Mock data for school
const mockSchool = {
  name: '选择校区',
  adcode: '110101',
};

const Index: React.FC = () => {
  const { token } = useToken();
  const [list, setList] = useState<string[]>(carouselImages);
  const [weather, setWeather] = useState(mockWeather);
  const [currSchool, setCurrSchool] = useState(mockSchool);

  // Fetch carousel data
  useEffect(() => {
    getCarouselImages().then(res => {
      if (res.data) {
        setList(res.data);
      }
    }).catch(error => {
      console.error('Failed to fetch carousel images:', error);
    });
  }, []);

  // Simulate fetching weather data
  useEffect(() => {
    // In a real app, this would be an API call
    // getWeatherByAdcode(currSchool.adcode).then(res => {
    //   setWeather(res.data);
    // });
    console.log('Weather data loaded');
  }, [currSchool]);

  // Simulate fetching school data from store
  useEffect(() => {
    // In a real app, this would be from a global state management
    console.log('School data loaded');
  }, []);

  // Handle school selection
  const goToSelectSchool = () => {
    console.log('Navigate to school selection');
    // In a real app, this would be a navigation to school selection page
  };

  // Handle order type navigation
  const toOrderQusong = () => {
    console.log('Navigate to 帮取/帮送 order page');
    // In a real app, this would be a navigation to the corresponding order page
  };

  const toOrderBangmai = () => {
    console.log('Navigate to 帮买 order page');
    // In a real app, this would be a navigation to the corresponding order page
  };

  const toOrderWanneg = () => {
    console.log('Navigate to 万能 order page');
    // In a real app, this would be a navigation to the corresponding order page
  };

  // Grid items for services
  const gridItems = [
    {
      text: '帮取',
      icon: '/static/index/qu.jpg',
      onClick: toOrderQusong,
    },
    {
      text: '帮送',
      icon: '/static/index/song.jpg',
      onClick: toOrderQusong,
    },
    {
      text: '帮买',
      icon: '/static/index/mai.jpg',
      onClick: toOrderBangmai,
    },
    {
      text: '万能',
      icon: '/static/index/wan.jpg',
      onClick: toOrderWanneg,
    },
  ];

  return (
    <div style={{ minHeight: '100vh', backgroundColor: '#f7f8fa' }}>
      {/* Navbar */}
      <div style={{ 
        position: 'fixed', 
        top: 0, 
        left: 0, 
        right: 0, 
        backgroundColor: 'rgba(255, 255, 255, 0.95)',
        backdropFilter: 'blur(10px)',
        boxShadow: '0 1px 10px rgba(0, 0, 0, 0.05)',
        padding: '12px 24px',
        zIndex: 1000,
        display: 'flex',
        justifyContent: 'space-between',
        alignItems: 'center'
      }}>
        <div 
          onClick={goToSelectSchool} 
          style={{ 
            display: 'flex', 
            alignItems: 'center', 
            width: 120, 
            overflow: 'hidden',
            color: 'black',
            cursor: 'pointer'
          }}
        >
          <span style={{ fontSize: 16, whiteSpace: 'nowrap', overflow: 'hidden', textOverflow: 'ellipsis' }}>
            {currSchool.name}
          </span>
          <DownOutlined style={{ fontSize: 12, marginLeft: 4 }} />
        </div>
        
        <div style={{ display: 'flex', alignItems: 'center' }}>
          <img 
            style={{ width: 18, height: 18, verticalAlign: 'sub' }} 
            src={`/static/weather/${weather.weather}.png`} 
            alt="Weather"
          />
          <span style={{ marginLeft: 4 }}>{weather.temperature}°</span>
        </div>
      </div>

      {/* Main content */}
      <div style={{ marginTop: 64, padding: 16 }}>
        {/* Carousel */}
        <Carousel 
          autoplay 
          autoplaySpeed={3000} 
          style={{ 
            marginBottom: 16, 
            borderRadius: 12, 
            overflow: 'hidden',
            boxShadow: '0 4px 12px rgba(0, 0, 0, 0.08)'
          }}
        >
          {list.map((item, index) => (
            <div key={index}>
              <img 
                src={item} 
                alt={`Carousel ${index}`} 
                style={{ width: '100%', height: 200, objectFit: 'cover' }}
              />
            </div>
          ))}
        </Carousel>

        {/* Service Grid */}
        <div style={{ 
          display: 'grid', 
          gridTemplateColumns: 'repeat(2, 1fr)', 
          gap: 16,
          marginBottom: 16, 
          backgroundColor: '#fff',
          borderRadius: 12,
          padding: 16,
          boxShadow: '0 2px 10px rgba(0, 0, 0, 0.05)'
        }}>
          {gridItems.map((item, index) => (
            <div
              key={index} 
              onClick={item.onClick}
              style={{ 
                display: 'flex', 
                flexDirection: 'column', 
                alignItems: 'center',
                cursor: 'pointer',
                transition: 'all 0.3s ease',
                padding: 16
              }}
              onMouseDown={(e) => {
                e.currentTarget.style.transform = 'scale(0.95)';
              }}
              onMouseUp={(e) => {
                e.currentTarget.style.transform = 'scale(1)';
              }}
              onMouseLeave={(e) => {
                e.currentTarget.style.transform = 'scale(1)';
              }}
            >
              <img 
                src={item.icon} 
                alt={item.text} 
                style={{ 
                  width: 55, 
                  height: 55, 
                  borderRadius: 12,
                  boxShadow: '0 4px 8px rgba(0, 0, 0, 0.08)',
                  marginBottom: 8,
                  transition: 'all 0.3s ease'
                }}
                onMouseEnter={(e) => {
                  e.currentTarget.style.transform = 'translateY(-2px)';
                  e.currentTarget.style.boxShadow = '0 6px 12px rgba(0, 0, 0, 0.12)';
                }}
                onMouseLeave={(e) => {
                  e.currentTarget.style.transform = 'translateY(0)';
                  e.currentTarget.style.boxShadow = '0 4px 8px rgba(0, 0, 0, 0.08)';
                }}
              />
              <span style={{ fontSize: 15, fontWeight: 500, color: '#333' }}>{item.text}</span>
          </div>
          ))}
        </div>
      </div>
    </div>
  );
};

export default Index;