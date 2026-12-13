import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《徐州市云龙湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8564d0939
原文节选
第二十五条（节选）　在风景区内从事观光游览等经营服务的车辆、船舶，应当依法检验合格，并遵守以下规定：（一）采用清洁能源；（二）按照规定配备安全、卫生设施；（三）保持车体、船体清洁；（四）按照指定或者划定的路线、航线、水域营运，在指定的站点、码头停靠。
连续编号分项核对·逐项要求的履行记录
-/
def check_1cd05361d3a9_25 : Rule :=
  ⟨"在风景区内从事观光游览等经营服务的车辆、船舶，应当依法检验合格，并遵守以下规定：", .duty, ["采用清洁能源", "按照规定配备安全、卫生设施", "保持车体、船体清洁", "按照指定或者划定的路线、航线、水域营运，在指定的站点、码头停靠"]⟩
theorem rule_1cd05361d3a9_25 (e : Evidence) :
    confirmed check_1cd05361d3a9_25 e = true ↔ e.sameCase = true ∧ e.common check_1cd05361d3a9_25.head = .yes ∧
      (∃ s ∈ check_1cd05361d3a9_25.items, matched check_1cd05361d3a9_25 e s = true) ∧
      (requiresAll check_1cd05361d3a9_25.mode = true → ∀ s ∈ check_1cd05361d3a9_25.items, accounted check_1cd05361d3a9_25 e s = true) :=
  confirmed_iff check_1cd05361d3a9_25 e
set_option maxRecDepth 4096 in
example : tests check_1cd05361d3a9_25 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《徐州市停车场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601658a47b1430e75
原文节选
第二十条（节选）　公共停车场经营管理者应当遵守下列规定：（一）在显著位置明示停车场名称、服务项目、收费依据、收费标准、车位数量和监督电话等事项;（二）施划明显的车位、停泊方向和车辆进出引导标志;（三）工作人员应当佩戴明显标志上岗;（四）有健全的安全和消防管理制度;（五）有完善的设施维护保养制度;（六）定期清点场内车辆，连续停放二十日以上的车辆，及时向公安机关报告;（七）法律、法规以及国家和省、市有关停车管理服务的其他规定。
连续编号分项核对·逐项要求的履行记录
-/
def check_afc6089e8fc8_20 : Rule :=
  ⟨"公共停车场经营管理者应当遵守下列规定：", .duty, ["在显著位置明示停车场名称、服务项目、收费依据、收费标准、车位数量和监督电话等事项", "施划明显的车位、停泊方向和车辆进出引导标志", "工作人员应当佩戴明显标志上岗", "有健全的安全和消防管理制度", "有完善的设施维护保养制度", "定期清点场内车辆，连续停放二十日以上的车辆，及时向公安机关报告", "法律、法规以及国家和省、市有关停车管理服务的其他规定"]⟩
theorem rule_afc6089e8fc8_20 (e : Evidence) :
    confirmed check_afc6089e8fc8_20 e = true ↔ e.sameCase = true ∧ e.common check_afc6089e8fc8_20.head = .yes ∧
      (∃ s ∈ check_afc6089e8fc8_20.items, matched check_afc6089e8fc8_20 e s = true) ∧
      (requiresAll check_afc6089e8fc8_20.mode = true → ∀ s ∈ check_afc6089e8fc8_20.items, accounted check_afc6089e8fc8_20 e s = true) :=
  confirmed_iff check_afc6089e8fc8_20 e
