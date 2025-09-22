% load("xrs_all_work_1.mat");
l_t=1;%左上角范围
r_b=208854;%右下角范围，这里的是在遍历总厚度为5mm所得到的所有性能数据量
s_n=1;%表格的名称
count=1;%进行循环计数
A_raws=208854;%代表每一种材料对应的所有性能数据
A_raw_index=1;
c=3e8;
cnt=1;
%材料名称矩阵
low_m_n=[  %低质量分数材料
%      ["VAlC_650_20_e";"VAlC_650_20_ei";"VAlC_650_20_u";"VAlC_650_20_ui"];%1
%      ["VAlC_650_30_e";"VAlC_650_30_ei";"VAlC_650_30_u";"VAlC_650_30_ui"];%2
%      ["VAlC_650_70_e";"VAlC_650_70_ei";"VAlC_650_70_u";"VAlC_650_70_ui"];%3
%      ["VFeC_650_20_e";"VFeC_650_20_ei";"VFeC_650_20_u";"VFeC_650_20_ui"];%4
%      ["VFeC_650_30_e";"VFeC_650_30_ei";"VFeC_650_30_u";"VFeC_650_30_ui"];%5
%      ["VFeC_650_70_e";"VFeC_650_70_ei";"VFeC_650_70_u";"VFeC_650_70_ui"];%6
%      ["TangFe_650_20_e";"TangFe_650_20_ei";"TangFe_650_20_u";"TangFe_650_20_ui"];%7
%      ["TangFe_650_30_e";"TangFe_650_30_ei";"TangFe_650_30_u";"TangFe_650_30_ui"];%8
     ["TangFe_650_70_e";"TangFe_650_70_ei";"TangFe_650_70_u";"TangFe_650_70_ui"];%9
%      ["TiAlC_650_70_e";"TiAlC_650_70_ei";"TiAlC_650_70_u";"TiAlC_650_70_ui"];%10
%      ["TiFeC_650_70_e";"TiFeC_650_70_ei";"TiFeC_650_70_u";"TiFeC_650_70_ui"];%11
%      ["NbAlC_650_70_e";"NbAlC_650_70_ei";"NbAlC_650_70_u";"NbAlC_650_70_ui"];%12
%      ["NbFeC_650_70_e";"NbFeC_650_70_ei";"NbFeC_650_70_u";"NbFeC_650_70_ui"];%13
     ["TiAlC_650_70_e";"TiAlC_650_70_ei";"TiAlC_650_70_u";"TiAlC_650_70_ui"];%10
%      ["TiFeC_650_70_e";"TiFeC_650_70_ei";"TiFeC_650_70_u";"TiFeC_650_70_ui"];%10
     ["TiFeC_MW0_25_70_e";"TiFeC_MW0_25_70_ei";"TiFeC_MW0_25_70_u";"TiFeC_MW0_25_70_ui"];%10
     ["TiFeC_MW0_50_70_e";"TiFeC_MW0_50_70_ei";"TiFeC_MW0_50_70_u";"TiFeC_MW0_50_70_ui"];%10
     ["TiFeC_MW0_75_70_e";"TiFeC_MW0_75_70_ei";"TiFeC_MW0_75_70_u";"TiFeC_MW0_75_70_ui"];%10
     ["TiFeC_MW1_0_70_e";"TiFeC_MW1_0_70_ei";"TiFeC_MW1_0_70_u";"TiFeC_MW1_0_70_ui"];%10
     ["TiFeC_MW1_50_70_e";"TiFeC_MW1_50_70_ei";"TiFeC_MW1_50_70_u";"TiFeC_MW1_50_70_ui"];%10

   
     ];
