%材料名称矩阵

high_m_n=[ %高质量分数材料%%下层
     ["VAlC_650_20_e";"VAlC_650_20_ei";"VAlC_650_20_u";"VAlC_650_20_ui"];%1
     ["VAlC_650_30_e";"VAlC_650_30_ei";"VAlC_650_30_u";"VAlC_650_30_ui"];%2
     ["VAlC_650_70_e";"VAlC_650_70_ei";"VAlC_650_70_u";"VAlC_650_70_ui"];%3
     ["VFeC_650_20_e";"VFeC_650_20_ei";"VFeC_650_20_u";"VFeC_650_20_ui"];%4
     ["VFeC_650_30_e";"VFeC_650_30_ei";"VFeC_650_30_u";"VFeC_650_30_ui"];%5
     ["VFeC_650_70_e";"VFeC_650_70_ei";"VFeC_650_70_u";"VFeC_650_70_ui"];%6
     ["TangFe_650_20_e";"TangFe_650_20_ei";"TangFe_650_20_u";"TangFe_650_20_ui"];%7
     ["TangFe_650_30_e";"TangFe_650_30_ei";"TangFe_650_30_u";"TangFe_650_30_ui"];%8
     ["TangFe_650_70_e";"TangFe_650_70_ei";"TangFe_650_70_u";"TangFe_650_70_ui"];%9
     ["TiAlC_650_70_e";"TiAlC_650_70_ei";"TiAlC_650_70_u";"TiAlC_650_70_ui"];%10
     ["TiFeC_650_70_e";"TiFeC_650_70_ei";"TiFeC_650_70_u";"TiFeC_650_70_ui"];%11
     ["NbAlC_650_70_e";"NbAlC_650_70_ei";"NbAlC_650_70_u";"NbAlC_650_70_ui"];%12
     ["NbFeC_650_70_e";"NbFeC_650_70_ei";"NbFeC_650_70_u";"NbFeC_650_70_ui"];%13
    ];

high_count=11;
d2=(0:0.1:5).*0.001; %介质厚度，单位m
eps0=8.854*1e-12; %真空介电常数
mu0=4*pi*1e-7;%真空磁导率
eps2=(eval(high_m_n(4*(high_count-1)+1))-1i.*eval(high_m_n(4*(high_count-1)+2))).*eps0; %上层复介电
mu2=(eval(high_m_n(4*(high_count-1)+3))-1i.*eval(high_m_n(4*(high_count-1)+4))).*mu0;%上层复磁导
gamma2=1j.*2.*pi.*frequency.*sqrt(mu2.*eps2);%下层传播常数
z2=sqrt(mu2./eps2);%下层特征阻抗
z0=sqrt(mu0./eps0);%真空特征阻抗




%%斜入射
%介电矩阵 从第一列到第三列，分别为 自由空间，介质2，
eps=zeros(501,2);
eps(:,1)=eps0;
eps(:,2)=eps2;


%磁导率矩阵 从第一列到第三列，分别为 自由空间，介质2，
mu=zeros(501,2);
mu(:,1)=mu0;
mu(:,2)=mu2;

%折射率矩阵，用以求入射角
n=zeros(501,2); 
n(:,1)=1; 
n(:,2)=c.*sqrt(mu2.*eps2);


%入射角矩阵
theta=zeros(501,2); 
theta(:,1)=60/180*pi;%入射x角转化为弧度制
for t=1:1
    theta(:,t+1)=asin(sin(theta(:,t)).*n(:,t)./n(:,t+1));
end

% TE特征阻抗
z0_te=sqrt(mu0./eps0)./cos(theta(:,1));%真空特征阻抗
z1_te=sqrt(mu1./eps1)./cos(theta(:,2));%上层特征阻抗
z2_te=sqrt(mu2./eps2)./cos(theta(:,3));%下层特征阻抗

zi2_te=z2_te.*tanh(gamma2.*d2);
zi1_te=z1_te.*(zi2_te+z1_te.*tanh(gamma1.*d1))./(z1_te+zi2_te.*tanh(gamma1.*d1));%上层输入阻抗
Gamma_te=(zi1_te-z0_te)./(zi1_te+z0_te);%反射系数
RL_te=20.*log10(abs(Gamma_te));%反射损耗
plot(frequency_p,RL_te);
hold on

%TM特征阻抗
z0_tm=sqrt(mu0./eps0).*cos(theta(:,1));%真空特征阻抗
z1_tm=sqrt(mu1./eps1).*cos(theta(:,2));%上层特征阻抗
z2_tm=sqrt(mu2./eps2).*cos(theta(:,3));%下层特征阻抗

zi2_tm=z2_tm.*tanh(gamma2.*d2);
zi1_tm=z1_tm.*(zi2_tm+z1_tm.*tanh(gamma1.*d1))./(z1_tm+zi2_tm.*tanh(gamma1.*d1));%上层输入阻抗
Gamma_tm=(zi1_tm-z0_tm)./(zi1_tm+z0_tm);%反射系数
RL_tm=20.*log10(abs(Gamma_tm));%反射损耗
plot(frequency_p,RL_tm);