set_option maxRecDepth 4096 in
example : tests check_afc6089e8fc8_20 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《徐州市停车场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601658a47b1430e75
原文节选
第四十条（节选）　本条例用语含义：（一）停车场，是指供机动车停放的场所，包括公共停车场、专用停车场、道路停车泊位；（二）公共停车场，是指供社会公众机动车停放的场所；（三）专用停车场，是指供本单位、本住宅小区机动车停放的场所；（四）道路停车泊位，是指依法在城市道路范围内统一施划的，为公众提供机动车临时停放服务的场所。
连续编号分项核对·列举事项的分项归属
-/
def check_afc6089e8fc8_40 : Rule :=
  ⟨"本条例用语含义：", .candidate, ["停车场，是指供机动车停放的场所，包括公共停车场、专用停车场、道路停车泊位", "公共停车场，是指供社会公众机动车停放的场所", "专用停车场，是指供本单位、本住宅小区机动车停放的场所", "道路停车泊位，是指依法在城市道路范围内统一施划的，为公众提供机动车临时停放服务的场所"]⟩
theorem rule_afc6089e8fc8_40 (e : Evidence) :
    confirmed check_afc6089e8fc8_40 e = true ↔ e.sameCase = true ∧ e.common check_afc6089e8fc8_40.head = .yes ∧
      (∃ s ∈ check_afc6089e8fc8_40.items, matched check_afc6089e8fc8_40 e s = true) ∧
      (requiresAll check_afc6089e8fc8_40.mode = true → ∀ s ∈ check_afc6089e8fc8_40.items, accounted check_afc6089e8fc8_40 e s = true) :=
  confirmed_iff check_afc6089e8fc8_40 e
set_option maxRecDepth 4096 in
example : tests check_afc6089e8fc8_40 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《徐州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a900186580042cd67e9
原文节选
第十二条（节选）　单位申请养犬的，应当向其住所地的县（市、区）公安部门提出书面申请，并符合下列条件：（一）能够独立承担法律责任；（二）有教学、科研、护卫或者表演等特殊需要；（三）具有健全的养犬安全管理制度；（四）有专人管养犬只；（五）设有安全牢固的犬笼、犬舍等设施；（六）法律、法规规定的其他条件。
连续编号分项核对·逐项要求的履行记录
-/
def check_eec5fca10179_12 : Rule :=
  ⟨"单位申请养犬的，应当向其住所地的县（市、区）公安部门提出书面申请，并符合下列条件：", .duty, ["能够独立承担法律责任", "有教学、科研、护卫或者表演等特殊需要", "具有健全的养犬安全管理制度", "有专人管养犬只", "设有安全牢固的犬笼、犬舍等设施", "法律、法规规定的其他条件"]⟩
theorem rule_eec5fca10179_12 (e : Evidence) :
    confirmed check_eec5fca10179_12 e = true ↔ e.sameCase = true ∧ e.common check_eec5fca10179_12.head = .yes ∧
      (∃ s ∈ check_eec5fca10179_12.items, matched check_eec5fca10179_12 e s = true) ∧
      (requiresAll check_eec5fca10179_12.mode = true → ∀ s ∈ check_eec5fca10179_12.items, accounted check_eec5fca10179_12 e s = true) :=
  confirmed_iff check_eec5fca10179_12 e
set_option maxRecDepth 4096 in
example : tests check_eec5fca10179_12 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《徐州市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73201daa78c1
原文节选
第三条（节选）　本条例所称的地名包括以下内容：（一）行政区划名称；（二）村民委员会、居民委员会所在地名称，自然村等聚落名称；（三）山、河、湖、泉、岛等自然地理实体名称；（四）城市公园、自然保护地名称；（五）街路巷名称；（六）开发区、农场、林场、矿区等经济区域名称；（七）具有重要地理方位意义的住宅区、楼宇名称；（八）具有重要地理方位意义的交通运输、水利、电力、通信、气象、市政、文化旅游等设施名称；（九）具有重要地理方位意义的其他地理实体名称。
连续编号分项核对·列举事项的分项归属
-/
def check_9d4a8e95732d_3 : Rule :=
  ⟨"本条例所称的地名包括以下内容：", .candidate, ["行政区划名称", "村民委员会、居民委员会所在地名称，自然村等聚落名称", "山、河、湖、泉、岛等自然地理实体名称", "城市公园、自然保护地名称", "街路巷名称", "开发区、农场、林场、矿区等经济区域名称", "具有重要地理方位意义的住宅区、楼宇名称", "具有重要地理方位意义的交通运输、水利、电力、通信、气象、市政、文化旅游等设施名称", "具有重要地理方位意义的其他地理实体名称"]⟩
