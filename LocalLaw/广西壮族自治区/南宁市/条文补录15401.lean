import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《南宁市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe9e8584135f
原文节选
第十五条（节选）　投入营运的巡游车车辆应当依法取得交通运输主管部门发放的车辆营运证，并符合下列规定：（一）车辆符合安全和环保的相关标准，车辆类型、参数、性能、外观等符合规定要求；（二）车辆前门外侧喷印经营企业名称、监督电话等服务标志；（三）车身两侧规定的位置张贴收费标准；（四）安装符合国家标准、具有行驶记录功能的车辆卫星定位装置、应急报警装置；（五）安装符合规定的计程计价设备、空车待租标志、出租汽车顶灯；（六）车辆状况良好，服务设施齐全完好。
连续编号分项核对·逐项要求的履行记录
-/
def check_402b60b11e76_15 : Rule :=
  ⟨"投入营运的巡游车车辆应当依法取得交通运输主管部门发放的车辆营运证，并符合下列规定：", .duty, ["车辆符合安全和环保的相关标准，车辆类型、参数、性能、外观等符合规定要求", "车辆前门外侧喷印经营企业名称、监督电话等服务标志", "车身两侧规定的位置张贴收费标准", "安装符合国家标准、具有行驶记录功能的车辆卫星定位装置、应急报警装置", "安装符合规定的计程计价设备、空车待租标志、出租汽车顶灯", "车辆状况良好，服务设施齐全完好"]⟩
theorem rule_402b60b11e76_15 (e : Evidence) :
    confirmed check_402b60b11e76_15 e = true ↔ e.sameCase = true ∧ e.common check_402b60b11e76_15.head = .yes ∧
      (∃ s ∈ check_402b60b11e76_15.items, matched check_402b60b11e76_15 e s = true) ∧
      (requiresAll check_402b60b11e76_15.mode = true → ∀ s ∈ check_402b60b11e76_15.items, accounted check_402b60b11e76_15 e s = true) :=
  confirmed_iff check_402b60b11e76_15 e
set_option maxRecDepth 4096 in
example : tests check_402b60b11e76_15 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《南宁市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe9e8584135f
原文节选
第十八条（节选）　从事网约车营运服务的车辆，应当取得市交通运输主管部门发放的车辆营运证，并符合下列规定：（一）取得本市公安机关交通管理部门核发的机动车牌照和登记为网络预约出租客运的行驶证；（二）车辆符合安全和环保相关标准，车辆类型、参数、性能等符合规定要求；（三）安装符合国家标准、具有行驶记录功能的车辆卫星定位装置、应急报警装置；（四）车辆内按照规定设置网约车专用标识；（五）车辆为个人所有的，所有人名下无在营运期限内的其他网约车；（六）法律、法规规定的其他条件。
连续编号分项核对·逐项要求的履行记录
-/
def check_402b60b11e76_18 : Rule :=
  ⟨"从事网约车营运服务的车辆，应当取得市交通运输主管部门发放的车辆营运证，并符合下列规定：", .duty, ["取得本市公安机关交通管理部门核发的机动车牌照和登记为网络预约出租客运的行驶证", "车辆符合安全和环保相关标准，车辆类型、参数、性能等符合规定要求", "安装符合国家标准、具有行驶记录功能的车辆卫星定位装置、应急报警装置", "车辆内按照规定设置网约车专用标识", "车辆为个人所有的，所有人名下无在营运期限内的其他网约车", "法律、法规规定的其他条件"]⟩
theorem rule_402b60b11e76_18 (e : Evidence) :
    confirmed check_402b60b11e76_18 e = true ↔ e.sameCase = true ∧ e.common check_402b60b11e76_18.head = .yes ∧
      (∃ s ∈ check_402b60b11e76_18.items, matched check_402b60b11e76_18 e s = true) ∧
      (requiresAll check_402b60b11e76_18.mode = true → ∀ s ∈ check_402b60b11e76_18.items, accounted check_402b60b11e76_18 e s = true) :=
  confirmed_iff check_402b60b11e76_18 e
