import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《驻马店市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0807656e471cd
原文节选
第三十八条（节选）　任何单位和个人不得实施下列盗用城市公共供水行为：（一）未经城市公共供水企业同意，擅自在公共供水管道及附属设施上采取接管等手段取水的；（二）非消防救援、消防演习动用公共消火栓或者防险装置取水的；（三）擅自将自建供水设施、供水管网或者二次供水设施与公共供水管道连接取水的；（四）用户不经城市公共供水企业注册水表，擅自接用公共供水管道取水的；（五）擅自拆除、迁移水表或者开启、伪造注册水表封印取水的；（六）破坏或者采取技术手段使注册水表停滞、失灵、逆行，使水表少计量或者不计量取水的；（七）擅自对磁卡水表的磁卡非法充值后取水的；（八）采用其他方法盗用城市公共供水的。
清单禁止适用
-/
def check_065526bfbc6a_38 : Rule := ⟨.prohibition, "任何单位和个人不得实施下列盗用城市公共供水行为：", ["未经城市公共供水企业同意，擅自在公共供水管道及附属设施上采取接管等手段取水的", "非消防救援、消防演习动用公共消火栓或者防险装置取水的", "擅自将自建供水设施、供水管网或者二次供水设施与公共供水管道连接取水的", "用户不经城市公共供水企业注册水表，擅自接用公共供水管道取水的", "擅自拆除、迁移水表或者开启、伪造注册水表封印取水的", "破坏或者采取技术手段使注册水表停滞、失灵、逆行，使水表少计量或者不计量取水的", "擅自对磁卡水表的磁卡非法充值后取水的", "采用其他方法盗用城市公共供水的"]⟩
theorem rule_065526bfbc6a_38 (e : Evidence) (k : Nat) (s : String)
    (h : check_065526bfbc6a_38.items[k]? = some s) (a : eligible e s) :
    review check_065526bfbc6a_38 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_065526bfbc6a_38 e k s h a
example : tests check_065526bfbc6a_38 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《驻马店市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807543ea0fa5
原文节选
第十四条（节选）　建筑物、构筑物的容貌应当符合以下规定：（一）建筑物、构筑物外立面应当保持整洁、完好、美观，主要街道两侧和重点区域的建筑物、构筑物出现结构损坏、墙面剥离或者外立面污染的，应当及时修缮、维护和清洗；（二）主要街道两侧和重点区域的建筑物的顶部、阳（平）台、窗外，不得堆放、吊挂或者晾晒有碍城市容貌或者影响安全的物品；（三）城市道路两侧建筑物封闭阳（平）台、安装防盗窗的，不得超出建筑物的设计外沿；（四）在临街建筑物外立面或者顶部安装空调外机、遮阳篷、太阳能板（管）的，应当规范设置；（五）禁止依附于建筑物、构筑物违法搭建附属设施。
清单义务适用
-/
def check_6e0584873b33_14 : Rule := ⟨.duty, "建筑物、构筑物的容貌应当符合以下规定：", ["建筑物、构筑物外立面应当保持整洁、完好、美观，主要街道两侧和重点区域的建筑物、构筑物出现结构损坏、墙面剥离或者外立面污染的，应当及时修缮、维护和清洗", "主要街道两侧和重点区域的建筑物的顶部、阳（平）台、窗外，不得堆放、吊挂或者晾晒有碍城市容貌或者影响安全的物品", "城市道路两侧建筑物封闭阳（平）台、安装防盗窗的，不得超出建筑物的设计外沿", "在临街建筑物外立面或者顶部安装空调外机、遮阳篷、太阳能板（管）的，应当规范设置", "禁止依附于建筑物、构筑物违法搭建附属设施"]⟩
theorem rule_6e0584873b33_14 (e : Evidence) (k : Nat) (s : String)
    (h : check_6e0584873b33_14.items[k]? = some s) (a : eligible e s) :
    review check_6e0584873b33_14 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_6e0584873b33_14 e k s h a
example : tests check_6e0584873b33_14 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《驻马店市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807543ea0fa5
原文节选
第二十一条（节选）　任何单位和个人不得从事下列影响市容的行为：（一）擅自在城市道路上空、住宅楼之间、建筑物或者构筑物的外立面、广场以及其他公共场所设置户外广告；（二）在城市道路、广场、公园散发经营性广告以及宣传品；（三）在城市建筑物或者构筑物的外立面、公共楼道、电梯轿厢、城市道路、护栏、路牌、电线杆、路灯杆、绿篱等设施以及树木上喷涂、刻画、粘贴小广告；（四）使用高音喇叭等高噪声的方式从事商业宣传活动。
清单禁止适用
-/
def check_6e0584873b33_21 : Rule := ⟨.prohibition, "任何单位和个人不得从事下列影响市容的行为：", ["擅自在城市道路上空、住宅楼之间、建筑物或者构筑物的外立面、广场以及其他公共场所设置户外广告", "在城市道路、广场、公园散发经营性广告以及宣传品", "在城市建筑物或者构筑物的外立面、公共楼道、电梯轿厢、城市道路、护栏、路牌、电线杆、路灯杆、绿篱等设施以及树木上喷涂、刻画、粘贴小广告", "使用高音喇叭等高噪声的方式从事商业宣传活动"]⟩
theorem rule_6e0584873b33_21 (e : Evidence) (k : Nat) (s : String)
    (h : check_6e0584873b33_21.items[k]? = some s) (a : eligible e s) :
    review check_6e0584873b33_21 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_6e0584873b33_21 e k s h a