theorem rule_9d4a8e95732d_3 (e : Evidence) :
    confirmed check_9d4a8e95732d_3 e = true ↔ e.sameCase = true ∧ e.common check_9d4a8e95732d_3.head = .yes ∧
      (∃ s ∈ check_9d4a8e95732d_3.items, matched check_9d4a8e95732d_3 e s = true) ∧
      (requiresAll check_9d4a8e95732d_3.mode = true → ∀ s ∈ check_9d4a8e95732d_3.items, accounted check_9d4a8e95732d_3 e s = true) :=
  confirmed_iff check_9d4a8e95732d_3 e
set_option maxRecDepth 4096 in
example : tests check_9d4a8e95732d_3 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《徐州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6ef931600a92
原文节选
第十五条（节选）　城市绿地保护和管理责任按照下列规定确定：（一）公园绿地、防护绿地、道路绿地、其他绿地按照权属或者政府授权分别由园林绿化、城市管理、水务、交通运输等部门和相关机构负责；（二）单位附属绿地和单位管界内的防护绿地由该单位负责；（三）居住区绿地实行物业管理的，由物业服务企业按照约定负责；未实行物业管理的，由街道办事处或者镇人民政府负责。
连续编号分项核对·列举事项的分项归属
-/
def check_8d4a2f4ec2d1_15 : Rule :=
  ⟨"城市绿地保护和管理责任按照下列规定确定：", .candidate, ["公园绿地、防护绿地、道路绿地、其他绿地按照权属或者政府授权分别由园林绿化、城市管理、水务、交通运输等部门和相关机构负责", "单位附属绿地和单位管界内的防护绿地由该单位负责", "居住区绿地实行物业管理的，由物业服务企业按照约定负责；未实行物业管理的，由街道办事处或者镇人民政府负责"]⟩
theorem rule_8d4a2f4ec2d1_15 (e : Evidence) :
    confirmed check_8d4a2f4ec2d1_15 e = true ↔ e.sameCase = true ∧ e.common check_8d4a2f4ec2d1_15.head = .yes ∧
      (∃ s ∈ check_8d4a2f4ec2d1_15.items, matched check_8d4a2f4ec2d1_15 e s = true) ∧
      (requiresAll check_8d4a2f4ec2d1_15.mode = true → ∀ s ∈ check_8d4a2f4ec2d1_15.items, accounted check_8d4a2f4ec2d1_15 e s = true) :=
  confirmed_iff check_8d4a2f4ec2d1_15 e
set_option maxRecDepth 4096 in
example : tests check_8d4a2f4ec2d1_15 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《徐州市基础教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804affc5f44d88
原文节选
第四十七条（节选）　县（市）、区人民政府及其有关部门违反本条例规定，有下列情形之一的，由上级人民政府或者有关部门责令限期改正，对直接负责的主管人员和其他直接责任人员依法给予处分：（一）中小学（幼儿园）教育教学设施设备的配置不符合本条例有关规定；（二）教职工编制管理、教师配备不符合本条例规定；（三）未经教育主管部门同意，抽调借用中小学（幼儿园）教师；（四）违反规定安排涉及中小学（幼儿园）相关活动；（五）未建立教育评价体系。
连续编号分项核对·择一事由的触发
-/
def check_66676db82969_47 : Rule :=
  ⟨"县（市）、区人民政府及其有关部门违反本条例规定，有下列情形之一的，由上级人民政府或者有关部门责令限期改正，对直接负责的主管人员和其他直接责任人员依法给予处分：", .reason, ["中小学（幼儿园）教育教学设施设备的配置不符合本条例有关规定", "教职工编制管理、教师配备不符合本条例规定", "未经教育主管部门同意，抽调借用中小学（幼儿园）教师", "违反规定安排涉及中小学（幼儿园）相关活动", "未建立教育评价体系"]⟩
