import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《淄博市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adc6080180d120f1536727
原文节选
第二十条（节选）　重点管理区内，个人申请养犬登记应当符合下列要求：（一）有完全民事行为能力；（二）有固定住所并独户居住；（三）无虐待、遗弃犬只记录；（四）犬只未列入烈性犬只名录。
清单义务适用
-/
def check_6b7c0005acd7_20 : Rule := ⟨.duty, "重点管理区内，个人申请养犬登记应当符合下列要求：", ["有完全民事行为能力", "有固定住所并独户居住", "无虐待、遗弃犬只记录", "犬只未列入烈性犬只名录"]⟩
theorem rule_6b7c0005acd7_20 (e : Evidence) (k : Nat) (s : String)
    (h : check_6b7c0005acd7_20.items[k]? = some s) (a : eligible e s) :
    review check_6b7c0005acd7_20 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_6b7c0005acd7_20 e k s h a
example : tests check_6b7c0005acd7_20 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《淄博市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adc6080180d120f1536727
原文节选
第二十一条（节选）　重点管理区内，个人申请养犬登记的，应当提供下列材料：（一）居民身份证或者居住证；（二）房产证明或者房屋租赁合同；（三）合法有效的犬只免疫证。
清单义务适用
-/
def check_6b7c0005acd7_21 : Rule := ⟨.duty, "重点管理区内，个人申请养犬登记的，应当提供下列材料：", ["居民身份证或者居住证", "房产证明或者房屋租赁合同", "合法有效的犬只免疫证"]⟩
theorem rule_6b7c0005acd7_21 (e : Evidence) (k : Nat) (s : String)
    (h : check_6b7c0005acd7_21.items[k]? = some s) (a : eligible e s) :
    review check_6b7c0005acd7_21 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_6b7c0005acd7_21 e k s h a
example : tests check_6b7c0005acd7_21 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《淄博市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d612ec1511
原文节选
第二十条（节选）　地下管线建设工程的建设单位应当对工程质量和安全负责，并履行下列义务：（一）向设计单位、施工单位提供施工现场以及毗邻区域内地下管线的现状资料；（二）制定地下管线施工安全防护措施，组织编制施工地段既有地下管线的保护方案；（三）按照规划要求预留地下管线管位；（四）同步敷设地下管线金属标识和信标；（五）监督测绘单位完成地下管线覆土前测量和竣工测绘；（六）收集、整理、归档、移交工程竣工档案信息资料；（七）法律、法规规定的其他义务。
清单义务适用
-/
def check_c7fd25d443ef_20 : Rule := ⟨.duty, "地下管线建设工程的建设单位应当对工程质量和安全负责，并履行下列义务：", ["向设计单位、施工单位提供施工现场以及毗邻区域内地下管线的现状资料", "制定地下管线施工安全防护措施，组织编制施工地段既有地下管线的保护方案", "按照规划要求预留地下管线管位", "同步敷设地下管线金属标识和信标", "监督测绘单位完成地下管线覆土前测量和竣工测绘", "收集、整理、归档、移交工程竣工档案信息资料", "法律、法规规定的其他义务"]⟩
theorem rule_c7fd25d443ef_20 (e : Evidence) (k : Nat) (s : String)
    (h : check_c7fd25d443ef_20.items[k]? = some s) (a : eligible e s) :
    review check_c7fd25d443ef_20 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_c7fd25d443ef_20 e k s h a
example : tests check_c7fd25d443ef_20 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《淄博市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e1603612daf
原文节选
第二十二条（节选）　移交的城乡建设档案应当符合以下规定：（一）内容真实、准确、完整；（二）档案材料为原件，依照有关规定也可以移交副本或者复制件。
清单义务适用
-/
def check_acc2d22a4989_22 : Rule := ⟨.duty, "移交的城乡建设档案应当符合以下规定：", ["内容真实、准确、完整", "档案材料为原件，依照有关规定也可以移交副本或者复制件"]⟩
theorem rule_acc2d22a4989_22 (e : Evidence) (k : Nat) (s : String)
    (h : check_acc2d22a4989_22.items[k]? = some s) (a : eligible e s) :
    review check_acc2d22a4989_22 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_acc2d22a4989_22 e k s h a