set_option maxRecDepth 4096 in
example : tests check_402b60b11e76_18 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《南宁市扬美古镇保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea0181482fc2173ab2
原文节选
第十一条（节选）　核心保护区应当保持传统格局、历史风貌、空间尺度以及与其相互依存的自然景观，并按照下列规定进行保护：（一）历史建筑应当保持原有的高度、体量、外观形象及色彩等，不得擅自改建或者拆除；（二）建设活动应当以维修、整理、修复和内部更新为主，除必要的基础设施和公共服务设施外，不得进行新建、扩建活动；（三）建筑高度应当符合古镇保护规划确定的要求，建筑体量、色彩、空间、格局等方面符合历史风貌；除历史建筑外，对于不符合古镇保护规划要求的建筑物、构筑物或者其他设施，江南区人民政府应当组织有关部门制定计划逐步实施改造，或者经有关部门批准依法拆除。
连续编号分项核对·列举事项的分项归属
-/
def check_7983f969d207_11 : Rule :=
  ⟨"核心保护区应当保持传统格局、历史风貌、空间尺度以及与其相互依存的自然景观，并按照下列规定进行保护：", .candidate, ["历史建筑应当保持原有的高度、体量、外观形象及色彩等，不得擅自改建或者拆除", "建设活动应当以维修、整理、修复和内部更新为主，除必要的基础设施和公共服务设施外，不得进行新建、扩建活动", "建筑高度应当符合古镇保护规划确定的要求，建筑体量、色彩、空间、格局等方面符合历史风貌；除历史建筑外，对于不符合古镇保护规划要求的建筑物、构筑物或者其他设施，江南区人民政府应当组织有关部门制定计划逐步实施改造，或者经有关部门批准依法拆除"]⟩
theorem rule_7983f969d207_11 (e : Evidence) :
    confirmed check_7983f969d207_11 e = true ↔ e.sameCase = true ∧ e.common check_7983f969d207_11.head = .yes ∧
      (∃ s ∈ check_7983f969d207_11.items, matched check_7983f969d207_11 e s = true) ∧
      (requiresAll check_7983f969d207_11.mode = true → ∀ s ∈ check_7983f969d207_11.items, accounted check_7983f969d207_11 e s = true) :=
  confirmed_iff check_7983f969d207_11 e
set_option maxRecDepth 4096 in
example : tests check_7983f969d207_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《南宁市水土保持若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817a8aaffb017a8e5c5ee4039a
原文节选
第七条（节选）　在山区、丘陵区以及水土保持规划确定的容易发生水土流失的区域开办、设置可能造成水土流失的生产建设项目、建筑垃圾消纳场，独立设立于生产建设项目之外的泥浆和废弃的砂、石、土、矸石、尾矿、废渣等专门存放地（以下简称专门存放地），生产建设单位或者经营管理单位应当按照下列规定编制水土保持方案，并在开工建设前报水行政主管部门或者相对集中行政审批部门审批：（一）占地面积在5公顷以上，或者占地面积不足5公顷但挖填土石方总量在5万立方米以上的，应当编制水土保持方案报告书；（二）占地面积在0.5公顷以上5公顷以下，或者挖填土石方总量在1千立方米以上5万立方米以下的，应当编制水土保持方案报告表。
连续编号分项核对·列举事项的分项归属
-/
def check_760497c8118b_7 : Rule :=
  ⟨"在山区、丘陵区以及水土保持规划确定的容易发生水土流失的区域开办、设置可能造成水土流失的生产建设项目、建筑垃圾消纳场，独立设立于生产建设项目之外的泥浆和废弃的砂、石、土、矸石、尾矿、废渣等专门存放地（以下简称专门存放地），生产建设单位或者经营管理单位应当按照下列规定编制水土保持方案，并在开工建设前报水行政主管部门或者相对集中行政审批部门审批：", .candidate, ["占地面积在5公顷以上，或者占地面积不足5公顷但挖填土石方总量在5万立方米以上的，应当编制水土保持方案报告书", "占地面积在0.5公顷以上5公顷以下，或者挖填土石方总量在1千立方米以上5万立方米以下的，应当编制水土保持方案报告表"]⟩
theorem rule_760497c8118b_7 (e : Evidence) :
    confirmed check_760497c8118b_7 e = true ↔ e.sameCase = true ∧ e.common check_760497c8118b_7.head = .yes ∧
      (∃ s ∈ check_760497c8118b_7.items, matched check_760497c8118b_7 e s = true) ∧
      (requiresAll check_760497c8118b_7.mode = true → ∀ s ∈ check_760497c8118b_7.items, accounted check_760497c8118b_7 e s = true) :=
  confirmed_iff check_760497c8118b_7 e
set_option maxRecDepth 4096 in
example : tests check_760497c8118b_7 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《南宁市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe9aa876132b
原文节选
第十一条（节选）　管道燃气经营企业在生产、经营过程中发生以下情形之一的，市、县人民政府或者其授权的行政管理部门可以对管道燃气经营企业进行临时接管：（一）发生重大安全生产事故或者持续出现经营困难，可能造成停止供气的；（二）擅自停业、歇业，严重影响用户正常生产、生活和社会公共利益的；（三）其他因不履行法律、法规和管道燃气特许经营协议规定的义务，可能危及公共利益、公共安全的。
连续编号分项核对·择一事由的触发
-/
def check_03e98c852a3e_11 : Rule :=
  ⟨"管道燃气经营企业在生产、经营过程中发生以下情形之一的，市、县人民政府或者其授权的行政管理部门可以对管道燃气经营企业进行临时接管：", .reason, ["发生重大安全生产事故或者持续出现经营困难，可能造成停止供气的", "擅自停业、歇业，严重影响用户正常生产、生活和社会公共利益的", "其他因不履行法律、法规和管道燃气特许经营协议规定的义务，可能危及公共利益、公共安全的"]⟩