theorem rule_66676db82969_47 (e : Evidence) :
    confirmed check_66676db82969_47 e = true ↔ e.sameCase = true ∧ e.common check_66676db82969_47.head = .yes ∧
      (∃ s ∈ check_66676db82969_47.items, matched check_66676db82969_47 e s = true) ∧
      (requiresAll check_66676db82969_47.mode = true → ∀ s ∈ check_66676db82969_47.items, accounted check_66676db82969_47 e s = true) :=
  confirmed_iff check_66676db82969_47 e
set_option maxRecDepth 4096 in
example : tests check_66676db82969_47 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《徐州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ac1f6b4b0a34
原文节选
第四十九条（节选）　下列行为纳入公共信用信息系统：（一）设计、施工单位违反本条例规定进行违法设计、施工被处罚的；（二）房屋安全鉴定单位违反本条例规定，提供虚假鉴定报告被处罚的；（三）违反本条例规定，违法拆改变动房屋结构情节严重或者拒不履行危险房屋治理责任可能危及公共安全被处罚的。
连续编号分项核对·列举事项的分项归属
-/
def check_63d14417e4a3_49 : Rule :=
  ⟨"下列行为纳入公共信用信息系统：", .candidate, ["设计、施工单位违反本条例规定进行违法设计、施工被处罚的", "房屋安全鉴定单位违反本条例规定，提供虚假鉴定报告被处罚的", "违反本条例规定，违法拆改变动房屋结构情节严重或者拒不履行危险房屋治理责任可能危及公共安全被处罚的"]⟩
theorem rule_63d14417e4a3_49 (e : Evidence) :
    confirmed check_63d14417e4a3_49 e = true ↔ e.sameCase = true ∧ e.common check_63d14417e4a3_49.head = .yes ∧
      (∃ s ∈ check_63d14417e4a3_49.items, matched check_63d14417e4a3_49 e s = true) ∧
      (requiresAll check_63d14417e4a3_49.mode = true → ∀ s ∈ check_63d14417e4a3_49.items, accounted check_63d14417e4a3_49 e s = true) :=
  confirmed_iff check_63d14417e4a3_49 e
set_option maxRecDepth 4096 in
example : tests check_63d14417e4a3_49 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《徐州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807098530f5c
原文节选
第十六条（节选）　建设工程施工，按照规范要求采取下列扬尘污染防治措施：（一）施工工地周围设置硬质围挡，易产生扬尘的区域设置喷淋设施，并进行妥善维护；（二）施工工地出入口、主要道路、材料加工区和堆放区场地等进行硬化处理，裸露场地、土堆、基坑等采取绿化、遮盖、喷洒抑尘等防尘措施；（三）施工工地出入口设置车辆冲洗设施，并对驶出车辆进行冲洗，保持出入口道路清洁，路面不得有明显可见泥土、物料；（四）施工工地内建筑垃圾等物料及时清运；在场地内堆存的，采用密闭式防尘网遮盖。
连续编号分项核对·列举事项的分项归属
-/
def check_daf7360b461e_16 : Rule :=
  ⟨"建设工程施工，按照规范要求采取下列扬尘污染防治措施：", .candidate, ["施工工地周围设置硬质围挡，易产生扬尘的区域设置喷淋设施，并进行妥善维护", "施工工地出入口、主要道路、材料加工区和堆放区场地等进行硬化处理，裸露场地、土堆、基坑等采取绿化、遮盖、喷洒抑尘等防尘措施", "施工工地出入口设置车辆冲洗设施，并对驶出车辆进行冲洗，保持出入口道路清洁，路面不得有明显可见泥土、物料", "施工工地内建筑垃圾等物料及时清运；在场地内堆存的，采用密闭式防尘网遮盖"]⟩