example : tests check_acc2d22a4989_22 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《淄博市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901951312c8f6109f
原文节选
第三十四条（节选）　符合条件的养老服务组织按照国家和省有关规定享受下列优惠政策：（一）税收优惠和行政事业性收费减免；（二）用水、用电、用气、用热按照居民生活类价格标准收费；（三）安装、使用和维护固定电话、有线（数字）电视、宽带互联网收费减免。
清单权利适用
-/
def check_027ede070cb1_34 : Rule := ⟨.right, "符合条件的养老服务组织按照国家和省有关规定享受下列优惠政策：", ["税收优惠和行政事业性收费减免", "用水、用电、用气、用热按照居民生活类价格标准收费", "安装、使用和维护固定电话、有线（数字）电视、宽带互联网收费减免"]⟩
theorem rule_027ede070cb1_34 (e : Evidence) (k : Nat) (s : String)
    (h : check_027ede070cb1_34.items[k]? = some s) (a : eligible e s) :
    review check_027ede070cb1_34 e (k+1) = resolve .right (e.acted s) :=
  applicable check_027ede070cb1_34 e k s h a
example : tests check_027ede070cb1_34 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《淄博市市政基础设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c51047c784124
原文节选
第三十一条（节选）　禁止实施下列损毁或者影响城市道路照明设施正常运行的行为：（一）在城市道路照明设施安全距离内，擅自堆放物料、挖坑取土以及倾倒含酸、碱、盐等腐蚀物或者具有腐蚀性的废渣、废液；（二）在城市道路照明设施上刻划、张贴、涂画；（三）损毁或者盗窃灯具、电线等城市道路照明设施；（四）擅自接用城市道路照明设施电源以及利用照明设施设置广告牌或者其他挂浮物；（五）擅自拆除、迁移城市道路照明设施；（六）其他损毁或者影响城市道路照明设施正常运行的行为。
清单禁止适用
-/
def check_a706f4520460_31 : Rule := ⟨.prohibition, "禁止实施下列损毁或者影响城市道路照明设施正常运行的行为：", ["在城市道路照明设施安全距离内，擅自堆放物料、挖坑取土以及倾倒含酸、碱、盐等腐蚀物或者具有腐蚀性的废渣、废液", "在城市道路照明设施上刻划、张贴、涂画", "损毁或者盗窃灯具、电线等城市道路照明设施", "擅自接用城市道路照明设施电源以及利用照明设施设置广告牌或者其他挂浮物", "擅自拆除、迁移城市道路照明设施", "其他损毁或者影响城市道路照明设施正常运行的行为"]⟩
theorem rule_a706f4520460_31 (e : Evidence) (k : Nat) (s : String)
    (h : check_a706f4520460_31.items[k]? = some s) (a : eligible e s) :
    review check_a706f4520460_31 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_a706f4520460_31 e k s h a
example : tests check_a706f4520460_31 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《淄博市水资源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec09994c2046f
原文节选
第三十二条（节选）　市、区县人民政府应当采取下列措施涵养水源：（一）营造和保护水源涵养林，禁止乱砍滥伐；（二）植树、种草，绿化荒山、荒坡、荒滩、荒地和废弃的采石场；（三）禁止在二十五度以上陡坡开荒，防止水土流失；（四）城镇建设应当采取有利于雨水渗入地下的工程措施，增加降水入渗量。
清单义务适用
-/
def check_dc53312064fc_32 : Rule := ⟨.duty, "市、区县人民政府应当采取下列措施涵养水源：", ["营造和保护水源涵养林，禁止乱砍滥伐", "植树、种草，绿化荒山、荒坡、荒滩、荒地和废弃的采石场", "禁止在二十五度以上陡坡开荒，防止水土流失", "城镇建设应当采取有利于雨水渗入地下的工程措施，增加降水入渗量"]⟩
theorem rule_dc53312064fc_32 (e : Evidence) (k : Nat) (s : String)
    (h : check_dc53312064fc_32.items[k]? = some s) (a : eligible e s) :
    review check_dc53312064fc_32 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_dc53312064fc_32 e k s h a
example : tests check_dc53312064fc_32 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