middle_m_n=[
%      ["VAlC_650_20_e";"VAlC_650_20_ei";"VAlC_650_20_u";"VAlC_650_20_ui"];%10
%      ["VAlC_650_30_e";"VAlC_650_30_ei";"VAlC_650_30_u";"VAlC_650_30_ui"];%10
%      ["VAlC_650_70_e";"VAlC_650_70_ei";"VAlC_650_70_u";"VAlC_650_70_ui"];%10
%      ["VFeC_650_20_e";"VFeC_650_20_ei";"VFeC_650_20_u";"VFeC_650_20_ui"];%10
%      ["VFeC_650_30_e";"VFeC_650_30_ei";"VFeC_650_30_u";"VFeC_650_30_ui"];%10
%      ["VFeC_650_70_e";"VFeC_650_70_ei";"VFeC_650_70_u";"VFeC_650_70_ui"];%10
%      ["TangFe_650_20_e";"TangFe_650_20_ei";"TangFe_650_20_u";"TangFe_650_20_ui"];%10
%      ["TangFe_650_30_e";"TangFe_650_30_ei";"TangFe_650_30_u";"TangFe_650_30_ui"];%10
     ["TangFe_650_70_e";"TangFe_650_70_ei";"TangFe_650_70_u";"TangFe_650_70_ui"];%10
     ["TiAlC_650_70_e";"TiAlC_650_70_ei";"TiAlC_650_70_u";"TiAlC_650_70_ui"];%10
%      ["TiFeC_650_70_e";"TiFeC_650_70_ei";"TiFeC_650_70_u";"TiFeC_650_70_ui"];%10
     ["TiFeC_MW0_25_70_e";"TiFeC_MW0_25_70_ei";"TiFeC_MW0_25_70_u";"TiFeC_MW0_25_70_ui"];%10
     ["TiFeC_MW0_50_70_e";"TiFeC_MW0_50_70_ei";"TiFeC_MW0_50_70_u";"TiFeC_MW0_50_70_ui"];%10
     ["TiFeC_MW0_75_70_e";"TiFeC_MW0_75_70_ei";"TiFeC_MW0_75_70_u";"TiFeC_MW0_75_70_ui"];%10
     ["TiFeC_MW1_0_70_e";"TiFeC_MW1_0_70_ei";"TiFeC_MW1_0_70_u";"TiFeC_MW1_0_70_ui"];%10
     ["TiFeC_MW1_50_70_e";"TiFeC_MW1_50_70_ei";"TiFeC_MW1_50_70_u";"TiFeC_MW1_50_70_ui"];%10
%      ["NbAlC_650_70_e";"NbAlC_650_70_ei";"NbAlC_650_70_u";"NbAlC_650_70_ui"];%10
%      ["NbFeC_650_70_e";"NbFeC_650_70_ei";"NbFeC_650_70_u";"NbFeC_650_70_ui"];%10
    ];
high_m_n=[ %高质量分数材料
%      ["VAlC_650_20_e";"VAlC_650_20_ei";"VAlC_650_20_u";"VAlC_650_20_ui"];%10
%      ["VAlC_650_30_e";"VAlC_650_30_ei";"VAlC_650_30_u";"VAlC_650_30_ui"];%10
%      ["VAlC_650_70_e";"VAlC_650_70_ei";"VAlC_650_70_u";"VAlC_650_70_ui"];%10
%      ["VFeC_650_20_e";"VFeC_650_20_ei";"VFeC_650_20_u";"VFeC_650_20_ui"];%10
%      ["VFeC_650_30_e";"VFeC_650_30_ei";"VFeC_650_30_u";"VFeC_650_30_ui"];%10
%      ["VFeC_650_70_e";"VFeC_650_70_ei";"VFeC_650_70_u";"VFeC_650_70_ui"];%10
%      ["TangFe_650_20_e";"TangFe_650_20_ei";"TangFe_650_20_u";"TangFe_650_20_ui"];%10
%      ["TangFe_650_30_e";"TangFe_650_30_ei";"TangFe_650_30_u";"TangFe_650_30_ui"];%10
     ["TangFe_650_70_e";"TangFe_650_70_ei";"TangFe_650_70_u";"TangFe_650_70_ui"];%10
%      ["TiAlC_650_70_e";"TiAlC_650_70_ei";"TiAlC_650_70_u";"TiAlC_650_70_ui"];%10
%      ["TiFeC_650_70_e";"TiFeC_650_70_ei";"TiFeC_650_70_u";"TiFeC_650_70_ui"];%10
%      ["NbAlC_650_70_e";"NbAlC_650_70_ei";"NbAlC_650_70_u";"NbAlC_650_70_ui"];%10
%      ["NbFeC_650_70_e";"NbFeC_650_70_ei";"NbFeC_650_70_u";"NbFeC_650_70_ui"];%10
     ];