example : tests check_6e0584873b33_21 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《驻马店市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a080744f230f8e
原文节选
第二十五条（节选）　采矿权人或者建设单位在许可区域内开发利用山体资源的，应当履行以下山体修复治理义务：（一）在开采或者建设过程中，应当按照修复治理方案采取有效措施，边开发边治理，将山体的破坏控制到最低限度；（二）在矿山场地闭坑前或者建设项目竣工验收前完成山体治理修复工程，并达到山体修复治理方案的要求；（三）在修复治理过程中，不得对修复治理区域周边的生态环境造成新的破坏。
清单义务适用
-/
def check_5feb71f4ca71_25 : Rule := ⟨.duty, "采矿权人或者建设单位在许可区域内开发利用山体资源的，应当履行以下山体修复治理义务：", ["在开采或者建设过程中，应当按照修复治理方案采取有效措施，边开发边治理，将山体的破坏控制到最低限度", "在矿山场地闭坑前或者建设项目竣工验收前完成山体治理修复工程，并达到山体修复治理方案的要求", "在修复治理过程中，不得对修复治理区域周边的生态环境造成新的破坏"]⟩
theorem rule_5feb71f4ca71_25 (e : Evidence) (k : Nat) (s : String)
    (h : check_5feb71f4ca71_25.items[k]? = some s) (a : eligible e s) :
    review check_5feb71f4ca71_25 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_5feb71f4ca71_25 e k s h a
example : tests check_5feb71f4ca71_25 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《驻马店市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190a4565d0a6f2a
原文节选
第二十八条（节选）　燃气经营者应当履行下列安全管理责任：（一）实行安全生产标准化管理，建立健全安全生产、安全评估和风险管理制度体系；（二）制定燃气安全事故的应急预案，配备应急人员和必要的应急装备、器材，并定期组织演练；（三）设立燃气设施的运行、维护和抢修部门，配备专职安全管理人员；（四）按照规定设置燃气设施的保护装置和安全警示标志；（五）对燃气设施定期进行巡查、检测、维修、更新，及时发现、处置安全事故隐患；（六）编制燃气用户安全用气规则并告知用户；（七）法律、法规规定的其他安全管理责任。
清单义务适用
-/
def check_7a125f218c58_28 : Rule := ⟨.duty, "燃气经营者应当履行下列安全管理责任：", ["实行安全生产标准化管理，建立健全安全生产、安全评估和风险管理制度体系", "制定燃气安全事故的应急预案，配备应急人员和必要的应急装备、器材，并定期组织演练", "设立燃气设施的运行、维护和抢修部门，配备专职安全管理人员", "按照规定设置燃气设施的保护装置和安全警示标志", "对燃气设施定期进行巡查、检测、维修、更新，及时发现、处置安全事故隐患", "编制燃气用户安全用气规则并告知用户", "法律、法规规定的其他安全管理责任"]⟩
theorem rule_7a125f218c58_28 (e : Evidence) (k : Nat) (s : String)
    (h : check_7a125f218c58_28.items[k]? = some s) (a : eligible e s) :
    review check_7a125f218c58_28 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_7a125f218c58_28 e k s h a
example : tests check_7a125f218c58_28 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《驻马店市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190a4565d0a6f2a
原文节选
第三十二条（节选）　在燃气设施保护范围内，禁止从事下列危及燃气设施安全的活动：（一）在燃气设施上牵挂电线、设置广告标牌等；（二）在架空、桥下过河明设的燃气管道及附属设施上架设、悬空其他管道或者设施；（三）在埋地管道上方巡查便道上行驶重型车辆；（四）在地面管道线路、架空管道线路和管桥上行走、放置重物。
清单禁止适用
-/
def check_7a125f218c58_32 : Rule := ⟨.prohibition, "在燃气设施保护范围内，禁止从事下列危及燃气设施安全的活动：", ["在燃气设施上牵挂电线、设置广告标牌等", "在架空、桥下过河明设的燃气管道及附属设施上架设、悬空其他管道或者设施", "在埋地管道上方巡查便道上行驶重型车辆", "在地面管道线路、架空管道线路和管桥上行走、放置重物"]⟩
theorem rule_7a125f218c58_32 (e : Evidence) (k : Nat) (s : String)
    (h : check_7a125f218c58_32.items[k]? = some s) (a : eligible e s) :
    review check_7a125f218c58_32 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_7a125f218c58_32 e k s h a
example : tests check_7a125f218c58_32 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