theorem rule_daf7360b461e_16 (e : Evidence) :
    confirmed check_daf7360b461e_16 e = true ↔ e.sameCase = true ∧ e.common check_daf7360b461e_16.head = .yes ∧
      (∃ s ∈ check_daf7360b461e_16.items, matched check_daf7360b461e_16 e s = true) ∧
      (requiresAll check_daf7360b461e_16.mode = true → ∀ s ∈ check_daf7360b461e_16.items, accounted check_daf7360b461e_16 e s = true) :=
  confirmed_iff check_daf7360b461e_16 e
set_option maxRecDepth 4096 in
example : tests check_daf7360b461e_16 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《徐州市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db85ef4be779a
原文节选
第四十二条（节选）　市数据主管部门应当会同有关部门依托公共数据平台，采取下列措施，对公共数据共享与授权运营中涉及的个人信息处理活动实施监督管理：（一）通过数字身份认证、授权协议存证等技术手段，核验个人信息处理者是否依法取得个人授权或者符合其他法定情形；（二）对个人信息收集、存储、使用、加工、传输、提供、公开、销毁等处理活动实施动态监测，确保处理活动与处理目的直接相关，并限于实现处理目的所必需的最小范围；（三）建立处理敏感个人信息的必要性评估标准，定期对个人信息处理者的相关行为进行审计，监督其是否依法履行告知同意义务并采取严格保护措施；（四）推动建立便捷的授权管理、撤回同意、注销账户等通道，支持个人依法行使其知情权、决定权等合法权益。
连续编号分项核对·列举事项的分项归属
-/
def check_bbd1aecc70a7_42 : Rule :=
  ⟨"市数据主管部门应当会同有关部门依托公共数据平台，采取下列措施，对公共数据共享与授权运营中涉及的个人信息处理活动实施监督管理：", .candidate, ["通过数字身份认证、授权协议存证等技术手段，核验个人信息处理者是否依法取得个人授权或者符合其他法定情形", "对个人信息收集、存储、使用、加工、传输、提供、公开、销毁等处理活动实施动态监测，确保处理活动与处理目的直接相关，并限于实现处理目的所必需的最小范围", "建立处理敏感个人信息的必要性评估标准，定期对个人信息处理者的相关行为进行审计，监督其是否依法履行告知同意义务并采取严格保护措施", "推动建立便捷的授权管理、撤回同意、注销账户等通道，支持个人依法行使其知情权、决定权等合法权益"]⟩
theorem rule_bbd1aecc70a7_42 (e : Evidence) :
    confirmed check_bbd1aecc70a7_42 e = true ↔ e.sameCase = true ∧ e.common check_bbd1aecc70a7_42.head = .yes ∧
      (∃ s ∈ check_bbd1aecc70a7_42.items, matched check_bbd1aecc70a7_42 e s = true) ∧
      (requiresAll check_bbd1aecc70a7_42.mode = true → ∀ s ∈ check_bbd1aecc70a7_42.items, accounted check_bbd1aecc70a7_42 e s = true) :=
  confirmed_iff check_bbd1aecc70a7_42 e
set_option maxRecDepth 4096 in
example : tests check_bbd1aecc70a7_42 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《徐州市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195412a6efe20d7
原文节选
第四条（节选）　本条例所称淮海战役红色资源，是指与淮海战役相关的具有历史价值、纪念意义、教育意义的下列物质资源和非物质资源：（一）重要旧址、遗址、代表性建筑、纪念设施或者场所等淮海战役不可移动红色物质资源；（二）重要档案、文献、手稿、实物、声像资料等淮海战役可移动红色物质资源；（三）英雄模范人物和集体的形象、事迹，人民群众支前故事，以及具有重要影响的文艺作品、口述记忆、红色地名等淮海战役红色非物质资源。
连续编号分项核对·列举事项的分项归属
-/
def check_735915ceab09_4 : Rule :=
  ⟨"本条例所称淮海战役红色资源，是指与淮海战役相关的具有历史价值、纪念意义、教育意义的下列物质资源和非物质资源：", .candidate, ["重要旧址、遗址、代表性建筑、纪念设施或者场所等淮海战役不可移动红色物质资源", "重要档案、文献、手稿、实物、声像资料等淮海战役可移动红色物质资源", "英雄模范人物和集体的形象、事迹，人民群众支前故事，以及具有重要影响的文艺作品、口述记忆、红色地名等淮海战役红色非物质资源"]⟩
