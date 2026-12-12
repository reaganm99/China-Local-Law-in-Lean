import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《中卫市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194072813342617
原文节选
第三十二条（节选）　任何单位和个人不得实施以下行为：（一）擅自停用停车场或者改变停车场用途；（二）擅自设置地桩、地锁、围栏立柱等障碍物占用公共停车场内停车泊位；（三）未经设立登记从事停车场经营活动；（四）法律法规规定的其他禁止行为。
清单禁止适用
-/
def check_be880f346a46_32 : Rule := ⟨.prohibition, "任何单位和个人不得实施以下行为：", ["擅自停用停车场或者改变停车场用途", "擅自设置地桩、地锁、围栏立柱等障碍物占用公共停车场内停车泊位", "未经设立登记从事停车场经营活动", "法律法规规定的其他禁止行为"]⟩
theorem rule_be880f346a46_32 (e : Evidence) (k : Nat) (s : String)
    (h : check_be880f346a46_32.items[k]? = some s) (a : eligible e s) :
    review check_be880f346a46_32 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_be880f346a46_32 e k s h a
example : tests check_be880f346a46_32 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《中卫市城乡居民饮用水安全保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b22d80d702d7
原文节选
第二十九条（节选）　供水单位应当承担下列义务：（一）供水应当符合国家规定的压力和水质标准；（二）除不可抗力因素外应当保持正常供水。
清单义务适用
-/
def check_c4b1c1c3b9c8_29 : Rule := ⟨.duty, "供水单位应当承担下列义务：", ["供水应当符合国家规定的压力和水质标准", "除不可抗力因素外应当保持正常供水"]⟩
theorem rule_c4b1c1c3b9c8_29 (e : Evidence) (k : Nat) (s : String)
    (h : check_c4b1c1c3b9c8_29.items[k]? = some s) (a : eligible e s) :
    review check_c4b1c1c3b9c8_29 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_c4b1c1c3b9c8_29 e k s h a
example : tests check_c4b1c1c3b9c8_29 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《中卫市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301754074b9331379
原文节选
第十四条（节选）　在维护公共场所秩序方面，公民应当遵守以下行为规范：（一）尊重他人，文明用语，不喧哗，不赤膊；（二）在公共场所等候服务时自觉排队；（三）在机场、车站、医院、旅游景区、便民大厅、公交车等公共场所为老、孕、病、残人员让座，不占用专用设施；（四）乘坐电梯先下后上，上下楼梯靠右侧通行；（五）乘坐公共交通工具不妨碍驾驶员安全驾驶；（六）健身、娱乐等活动合理安排时段、场地，合理使用设施、设备，控制音量，不干扰他人工作和休息；（七）在博物馆、文化馆、科技馆、体育馆、电影院等文化体育场所参加活动时，遵守管理规定；（八）在医疗场所遵守医疗秩序，尊重医护人员工作，依法解决医疗纠纷；（九）不践踏草坪、折树枝、摘花果；（十）不在建筑物、构筑物中向外抛掷物品；（十一）不乱停、丢弃、损毁共享交通工具；（十二）不损毁公园、广场等公共场所的设施设备；（十三）不在道路等公共区域抛洒葬品、遗物，焚烧冥纸。
清单义务适用
-/
def check_3f5cbf1f075b_14 : Rule := ⟨.duty, "在维护公共场所秩序方面，公民应当遵守以下行为规范：", ["尊重他人，文明用语，不喧哗，不赤膊", "在公共场所等候服务时自觉排队", "在机场、车站、医院、旅游景区、便民大厅、公交车等公共场所为老、孕、病、残人员让座，不占用专用设施", "乘坐电梯先下后上，上下楼梯靠右侧通行", "乘坐公共交通工具不妨碍驾驶员安全驾驶", "健身、娱乐等活动合理安排时段、场地，合理使用设施、设备，控制音量，不干扰他人工作和休息", "在博物馆、文化馆、科技馆、体育馆、电影院等文化体育场所参加活动时，遵守管理规定", "在医疗场所遵守医疗秩序，尊重医护人员工作，依法解决医疗纠纷", "不践踏草坪、折树枝、摘花果", "不在建筑物、构筑物中向外抛掷物品", "不乱停、丢弃、损毁共享交通工具", "不损毁公园、广场等公共场所的设施设备", "不在道路等公共区域抛洒葬品、遗物，焚烧冥纸"]⟩
theorem rule_3f5cbf1f075b_14 (e : Evidence) (k : Nat) (s : String)
    (h : check_3f5cbf1f075b_14.items[k]? = some s) (a : eligible e s) :
    review check_3f5cbf1f075b_14 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_3f5cbf1f075b_14 e k s h a