theorem rule_03e98c852a3e_11 (e : Evidence) :
    confirmed check_03e98c852a3e_11 e = true ↔ e.sameCase = true ∧ e.common check_03e98c852a3e_11.head = .yes ∧
      (∃ s ∈ check_03e98c852a3e_11.items, matched check_03e98c852a3e_11 e s = true) ∧
      (requiresAll check_03e98c852a3e_11.mode = true → ∀ s ∈ check_03e98c852a3e_11.items, accounted check_03e98c852a3e_11 e s = true) :=
  confirmed_iff check_03e98c852a3e_11 e
set_option maxRecDepth 4096 in
example : tests check_03e98c852a3e_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《南宁市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018b07dd185c1697
原文节选
第四十条（节选）　下列容易招致或者孳生病媒生物的场所和设施，其管理者或者经营者应当指定人员负责病媒生物预防控制工作，完善和落实防范、消除病媒生物的制度和措施：（一）医疗卫生机构、学校、宾馆、商场、娱乐场所、机场、港口、车站、公园、农贸市场等人员集中的场所；（二）建筑工地；（三）禽畜养殖场；（四）废品收购站；（五）垃圾转运站、垃圾处理场；（六）公共厕所；（七）地下综合管廊、市政管井、下水道系统；（八）其他容易招致或者孳生病媒生物的场所和设施。
连续编号分项核对·列举事项的分项归属
-/
def check_5c3f6b84805c_40 : Rule :=
  ⟨"下列容易招致或者孳生病媒生物的场所和设施，其管理者或者经营者应当指定人员负责病媒生物预防控制工作，完善和落实防范、消除病媒生物的制度和措施：", .candidate, ["医疗卫生机构、学校、宾馆、商场、娱乐场所、机场、港口、车站、公园、农贸市场等人员集中的场所", "建筑工地", "禽畜养殖场", "废品收购站", "垃圾转运站、垃圾处理场", "公共厕所", "地下综合管廊、市政管井、下水道系统", "其他容易招致或者孳生病媒生物的场所和设施"]⟩
theorem rule_5c3f6b84805c_40 (e : Evidence) :
    confirmed check_5c3f6b84805c_40 e = true ↔ e.sameCase = true ∧ e.common check_5c3f6b84805c_40.head = .yes ∧
      (∃ s ∈ check_5c3f6b84805c_40.items, matched check_5c3f6b84805c_40 e s = true) ∧
      (requiresAll check_5c3f6b84805c_40.mode = true → ∀ s ∈ check_5c3f6b84805c_40.items, accounted check_5c3f6b84805c_40 e s = true) :=
  confirmed_iff check_5c3f6b84805c_40 e
set_option maxRecDepth 4096 in
example : tests check_5c3f6b84805c_40 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《南宁市特种行业治安管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01929e1248c54ae6
原文节选
第三条（节选）　本规定所称特种行业包括：（一）旅馆业；（二）公章刻制业；（三）典当业；（四）印刷业；（五）生产性废旧金属收购业；（六）报废机动车回收拆解业；（七）开锁业；（八）寄卖业；（九）二手机动车交易业；（十）机动车维修业；（十一）按摩服务业；（十二）法律、法规规定的其他特种行业。
连续编号分项核对·列举事项的分项归属
-/
def check_18dd069506f0_3 : Rule :=
  ⟨"本规定所称特种行业包括：", .candidate, ["旅馆业", "公章刻制业", "典当业", "印刷业", "生产性废旧金属收购业", "报废机动车回收拆解业", "开锁业", "寄卖业", "二手机动车交易业", "机动车维修业", "按摩服务业", "法律、法规规定的其他特种行业"]⟩
theorem rule_18dd069506f0_3 (e : Evidence) :
    confirmed check_18dd069506f0_3 e = true ↔ e.sameCase = true ∧ e.common check_18dd069506f0_3.head = .yes ∧
      (∃ s ∈ check_18dd069506f0_3.items, matched check_18dd069506f0_3 e s = true) ∧
      (requiresAll check_18dd069506f0_3.mode = true → ∀ s ∈ check_18dd069506f0_3.items, accounted check_18dd069506f0_3 e s = true) :=
  confirmed_iff check_18dd069506f0_3 e