theorem rule_735915ceab09_4 (e : Evidence) :
    confirmed check_735915ceab09_4 e = true ↔ e.sameCase = true ∧ e.common check_735915ceab09_4.head = .yes ∧
      (∃ s ∈ check_735915ceab09_4.items, matched check_735915ceab09_4 e s = true) ∧
      (requiresAll check_735915ceab09_4.mode = true → ∀ s ∈ check_735915ceab09_4.items, accounted check_735915ceab09_4 e s = true) :=
  confirmed_iff check_735915ceab09_4 e
set_option maxRecDepth 4096 in
example : tests check_735915ceab09_4 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《徐州市爱国卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cad1680b3b
原文节选
第十六条（节选）　市区内的下列公共场所禁止吸烟：（一）影剧院、录像厅、歌舞厅、音乐厅（室）；（二）图书馆、博物馆、美术馆、展览馆、体育馆；（三）车站、机场、港口的候车（机、船）室、售票厅以及公共交通工具内；（四）学校的教学区、幼儿园、托儿所；（五）医疗机构的诊疗区、候诊区、病房区；（六）金融业及邮电业的营业厅；（七）商场（店）的经营场所；（八）宾馆的接待厅、餐厅；（九）会堂；（十）其他禁止吸烟的公共场所。
连续编号分项核对·列举禁令的行为命中
-/
def check_e049e6c4dd10_16 : Rule :=
  ⟨"市区内的下列公共场所禁止吸烟：", .prohibited, ["影剧院、录像厅、歌舞厅、音乐厅（室）", "图书馆、博物馆、美术馆、展览馆、体育馆", "车站、机场、港口的候车（机、船）室、售票厅以及公共交通工具内", "学校的教学区、幼儿园、托儿所", "医疗机构的诊疗区、候诊区、病房区", "金融业及邮电业的营业厅", "商场（店）的经营场所", "宾馆的接待厅、餐厅", "会堂", "其他禁止吸烟的公共场所"]⟩
theorem rule_e049e6c4dd10_16 (e : Evidence) :
    confirmed check_e049e6c4dd10_16 e = true ↔ e.sameCase = true ∧ e.common check_e049e6c4dd10_16.head = .yes ∧
      (∃ s ∈ check_e049e6c4dd10_16.items, matched check_e049e6c4dd10_16 e s = true) ∧
      (requiresAll check_e049e6c4dd10_16.mode = true → ∀ s ∈ check_e049e6c4dd10_16.items, accounted check_e049e6c4dd10_16 e s = true) :=
  confirmed_iff check_e049e6c4dd10_16 e
set_option maxRecDepth 4096 in
example : tests check_e049e6c4dd10_16 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《徐州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a90018658001bb267e8
原文节选
第四十八条（节选）　电梯维护保养单位违反本条例第二十四条规定，有下列行为之一，由特种设备安全监督管理部门责令限期整改，并处一万元以上十万元以下罚款：（一）对电梯进行维护保养间隔时间超过十五日的；（二）对维护保养的电梯自行检测间隔期超过六个月的；（三）除不可抗力外，接到乘客被困故障报告后，三十分钟内未赶到现场实施救援的。
连续编号分项核对·择一事由的触发
-/
def check_5df0436db855_48 : Rule :=
  ⟨"电梯维护保养单位违反本条例第二十四条规定，有下列行为之一，由特种设备安全监督管理部门责令限期整改，并处一万元以上十万元以下罚款：", .reason, ["对电梯进行维护保养间隔时间超过十五日的", "对维护保养的电梯自行检测间隔期超过六个月的", "除不可抗力外，接到乘客被困故障报告后，三十分钟内未赶到现场实施救援的"]⟩
