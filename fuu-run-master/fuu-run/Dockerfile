# 使用Maven作为构建环境
FROM maven:3.8.5-openjdk-8 as build

# 设置工作目录
WORKDIR /app

# 复制pom.xml和所有模块的pom.xml
COPY pom.xml ./
COPY fuu-admin/pom.xml ./fuu-admin/
COPY fuu-framework/pom.xml ./fuu-framework/
COPY fuu-system/pom.xml ./fuu-system/
COPY fuu-order/pom.xml ./fuu-order/
COPY fuu-common/pom.xml ./fuu-common/
COPY fuu-oss/pom.xml ./fuu-oss/

# 下载依赖
RUN mvn dependency:go-offline -B -Dmaven.repo.local=./m2/repository

# 复制所有项目文件
COPY fuu-admin ./fuu-admin
COPY fuu-framework ./fuu-framework
COPY fuu-system ./fuu-system
COPY fuu-order ./fuu-order
COPY fuu-common ./fuu-common
COPY fuu-oss ./fuu-oss

# 构建项目
RUN mvn clean package -DskipTests -B -Dmaven.repo.local=./m2/repository

# 使用OpenJDK作为运行环境
FROM openjdk:8-jre-alpine

# 设置工作目录
WORKDIR /app

# 复制构建好的jar文件
COPY --from=build /app/fuu-admin/target/fuu-admin.jar ./

# 暴露端口
EXPOSE 8081

# 启动应用
CMD ["java", "-jar", "fuu-admin.jar"]