example : tests check_3f5cbf1f075b_14 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《中卫市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301754074b9331379
原文节选
第十五条（节选）　在安全驾驶方面，公民应当遵守以下行为规范：（一）按照道路标志、标线、交通信号灯指示通行；（二）在出入口和拥堵缓行路段互相礼让、有序通行；（三）行经人行横道减速行驶，礼让行人，通过积水路段时慢行，防止积水飞溅行人；（四）让行执行任务的军车、警车、消防车、救护车、工程抢险车等特种车辆；（五）驾驶出租车不拒载，不甩客，不故意绕行欺骗乘客；（六）驾驶摩托车、电动车佩戴头盔；（七）驾驶货运车辆防止货物撒漏影响交通安全和道路卫生；（八）车辆上下乘客时规范停靠，不妨碍他人通行；（九）不闯红灯，不违规停车、掉头、变道、穿插，不违规载人载物、超越停车线，不逆向、超速、压线行驶；（十）不在城区道路或者会车时使用远光灯，不在禁止鸣笛区域或者时段鸣笛；（十一）不酒后、疲劳、未系安全带驾车，行驶中不抽烟、接打电话、发信息、向车外抛物；（十二）停放车辆不占用人行道、消防通道、盲道、车辆出入口；（十三）驾驶电动车、自行车不双手离把、横向结队、嬉戏追逐。
清单义务适用
-/
def check_3f5cbf1f075b_15 : Rule := ⟨.duty, "在安全驾驶方面，公民应当遵守以下行为规范：", ["按照道路标志、标线、交通信号灯指示通行", "在出入口和拥堵缓行路段互相礼让、有序通行", "行经人行横道减速行驶，礼让行人，通过积水路段时慢行，防止积水飞溅行人", "让行执行任务的军车、警车、消防车、救护车、工程抢险车等特种车辆", "驾驶出租车不拒载，不甩客，不故意绕行欺骗乘客", "驾驶摩托车、电动车佩戴头盔", "驾驶货运车辆防止货物撒漏影响交通安全和道路卫生", "车辆上下乘客时规范停靠，不妨碍他人通行", "不闯红灯，不违规停车、掉头、变道、穿插，不违规载人载物、超越停车线，不逆向、超速、压线行驶", "不在城区道路或者会车时使用远光灯，不在禁止鸣笛区域或者时段鸣笛", "不酒后、疲劳、未系安全带驾车，行驶中不抽烟、接打电话、发信息、向车外抛物", "停放车辆不占用人行道、消防通道、盲道、车辆出入口", "驾驶电动车、自行车不双手离把、横向结队、嬉戏追逐"]⟩
theorem rule_3f5cbf1f075b_15 (e : Evidence) (k : Nat) (s : String)
    (h : check_3f5cbf1f075b_15.items[k]? = some s) (a : eligible e s) :
    review check_3f5cbf1f075b_15 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_3f5cbf1f075b_15 e k s h a
example : tests check_3f5cbf1f075b_15 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《中卫市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301754074b9331379
原文节选
第十六条（节选）　在安全步行方面，公民应当遵守以下行为规范：（一）在人行道上行走；（二）过机动车道从人行横道通行，不随意横穿道路，不翻越、倚坐道路隔离设施；（三）按照交通信号通行，不闯红灯，遇车辆礼让时，快速通过；（四）不在车行道内拦乘车辆、兜售散发物品。
清单义务适用
-/
def check_3f5cbf1f075b_16 : Rule := ⟨.duty, "在安全步行方面，公民应当遵守以下行为规范：", ["在人行道上行走", "过机动车道从人行横道通行，不随意横穿道路，不翻越、倚坐道路隔离设施", "按照交通信号通行，不闯红灯，遇车辆礼让时，快速通过", "不在车行道内拦乘车辆、兜售散发物品"]⟩
theorem rule_3f5cbf1f075b_16 (e : Evidence) (k : Nat) (s : String)
    (h : check_3f5cbf1f075b_16.items[k]? = some s) (a : eligible e s) :
    review check_3f5cbf1f075b_16 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_3f5cbf1f075b_16 e k s h a