theorem rule_5df0436db855_48 (e : Evidence) :
    confirmed check_5df0436db855_48 e = true ↔ e.sameCase = true ∧ e.common check_5df0436db855_48.head = .yes ∧
      (∃ s ∈ check_5df0436db855_48.items, matched check_5df0436db855_48 e s = true) ∧
      (requiresAll check_5df0436db855_48.mode = true → ∀ s ∈ check_5df0436db855_48.items, accounted check_5df0436db855_48 e s = true) :=
  confirmed_iff check_5df0436db855_48 e
set_option maxRecDepth 4096 in
example : tests check_5df0436db855_48 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《徐州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a90018658001bb267e8
原文节选
第五十四条（节选）　本条例所称的严重事故隐患，包括使用以下情形的电梯：（一）非法生产或者利用废旧零部件拼装的电梯；（二）主要部件、安全保护装置失效或者缺失的电梯；（三）发生事故后未经全面检查的电梯；（四）国家明令淘汰的电梯；（五）因电梯设备本体原因导致检验不合格的电梯。
连续编号分项核对·列举事项的分项归属
-/
def check_5df0436db855_54 : Rule :=
  ⟨"本条例所称的严重事故隐患，包括使用以下情形的电梯：", .candidate, ["非法生产或者利用废旧零部件拼装的电梯", "主要部件、安全保护装置失效或者缺失的电梯", "发生事故后未经全面检查的电梯", "国家明令淘汰的电梯", "因电梯设备本体原因导致检验不合格的电梯"]⟩
theorem rule_5df0436db855_54 (e : Evidence) :
    confirmed check_5df0436db855_54 e = true ↔ e.sameCase = true ∧ e.common check_5df0436db855_54.head = .yes ∧
      (∃ s ∈ check_5df0436db855_54.items, matched check_5df0436db855_54 e s = true) ∧
      (requiresAll check_5df0436db855_54.mode = true → ∀ s ∈ check_5df0436db855_54.items, accounted check_5df0436db855_54 e s = true) :=
  confirmed_iff check_5df0436db855_54 e
set_option maxRecDepth 4096 in
example : tests check_5df0436db855_54 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《徐州市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d6529fce00b6
原文节选
第十二条（节选）　计划用水户的年度用水计划根据下列内容下达：（一）用水计划申请；（二）行业用水定额；（三）本行政区域节约用水规划和年度用水计划；（四）用水户本年度生产、经营、服务总量以及下年度生产、经营、服务预计增减量；（五）国家产业政策。
连续编号分项核对·列举事项的分项归属
-/
def check_0ff0dd7d5023_12 : Rule :=
  ⟨"计划用水户的年度用水计划根据下列内容下达：", .candidate, ["用水计划申请", "行业用水定额", "本行政区域节约用水规划和年度用水计划", "用水户本年度生产、经营、服务总量以及下年度生产、经营、服务预计增减量", "国家产业政策"]⟩
theorem rule_0ff0dd7d5023_12 (e : Evidence) :
    confirmed check_0ff0dd7d5023_12 e = true ↔ e.sameCase = true ∧ e.common check_0ff0dd7d5023_12.head = .yes ∧
      (∃ s ∈ check_0ff0dd7d5023_12.items, matched check_0ff0dd7d5023_12 e s = true) ∧
      (requiresAll check_0ff0dd7d5023_12.mode = true → ∀ s ∈ check_0ff0dd7d5023_12.items, accounted check_0ff0dd7d5023_12 e s = true) :=
  confirmed_iff check_0ff0dd7d5023_12 e
set_option maxRecDepth 4096 in
example : tests check_0ff0dd7d5023_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