for low_count=1:7  %上层材料
    for middle_count=1:7
        for high_count=1:1 % 下层材料
            disp(count);
            A=strings(A_raws,12);
            for d_sum=1:0.1:5 %总厚度，单位mm
                 for d_u_m=(0:0.1:d_sum)   %这里是上层介质加中层介质的和厚度记为d_u_m
                    d1=(0:0.1:d_u_m).*0.001; %上层介质厚度，单位m
                    d1_p=d1.*1000;%转化为单位mm，便于后面画图和表格用
                    d2=(d_u_m.*0.001-d1);%中层介质厚度
                    d2_p=d2.*1000;%转化为单位mm
                    d3=(d_sum).*0.001-d1-d2;%下层介质厚度
                    d3_p=d3.*1000;
                    eps0=8.854*1e-12; %真空介电常数
                    mu0=4*pi*1e-7;%真空磁导率
                    eps1=(eval(low_m_n(4*(low_count-1)+1))-1i.*eval(low_m_n(4*(low_count-1)+2))).*eps0; %上层复介电
                    mu1=(eval(low_m_n(4*(low_count-1)+3))-1i.*eval(low_m_n(4*(low_count-1)+4))).*mu0;%上层复磁导
                    eps2=(eval(middle_m_n(4*(middle_count-1)+1))-1i.*eval(middle_m_n(4*(middle_count-1)+2))).*eps0; %上层复介电
                    mu2=(eval(middle_m_n(4*(middle_count-1)+3))-1i.*eval(middle_m_n(4*(middle_count-1)+4))).*mu0;%上层复磁导
                    eps3=(eval(high_m_n(4*(high_count-1)+1))-1i.*eval(high_m_n(4*(high_count-1)+2))).*eps0; %下层复介电
                    mu3=(eval(high_m_n(4*(high_count-1)+3))-1i.*eval(high_m_n(4*(high_count-1)+4))).*mu0;%下层复磁导
                    gamma1=1j.*2.*pi.*frequency.*sqrt(mu1.*eps1);%上层传播常数
                    gamma2=1j.*2.*pi.*frequency.*sqrt(mu2.*eps2);%中层传播常数
                    gamma3=1j.*2.*pi.*frequency.*sqrt(mu3.*eps3);%下层传播常数
                    %介电矩阵 从第一列到第三列，分别为 自由空间，介质1，介质2
                    eps=zeros(501,4);
                    eps(:,1)=eps0;
                    eps(:,2)=eps1;
                    eps(:,3)=eps2;
                    eps(:,4)=eps3;
                    %磁导率矩阵 从第一列到第三列，分别为 自由空间，介质1，介质2
                    mu=zeros(501,4);
                    mu(:,1)=mu0;
                    mu(:,2)=mu1;
                    mu(:,3)=mu2;
                    mu(:,4)=mu3;
                    
                    %折射率矩阵，用以求入射角
                    n=zeros(501,4); 
                    n(:,1)=1; 
                    n(:,2)=c.*sqrt(mu1.*eps1);
                    n(:,3)=c.*sqrt(mu2.*eps2);
                    n(:,4)=c.*sqrt(mu3.*eps3);
                    for theta0=0:10:80
                        %入射角矩阵
                        theta=zeros(501,4); 
                        theta(:,1)=theta0/180*pi;%入射x角转化为弧度制
                        for t=1:3
                            theta(:,t+1)=asin(sin(theta(:,t)).*n(:,t)./n(:,t+1));
                        end
                        
                        % TE波
                        z0_te=sqrt(mu0./eps0)./cos(theta(:,1));%真空特征阻抗
                        z1_te=sqrt(mu1./eps1)./cos(theta(:,2));%上层特征阻抗
                        z2_te=sqrt(mu2./eps2)./cos(theta(:,3));%中层特征阻抗
                        z3_te=sqrt(mu3./eps3)./cos(theta(:,4));%下层特征阻抗
                        zi3_te=z3_te.*tanh(gamma3.*d3);
                        zi2_te=z2_te.*(zi3_te+z2_te.*tanh(gamma2.*d2))./(z2_te+zi3_te.*tanh(gamma2.*d2));
                        zi1_te=z1_te.*(zi2_te+z1_te.*tanh(gamma1.*d1))./(z1_te+zi2_te.*tanh(gamma1.*d1));%上层输入阻抗
                        Gamma_te=(zi1_te-z0_te)./(zi1_te+z0_te);%反射系数
                        RL_te=20.*log10(abs(Gamma_te));%反射损耗
                        

                        %TM波
                        z0_tm=sqrt(mu0./eps0).*cos(theta(:,1));%真空特征阻抗
                        z1_tm=sqrt(mu1./eps1).*cos(theta(:,2));%上层特征阻抗
                        z2_tm=sqrt(mu2./eps2).*cos(theta(:,3));%中层特征阻抗
                        z3_tm=sqrt(mu3./eps3).*cos(theta(:,4));
                        zi3_tm=z3_tm.*tanh(gamma3.*d3);
                        zi2_tm=z2_tm.*(zi3_tm+z2_tm.*tanh(gamma2.*d2))./(z2_tm+zi3_tm.*tanh(gamma2.*d2));
                        zi1_tm=z1_tm.*(zi2_tm+z1_tm.*tanh(gamma1.*d1))./(z1_tm+zi2_tm.*tanh(gamma1.*d1));%上层输入阻抗
                        Gamma_tm=(zi1_tm-z0_tm)./(zi1_tm+z0_tm);%反射系数
                        RL_tm=20.*log10(abs(Gamma_tm));%反射损耗
                        
                        % 带宽连续性判断   0表示间断，1表示连续
                        for k=1:length(d1) 
                            % 每一厚度的RL数组
                            arr_te = RL_te(:,k);
                            arr_tm = RL_tm(:,k);
                            % 获取小于 -10 的逻辑索引
                            lessThanNegativeTen_te = arr_te < -10;
                            lessThanNegativeTen_tm = arr_tm < -10;
                            % 判断小于 -10 的点是否连续
                            diffIndices_te = diff(find(lessThanNegativeTen_te));
                            diffIndices_tm = diff(find(lessThanNegativeTen_tm));
                            % 如果所有小于 -10 的点在一个区间且没有大于 -10 的数
                            if isempty(find(diffIndices_te > 1, 1))
                                continu_te=1;
                            else
                                continu_te=0;
                            end
                            if isempty(find(diffIndices_tm > 1, 1))
                                continu_tm=1;
                            else
                                continu_tm=0;
                            end
                            combination_name=low_m_n(4*(low_count-1)+1)+"|"+middle_m_n(4*(middle_count-1)+1)+"|"+high_m_n(4*(high_count-1)+1);
                            A(A_raw_index,:)=[combination_name,d_sum,d1_p(k),d2_p(k),d3_p(k),theta0,sum(RL_te(:,k)<=-10)*0.032,min(RL_te(:,k)),continu_te,sum(RL_tm(:,k)<=-10)*0.032,min(RL_tm(:,k)),continu_tm];
                            A_raw_index=A_raw_index+1;
                            cnt=cnt+1;
                        end
                    end
                end
            end
                A_raw_index=1;
                if r_b>1048576
                   s_n=s_n+1;
                   l_t=1;%左上角范围
                   r_b=208854;%右下角范围
                end
                left_top="A"+num2str(l_t);
                right_bottom="L"+num2str(r_b);
                sheetname="sheet"+num2str(s_n);
                xlswrite("C:\Users\administer\Desktop\带宽性能集(上中随机TiFeC_下层羰基铁_2025.4.5).xlsx",A,sheetname,left_top+":"+right_bottom);
                l_t=l_t+208854;%
                %这个是对总厚度从1mm到5mm使用的  ，在更改总厚度时，这里相应要改变
                r_b=r_b+208854;
                count=count+1;
    
    
            
            
        end
    end    
end