example : tests check_3f5cbf1f075b_16 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《中卫市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301754074b9331379
原文节选
第十七条（节选）　在社区生活方面，公民应当遵守以下行为规范：（一）不擅自连接户外电力、通讯、水暖、天然气设施；（二）不在阳台外、窗外、屋顶等空间悬挂或者堆放物品；（三）饲养宠物采取安全、卫生措施，不影响他人生活，不虐待、遗弃宠物；（四）不采取飞线等不当方式为电动车等电器设备充电；（五）不占用小区消防通道；（六）车辆进入小区低速行驶，不鸣笛；（七）不污损公物、公共设施；（八）不在楼道、小区公共区域堆放垃圾、存放杂物，不占用绿地；（九）装修房屋、家庭聚会等不影响他人生活；（十）不在居民小区内及门口附近的公共区域办丧事。
清单义务适用
-/
def check_3f5cbf1f075b_17 : Rule := ⟨.duty, "在社区生活方面，公民应当遵守以下行为规范：", ["不擅自连接户外电力、通讯、水暖、天然气设施", "不在阳台外、窗外、屋顶等空间悬挂或者堆放物品", "饲养宠物采取安全、卫生措施，不影响他人生活，不虐待、遗弃宠物", "不采取飞线等不当方式为电动车等电器设备充电", "不占用小区消防通道", "车辆进入小区低速行驶，不鸣笛", "不污损公物、公共设施", "不在楼道、小区公共区域堆放垃圾、存放杂物，不占用绿地", "装修房屋、家庭聚会等不影响他人生活", "不在居民小区内及门口附近的公共区域办丧事"]⟩
theorem rule_3f5cbf1f075b_17 (e : Evidence) (k : Nat) (s : String)
    (h : check_3f5cbf1f075b_17.items[k]? = some s) (a : eligible e s) :
    review check_3f5cbf1f075b_17 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_3f5cbf1f075b_17 e k s h a
example : tests check_3f5cbf1f075b_17 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《中卫市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301754074b9331379
原文节选
第十八条（节选）　在文明旅游方面，公民应当遵守以下行为规范：（一）尊重当地风俗习惯；（二）遵守旅游秩序及安全管理规范；（三）爱护景区景点卫生，不乱扔废弃物；（四）不涂污、刻划、损毁文物；（五）不损坏景区景点公共设施、花草树木。
清单义务适用
-/
def check_3f5cbf1f075b_18 : Rule := ⟨.duty, "在文明旅游方面，公民应当遵守以下行为规范：", ["尊重当地风俗习惯", "遵守旅游秩序及安全管理规范", "爱护景区景点卫生，不乱扔废弃物", "不涂污、刻划、损毁文物", "不损坏景区景点公共设施、花草树木"]⟩
theorem rule_3f5cbf1f075b_18 (e : Evidence) (k : Nat) (s : String)
    (h : check_3f5cbf1f075b_18.items[k]? = some s) (a : eligible e s) :
    review check_3f5cbf1f075b_18 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_3f5cbf1f075b_18 e k s h a
example : tests check_3f5cbf1f075b_18 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《中卫市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301754074b9331379
原文节选
第二十条（节选）　在爱护生态环境方面，公民应当遵守以下行为规范：（一）爱护黄河生态，不向河、沟、渠、湖泊、池塘倾倒垃圾和污水，丢弃动物尸体；（二）爱护沙漠生态，不损坏治沙草方格、沙结皮，不采挖沙生植物，不向沙漠倾倒建筑垃圾等废弃物；（三）不在防风固沙林带等林地内非法采挖、搭建建筑物；（四）不在草原搂发菜、挖甘草、采砂石，不在禁牧区、禁牧期放牧；（五）保护野生动物。
清单义务适用
-/
def check_3f5cbf1f075b_20 : Rule := ⟨.duty, "在爱护生态环境方面，公民应当遵守以下行为规范：", ["爱护黄河生态，不向河、沟、渠、湖泊、池塘倾倒垃圾和污水，丢弃动物尸体", "爱护沙漠生态，不损坏治沙草方格、沙结皮，不采挖沙生植物，不向沙漠倾倒建筑垃圾等废弃物", "不在防风固沙林带等林地内非法采挖、搭建建筑物", "不在草原搂发菜、挖甘草、采砂石，不在禁牧区、禁牧期放牧", "保护野生动物"]⟩
theorem rule_3f5cbf1f075b_20 (e : Evidence) (k : Nat) (s : String)
    (h : check_3f5cbf1f075b_20.items[k]? = some s) (a : eligible e s) :
    review check_3f5cbf1f075b_20 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_3f5cbf1f075b_20 e k s h a
example : tests check_3f5cbf1f075b_20 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