set_option maxRecDepth 4096 in
example : tests check_18dd069506f0_3 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《南宁市环境噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baeebb22b131e
原文节选
第十六条（节选）　在下列区域内禁止建设排放环境噪声的工业设施：（一）住宅区和其他人口密集区；（二）医院、疗养院、学校、图书馆、幼儿园、老年公寓、机关、科研单位所在的区域；（三）风景名胜区、自然保护区；（四）市、县级人民政府确定的其他重点保护区域。
连续编号分项核对·列举禁令的行为命中
-/
def check_19822b9404c3_16 : Rule :=
  ⟨"在下列区域内禁止建设排放环境噪声的工业设施：", .prohibited, ["住宅区和其他人口密集区", "医院、疗养院、学校、图书馆、幼儿园、老年公寓、机关、科研单位所在的区域", "风景名胜区、自然保护区", "市、县级人民政府确定的其他重点保护区域"]⟩
theorem rule_19822b9404c3_16 (e : Evidence) :
    confirmed check_19822b9404c3_16 e = true ↔ e.sameCase = true ∧ e.common check_19822b9404c3_16.head = .yes ∧
      (∃ s ∈ check_19822b9404c3_16.items, matched check_19822b9404c3_16 e s = true) ∧
      (requiresAll check_19822b9404c3_16.mode = true → ∀ s ∈ check_19822b9404c3_16.items, accounted check_19822b9404c3_16 e s = true) :=
  confirmed_iff check_19822b9404c3_16 e
set_option maxRecDepth 4096 in
example : tests check_19822b9404c3_16 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《南宁市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081749157b2017499abbff30357
原文节选
第十七条（节选）　产生生活垃圾的单位和个人是生活垃圾分类投放的责任主体，应当按照下列规定分类投放生活垃圾：（一）按照可回收物、厨余垃圾、有害垃圾、其他垃圾的分类，分别投入相应标识的收集容器；（二）废旧家具家电等体积较大的废弃物品，单独堆放在生活垃圾分类投放管理责任人指定的地点；（三）厨余垃圾应当滤出水分后投放，不得混入木、竹、塑料等不易于腐烂的物品；（四）易碎或者含有有害液体的垃圾应当在采取防止破损或者渗漏的措施后投放；（五）国家、自治区和本市有关生活垃圾分类投放的其他规定。
连续编号分项核对·列举事项的分项归属
-/
def check_6a263c1c4962_17 : Rule :=
  ⟨"产生生活垃圾的单位和个人是生活垃圾分类投放的责任主体，应当按照下列规定分类投放生活垃圾：", .candidate, ["按照可回收物、厨余垃圾、有害垃圾、其他垃圾的分类，分别投入相应标识的收集容器", "废旧家具家电等体积较大的废弃物品，单独堆放在生活垃圾分类投放管理责任人指定的地点", "厨余垃圾应当滤出水分后投放，不得混入木、竹、塑料等不易于腐烂的物品", "易碎或者含有有害液体的垃圾应当在采取防止破损或者渗漏的措施后投放", "国家、自治区和本市有关生活垃圾分类投放的其他规定"]⟩
theorem rule_6a263c1c4962_17 (e : Evidence) :
    confirmed check_6a263c1c4962_17 e = true ↔ e.sameCase = true ∧ e.common check_6a263c1c4962_17.head = .yes ∧
      (∃ s ∈ check_6a263c1c4962_17.items, matched check_6a263c1c4962_17 e s = true) ∧
      (requiresAll check_6a263c1c4962_17.mode = true → ∀ s ∈ check_6a263c1c4962_17.items, accounted check_6a263c1c4962_17 e s = true) :=
  confirmed_iff check_6a263c1c4962_17 e
set_option maxRecDepth 4096 in
example : tests check_6a263c1c4962_17 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《南宁市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbeaa4f0f13e7
原文节选
第十五条（节选）　公安机关交通管理部门办理电动自行车注册登记时，应当登记下列信息：（一）车辆所有人信息；（二）车辆的外观、铭牌、整车编码、电动机编码等信息；（三）号牌和行驶证信息。
连续编号分项核对·列举事项的分项归属
-/
def check_35a80e532b79_15 : Rule :=
  ⟨"公安机关交通管理部门办理电动自行车注册登记时，应当登记下列信息：", .candidate, ["车辆所有人信息", "车辆的外观、铭牌、整车编码、电动机编码等信息", "号牌和行驶证信息"]⟩
theorem rule_35a80e532b79_15 (e : Evidence) :
    confirmed check_35a80e532b79_15 e = true ↔ e.sameCase = true ∧ e.common check_35a80e532b79_15.head = .yes ∧
      (∃ s ∈ check_35a80e532b79_15.items, matched check_35a80e532b79_15 e s = true) ∧
      (requiresAll check_35a80e532b79_15.mode = true → ∀ s ∈ check_35a80e532b79_15.items, accounted check_35a80e532b79_15 e s = true) :=
  confirmed_iff check_35a80e532b79_15 e
set_option maxRecDepth 4096 in
example : tests check_35a80e532b79_15 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
