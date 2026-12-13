import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《西藏自治区人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018b1343ca63117d
原文节选
第七条（节选）　基层人民法院采取下列方式对人民调解组织的调解活动进行业务指导：（一）协助司法行政部门做好人民调解员培训工作；（二）邀请人民调解员旁听依法公开审理的案件。
连续编号分项核对·列举事项的分项归属
-/
def check_396b79cd5006_7 : Rule :=
  ⟨"基层人民法院采取下列方式对人民调解组织的调解活动进行业务指导：", .candidate, ["协助司法行政部门做好人民调解员培训工作", "邀请人民调解员旁听依法公开审理的案件"]⟩
theorem rule_396b79cd5006_7 (e : Evidence) :
    confirmed check_396b79cd5006_7 e = true ↔ e.sameCase = true ∧ e.common check_396b79cd5006_7.head = .yes ∧
      (∃ s ∈ check_396b79cd5006_7.items, matched check_396b79cd5006_7 e s = true) ∧
      (requiresAll check_396b79cd5006_7.mode = true → ∀ s ∈ check_396b79cd5006_7.items, accounted check_396b79cd5006_7 e s = true) :=
  confirmed_iff check_396b79cd5006_7 e
set_option maxRecDepth 4096 in
example : tests check_396b79cd5006_7 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《西藏自治区人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018b1343ca63117d
原文节选
第二十七条（节选）　人民调解组织不得调解下列纠纷：（一）法律法规规定只能由专门机关管辖处理或者禁止采用人民调解方式解决的；（二）人民法院、人民检察院、公安机关或者其他行政机关已经依法解决或者受理且未委托人民调解委员会进行调解的；（三）一方当事人明确拒绝调解的。
连续编号分项核对·列举禁令的行为命中
-/
def check_396b79cd5006_27 : Rule :=
  ⟨"人民调解组织不得调解下列纠纷：", .prohibited, ["法律法规规定只能由专门机关管辖处理或者禁止采用人民调解方式解决的", "人民法院、人民检察院、公安机关或者其他行政机关已经依法解决或者受理且未委托人民调解委员会进行调解的", "一方当事人明确拒绝调解的"]⟩
theorem rule_396b79cd5006_27 (e : Evidence) :
    confirmed check_396b79cd5006_27 e = true ↔ e.sameCase = true ∧ e.common check_396b79cd5006_27.head = .yes ∧
      (∃ s ∈ check_396b79cd5006_27.items, matched check_396b79cd5006_27 e s = true) ∧
      (requiresAll check_396b79cd5006_27.mode = true → ∀ s ∈ check_396b79cd5006_27.items, accounted check_396b79cd5006_27 e s = true) :=
  confirmed_iff check_396b79cd5006_27 e
set_option maxRecDepth 4096 in
example : tests check_396b79cd5006_27 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《西藏自治区公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816a75d412151e
原文节选
第十八条（节选）　辅警应当履行下列义务：（一）遵守宪法、法律法规和公安机关的规章制度；（二）维护国家安全、荣誉和利益，坚决反对分裂，维护国家统一和民族团结；（三）为人民服务，接受人民监督；（四）服从公安机关管理，听从人民警察指挥，按照权限和程序文明履职；（五）遵守工作纪律，保守国家秘密和工作秘密；（六）遵守社会公德、职业道德和家庭美德，尊重民族风俗习惯；（七）法律法规规定和劳动合同约定的其他义务。
连续编号分项核对·逐项要求的履行记录
-/
def check_07d966e92372_18 : Rule :=
  ⟨"辅警应当履行下列义务：", .duty, ["遵守宪法、法律法规和公安机关的规章制度", "维护国家安全、荣誉和利益，坚决反对分裂，维护国家统一和民族团结", "为人民服务，接受人民监督", "服从公安机关管理，听从人民警察指挥，按照权限和程序文明履职", "遵守工作纪律，保守国家秘密和工作秘密", "遵守社会公德、职业道德和家庭美德，尊重民族风俗习惯", "法律法规规定和劳动合同约定的其他义务"]⟩
theorem rule_07d966e92372_18 (e : Evidence) :
    confirmed check_07d966e92372_18 e = true ↔ e.sameCase = true ∧ e.common check_07d966e92372_18.head = .yes ∧
      (∃ s ∈ check_07d966e92372_18.items, matched check_07d966e92372_18 e s = true) ∧
      (requiresAll check_07d966e92372_18.mode = true → ∀ s ∈ check_07d966e92372_18.items, accounted check_07d966e92372_18 e s = true) :=
  confirmed_iff check_07d966e92372_18 e
set_option maxRecDepth 4096 in
example : tests check_07d966e92372_18 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《西藏自治区公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865e8a524be
原文节选
第三十七条（节选）　公路养护作业按照下列安全规定进行：（一）公路养护作业应当避开交通高峰时段；（二）在夜间和恶劣天气进行公路养护作业时，现场应当设置警示标志或灯光信号；（三）公路养护作业用料应当堆放至公路一侧，不得占用公路通行路面；（四）通过公路养护施工路段的车辆和行人应当遵守施工现场秩序，服从现场管理人员的指挥，维护公路畅通；（五）公路养护作业时，车辆、行人需绕道通行或中断交通的，施工单位应当按照本条例第二十五条规定执行。
连续编号分项核对·列举事项的分项归属
-/
def check_e82a8b2dd0b1_37 : Rule :=
  ⟨"公路养护作业按照下列安全规定进行：", .candidate, ["公路养护作业应当避开交通高峰时段", "在夜间和恶劣天气进行公路养护作业时，现场应当设置警示标志或灯光信号", "公路养护作业用料应当堆放至公路一侧，不得占用公路通行路面", "通过公路养护施工路段的车辆和行人应当遵守施工现场秩序，服从现场管理人员的指挥，维护公路畅通", "公路养护作业时，车辆、行人需绕道通行或中断交通的，施工单位应当按照本条例第二十五条规定执行"]⟩
theorem rule_e82a8b2dd0b1_37 (e : Evidence) :
    confirmed check_e82a8b2dd0b1_37 e = true ↔ e.sameCase = true ∧ e.common check_e82a8b2dd0b1_37.head = .yes ∧
      (∃ s ∈ check_e82a8b2dd0b1_37.items, matched check_e82a8b2dd0b1_37 e s = true) ∧
      (requiresAll check_e82a8b2dd0b1_37.mode = true → ∀ s ∈ check_e82a8b2dd0b1_37.items, accounted check_e82a8b2dd0b1_37 e s = true) :=
  confirmed_iff check_e82a8b2dd0b1_37 e
set_option maxRecDepth 4096 in
example : tests check_e82a8b2dd0b1_37 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《西藏自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301658dc4a9d50eed
原文节选
第四十条（节选）　自治区人民政府司法行政部门、地（市）行署（人民政府）司法行政部门应当对司法鉴定机构和司法鉴定人的下列事项进行监督、检查：（一）遵守法律、法规的情况；（二）遵守司法鉴定程序、技术标准和技术操作规范的情况；（三）业务开展和鉴定质量情况；（四）遵守执业规则、职业道德和职业纪律的情况；（五）制定和执行管理制度情况；（六）法律、法规规定的其他事项。
连续编号分项核对·列举事项的分项归属
-/
def check_81acc089d611_40 : Rule :=
  ⟨"自治区人民政府司法行政部门、地（市）行署（人民政府）司法行政部门应当对司法鉴定机构和司法鉴定人的下列事项进行监督、检查：", .candidate, ["遵守法律、法规的情况", "遵守司法鉴定程序、技术标准和技术操作规范的情况", "业务开展和鉴定质量情况", "遵守执业规则、职业道德和职业纪律的情况", "制定和执行管理制度情况", "法律、法规规定的其他事项"]⟩
theorem rule_81acc089d611_40 (e : Evidence) :
    confirmed check_81acc089d611_40 e = true ↔ e.sameCase = true ∧ e.common check_81acc089d611_40.head = .yes ∧
      (∃ s ∈ check_81acc089d611_40.items, matched check_81acc089d611_40 e s = true) ∧
      (requiresAll check_81acc089d611_40.mode = true → ∀ s ∈ check_81acc089d611_40.items, accounted check_81acc089d611_40 e s = true) :=
  confirmed_iff check_81acc089d611_40 e
set_option maxRecDepth 4096 in
example : tests check_81acc089d611_40 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《西藏自治区各级人民代表大会常务委员会监督工作暂行条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3a25033a1
原文节选
第七条（节选）　自治区各级人大常委会从以下方面对下一级人大及其常委会的工作进行指导和监督：(一)宪法、法律、行政法规、地方性法规的遵守和执行情况；(二)上级人大及其常委会的决议、决定的执行情况；(三)人大及其常委会作出的决议、决定是否适当。
连续编号分项核对·列举事项的分项归属
-/
def check_89497bbd3ef3_7 : Rule :=
  ⟨"自治区各级人大常委会从以下方面对下一级人大及其常委会的工作进行指导和监督：", .candidate, ["宪法、法律、行政法规、地方性法规的遵守和执行情况", "上级人大及其常委会的决议、决定的执行情况", "人大及其常委会作出的决议、决定是否适当"]⟩
theorem rule_89497bbd3ef3_7 (e : Evidence) :
    confirmed check_89497bbd3ef3_7 e = true ↔ e.sameCase = true ∧ e.common check_89497bbd3ef3_7.head = .yes ∧
      (∃ s ∈ check_89497bbd3ef3_7.items, matched check_89497bbd3ef3_7 e s = true) ∧
      (requiresAll check_89497bbd3ef3_7.mode = true → ∀ s ∈ check_89497bbd3ef3_7.items, accounted check_89497bbd3ef3_7 e s = true) :=
  confirmed_iff check_89497bbd3ef3_7 e
set_option maxRecDepth 4096 in
example : tests check_89497bbd3ef3_7 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《西藏自治区各级人民代表大会常务委员会监督工作暂行条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3a25033a1
原文节选
第十九条（节选）　自治区各级人民代表大会常务委员会对受监督的国家机关和工作人员的下列行为，应当予以纠正或追究责任：(一)发布与宪法、法律、法规和人民代表大会及其常务委员会的决议、决定相抵触的规章、决议、决定和命令的；(二)对地方性法规进行错误解释和批复的；(三)拒不执行上级和本级人民代表大会常务委员会的决议、决定的；(四)拒不到会报告工作、答复质询和询问的；(五)阻障进行视察、调查工作的；(六)对人大常委会及其办事机构交办的事项和案件不答复、不报告、不处理的；(七)滥用、错用审判权、检察权和行政司法权的；(八)下一级人大及其常委会违法选举、罢免和任命、撤换国家机关工作人员的；(九)渎职、失职和其他违宪、违法行为。
连续编号分项核对·列举事项的分项归属
-/
def check_89497bbd3ef3_19 : Rule :=
  ⟨"自治区各级人民代表大会常务委员会对受监督的国家机关和工作人员的下列行为，应当予以纠正或追究责任：", .candidate, ["发布与宪法、法律、法规和人民代表大会及其常务委员会的决议、决定相抵触的规章、决议、决定和命令的", "对地方性法规进行错误解释和批复的", "拒不执行上级和本级人民代表大会常务委员会的决议、决定的", "拒不到会报告工作、答复质询和询问的", "阻障进行视察、调查工作的", "对人大常委会及其办事机构交办的事项和案件不答复、不报告、不处理的", "滥用、错用审判权、检察权和行政司法权的", "下一级人大及其常委会违法选举、罢免和任命、撤换国家机关工作人员的", "渎职、失职和其他违宪、违法行为"]⟩
theorem rule_89497bbd3ef3_19 (e : Evidence) :
    confirmed check_89497bbd3ef3_19 e = true ↔ e.sameCase = true ∧ e.common check_89497bbd3ef3_19.head = .yes ∧
      (∃ s ∈ check_89497bbd3ef3_19.items, matched check_89497bbd3ef3_19 e s = true) ∧
      (requiresAll check_89497bbd3ef3_19.mode = true → ∀ s ∈ check_89497bbd3ef3_19.items, accounted check_89497bbd3ef3_19 e s = true) :=
  confirmed_iff check_89497bbd3ef3_19 e
set_option maxRecDepth 4096 in
example : tests check_89497bbd3ef3_19 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《西藏自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139bb762923b3
原文节选
第二十七条（节选）　施工单位应当采取以下措施，防治沙（扬）尘污染：（一）按照规范要求设置硬质围挡，实行封闭施工；（二）在施工现场出入口公示扬尘污染控制措施、负责人、环保监督员、扬尘监督管理主管部门、举报电话等信息；（三）对施工现场内主要道路与物料堆放场地进行硬化，对其他场地进行覆盖或者临时绿化，对土方集中堆放并采取覆盖或者固化措施；（四）气象预报风速达到四级以上时，停止土石方作业、拆除作业以及其他可能产生扬尘污染的施工作业；（五）在施工现场出入口设置车辆冲洗设施，施工车辆经除泥、冲洗后方能驶出工地，不得带泥上路行驶；在车辆清洗处配套设置排水、泥浆沉淀设施；（六）建设工程施工现场道路及出入口周边一百米以内的道路不得有泥土和建筑垃圾；（七）房屋建筑工程施工应当随建筑物墙体上升，同步搭建外脚手架，并设置高于作业面且符合安全要求的密目式安全网；（八）市政工程建设及维护施工需要开挖的，在施工过程中应当分片或者分段开挖，及时覆盖破损路面，并采取洒水等措施防止扬尘污染；开挖施工完成后，及时修复路面；（九）按照规定及时清运建筑土方、工程渣土、建筑垃圾等。
连续编号分项核对·逐项要求的履行记录
-/
def check_1c5e40ec8ca9_27 : Rule :=
  ⟨"施工单位应当采取以下措施，防治沙（扬）尘污染：", .duty, ["按照规范要求设置硬质围挡，实行封闭施工", "在施工现场出入口公示扬尘污染控制措施、负责人、环保监督员、扬尘监督管理主管部门、举报电话等信息", "对施工现场内主要道路与物料堆放场地进行硬化，对其他场地进行覆盖或者临时绿化，对土方集中堆放并采取覆盖或者固化措施", "气象预报风速达到四级以上时，停止土石方作业、拆除作业以及其他可能产生扬尘污染的施工作业", "在施工现场出入口设置车辆冲洗设施，施工车辆经除泥、冲洗后方能驶出工地，不得带泥上路行驶；在车辆清洗处配套设置排水、泥浆沉淀设施", "建设工程施工现场道路及出入口周边一百米以内的道路不得有泥土和建筑垃圾", "房屋建筑工程施工应当随建筑物墙体上升，同步搭建外脚手架，并设置高于作业面且符合安全要求的密目式安全网", "市政工程建设及维护施工需要开挖的，在施工过程中应当分片或者分段开挖，及时覆盖破损路面，并采取洒水等措施防止扬尘污染；开挖施工完成后，及时修复路面", "按照规定及时清运建筑土方、工程渣土、建筑垃圾等"]⟩
theorem rule_1c5e40ec8ca9_27 (e : Evidence) :
    confirmed check_1c5e40ec8ca9_27 e = true ↔ e.sameCase = true ∧ e.common check_1c5e40ec8ca9_27.head = .yes ∧
      (∃ s ∈ check_1c5e40ec8ca9_27.items, matched check_1c5e40ec8ca9_27 e s = true) ∧
      (requiresAll check_1c5e40ec8ca9_27.mode = true → ∀ s ∈ check_1c5e40ec8ca9_27.items, accounted check_1c5e40ec8ca9_27 e s = true) :=
  confirmed_iff check_1c5e40ec8ca9_27 e
set_option maxRecDepth 4096 in
example : tests check_1c5e40ec8ca9_27 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《西藏自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019149bd4d3a121b
原文节选
第四十三条（节选）　从业人员在生产经营活动中，享有下列权利：（一）依法与生产经营单位签订劳动合同，并在劳动合同中载明保障劳动安全、防止职业危害以及办理工伤保险等事项；（二）了解其作业场所、工作岗位存在的危险因素以及防范、应急措施；（三）无偿获得工作所需的符合国家标准或者行业标准、地方标准的劳动防护用品；（四）对本单位安全生产工作中存在的问题提出建议、批评、检举和控告；（五）拒绝违章指挥、强令冒险作业；（六）发现直接危及人身安全的紧急情况时，可以停止作业或者采取可能的应急措施后撤离作业场所；（七）因生产安全事故受到损害后依法要求赔偿；（八）法律、法规规定的其他权利。
连续编号分项核对·列举事项的分项归属
-/
def check_c565314c7ae0_43 : Rule :=
  ⟨"从业人员在生产经营活动中，享有下列权利：", .candidate, ["依法与生产经营单位签订劳动合同，并在劳动合同中载明保障劳动安全、防止职业危害以及办理工伤保险等事项", "了解其作业场所、工作岗位存在的危险因素以及防范、应急措施", "无偿获得工作所需的符合国家标准或者行业标准、地方标准的劳动防护用品", "对本单位安全生产工作中存在的问题提出建议、批评、检举和控告", "拒绝违章指挥、强令冒险作业", "发现直接危及人身安全的紧急情况时，可以停止作业或者采取可能的应急措施后撤离作业场所", "因生产安全事故受到损害后依法要求赔偿", "法律、法规规定的其他权利"]⟩
theorem rule_c565314c7ae0_43 (e : Evidence) :
    confirmed check_c565314c7ae0_43 e = true ↔ e.sameCase = true ∧ e.common check_c565314c7ae0_43.head = .yes ∧
      (∃ s ∈ check_c565314c7ae0_43.items, matched check_c565314c7ae0_43 e s = true) ∧
      (requiresAll check_c565314c7ae0_43.mode = true → ∀ s ∈ check_c565314c7ae0_43.items, accounted check_c565314c7ae0_43 e s = true) :=
  confirmed_iff check_c565314c7ae0_43 e
set_option maxRecDepth 4096 in
example : tests check_c565314c7ae0_43 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《西藏自治区实施《中华人民共和国促进科技成果转化法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167aba35b6220d4
原文节选
第十一条（节选）　对下列科技成果转化项目，自治区通过政府采购、研究开发资助、发布产业技术指导目录、示范推广等方式予以支持：(一)能够显著提高产业技术水平、经济效益或者能够形成促进社会经济健康发展的新产业的；(二)能够显著提高国家安全能力和公共安全水平的；(三)能够合理开发和利用资源、节约能源、降低消耗以及防治环境污染、保护生态、提高应对气候变化和防灾减灾能力的；(四)能够改善民生和提高公共健康水平的；(五)能够促进高原生物产业、特色旅游文化产业、绿色工业、清洁能源产业、现代服务业、高新数字产业、边贸物流产业等自治区重点产业，或者农牧区经济发展的；(六)能够加快人口较少民族地区、高寒地区、偏远地区、边境地区和贫困地区经济社会发展的。
连续编号分项核对·列举事项的分项归属
-/
def check_62a7c8aac3fc_11 : Rule :=
  ⟨"对下列科技成果转化项目，自治区通过政府采购、研究开发资助、发布产业技术指导目录、示范推广等方式予以支持：", .candidate, ["能够显著提高产业技术水平、经济效益或者能够形成促进社会经济健康发展的新产业的", "能够显著提高国家安全能力和公共安全水平的", "能够合理开发和利用资源、节约能源、降低消耗以及防治环境污染、保护生态、提高应对气候变化和防灾减灾能力的", "能够改善民生和提高公共健康水平的", "能够促进高原生物产业、特色旅游文化产业、绿色工业、清洁能源产业、现代服务业、高新数字产业、边贸物流产业等自治区重点产业，或者农牧区经济发展的", "能够加快人口较少民族地区、高寒地区、偏远地区、边境地区和贫困地区经济社会发展的"]⟩
theorem rule_62a7c8aac3fc_11 (e : Evidence) :
    confirmed check_62a7c8aac3fc_11 e = true ↔ e.sameCase = true ∧ e.common check_62a7c8aac3fc_11.head = .yes ∧
      (∃ s ∈ check_62a7c8aac3fc_11.items, matched check_62a7c8aac3fc_11 e s = true) ∧
      (requiresAll check_62a7c8aac3fc_11.mode = true → ∀ s ∈ check_62a7c8aac3fc_11.items, accounted check_62a7c8aac3fc_11 e s = true) :=
  confirmed_iff check_62a7c8aac3fc_11 e
set_option maxRecDepth 4096 in
example : tests check_62a7c8aac3fc_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《西藏自治区实施《中华人民共和国促进科技成果转化法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167aba35b6220d4
原文节选
第四十五条（节选）　科技成果完成单位未规定、也未与科技人员约定奖励和报酬的方式和数额的，按照下列标准对完成、转化职务科技成果做出重要贡献的人员给予奖励和报酬：(一)将该项职务科技成果转让、许可给他人实施的，从该项科技成果转让净收入或者许可净收入中提取不低于百分之七十的比例；(二)利用该项职务科技成果作价投资的，从该项科技成果形成的股份或者出资比例中提取不低于百分之七十的比例；(三)将该项职务科技成果自行实施或者与他人合作实施的，应当在实施转化成功投产后连续五年，每年从实施该项科技成果的营业利润中提取不低于百分之七的比例。
连续编号分项核对·列举事项的分项归属
-/
def check_62a7c8aac3fc_45 : Rule :=
  ⟨"科技成果完成单位未规定、也未与科技人员约定奖励和报酬的方式和数额的，按照下列标准对完成、转化职务科技成果做出重要贡献的人员给予奖励和报酬：", .candidate, ["将该项职务科技成果转让、许可给他人实施的，从该项科技成果转让净收入或者许可净收入中提取不低于百分之七十的比例", "利用该项职务科技成果作价投资的，从该项科技成果形成的股份或者出资比例中提取不低于百分之七十的比例", "将该项职务科技成果自行实施或者与他人合作实施的，应当在实施转化成功投产后连续五年，每年从实施该项科技成果的营业利润中提取不低于百分之七的比例"]⟩
theorem rule_62a7c8aac3fc_45 (e : Evidence) :
    confirmed check_62a7c8aac3fc_45 e = true ↔ e.sameCase = true ∧ e.common check_62a7c8aac3fc_45.head = .yes ∧
      (∃ s ∈ check_62a7c8aac3fc_45.items, matched check_62a7c8aac3fc_45 e s = true) ∧
      (requiresAll check_62a7c8aac3fc_45.mode = true → ∀ s ∈ check_62a7c8aac3fc_45.items, accounted check_62a7c8aac3fc_45 e s = true) :=
  confirmed_iff check_62a7c8aac3fc_45 e
set_option maxRecDepth 4096 in
example : tests check_62a7c8aac3fc_45 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《西藏自治区实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cdd483f017cdde450800ba9
原文节选
第二十一条（节选）　下列企业、人员依法享受税收优惠：（一）吸纳符合国家规定条件的失业人员就业，并达到规定要求的企业；（二）失业人员创办的中小企业；（三）安置残疾人员就业达到规定比例或者集中使用残疾人的企业；（四）从事个体经营并符合国家规定条件的失业人员；（五）从事个体经营的残疾人；（六）国务院和自治区人民政府规定给予税收优惠的其他企业、人员。
连续编号分项核对·列举事项的分项归属
-/
def check_c2c340bb3ca0_21 : Rule :=
  ⟨"下列企业、人员依法享受税收优惠：", .candidate, ["吸纳符合国家规定条件的失业人员就业，并达到规定要求的企业", "失业人员创办的中小企业", "安置残疾人员就业达到规定比例或者集中使用残疾人的企业", "从事个体经营并符合国家规定条件的失业人员", "从事个体经营的残疾人", "国务院和自治区人民政府规定给予税收优惠的其他企业、人员"]⟩
theorem rule_c2c340bb3ca0_21 (e : Evidence) :
    confirmed check_c2c340bb3ca0_21 e = true ↔ e.sameCase = true ∧ e.common check_c2c340bb3ca0_21.head = .yes ∧
      (∃ s ∈ check_c2c340bb3ca0_21.items, matched check_c2c340bb3ca0_21 e s = true) ∧
      (requiresAll check_c2c340bb3ca0_21.mode = true → ∀ s ∈ check_c2c340bb3ca0_21.items, accounted check_c2c340bb3ca0_21 e s = true) :=
  confirmed_iff check_c2c340bb3ca0_21 e
set_option maxRecDepth 4096 in
example : tests check_c2c340bb3ca0_21 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《西藏自治区实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc999e5865d59
原文节选
第三十四条（节选）　学校、幼儿园应当采取必要措施，预防、制止教职员工以及其他进入校园的人员实施以下行为：（一）与未成年人建立恋爱关系、发生性关系；（二）抚摸、故意触碰未成年人身体特定部位等猥亵行为；（三）对未成年人作出调戏、挑逗或者具有性暗示的言行；（四）向未成年人展示传播包含色情、淫秽内容的信息、书刊、影片、音像、图片或者其他淫秽物品；（五）其他构成性侵害、性骚扰的违法犯罪行为。
连续编号分项核对·列举事项的分项归属
-/
def check_4bf38e4a815f_34 : Rule :=
  ⟨"学校、幼儿园应当采取必要措施，预防、制止教职员工以及其他进入校园的人员实施以下行为：", .candidate, ["与未成年人建立恋爱关系、发生性关系", "抚摸、故意触碰未成年人身体特定部位等猥亵行为", "对未成年人作出调戏、挑逗或者具有性暗示的言行", "向未成年人展示传播包含色情、淫秽内容的信息、书刊、影片、音像、图片或者其他淫秽物品", "其他构成性侵害、性骚扰的违法犯罪行为"]⟩
theorem rule_4bf38e4a815f_34 (e : Evidence) :
    confirmed check_4bf38e4a815f_34 e = true ↔ e.sameCase = true ∧ e.common check_4bf38e4a815f_34.head = .yes ∧
      (∃ s ∈ check_4bf38e4a815f_34.items, matched check_4bf38e4a815f_34 e s = true) ∧
      (requiresAll check_4bf38e4a815f_34.mode = true → ∀ s ∈ check_4bf38e4a815f_34.items, accounted check_4bf38e4a815f_34 e s = true) :=
  confirmed_iff check_4bf38e4a815f_34 e
set_option maxRecDepth 4096 in
example : tests check_4bf38e4a815f_34 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《西藏自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401766a5bf10f7254
原文节选
第十八条（节选）　有下列情形之一的村民委员会成员的职务应当自行终止：（一）丧失行为能力的；（二）被判处刑罚的；（三）被依法宣告失踪、死亡或者自然死亡的；（四）被村民会议或者村民代表会议连续两年民主评议为不称职的；（五）法律、法规规定的其他情形。
连续编号分项核对·择一事由的触发
-/
def check_d25459ebc595_18 : Rule :=
  ⟨"有下列情形之一的村民委员会成员的职务应当自行终止：", .reason, ["丧失行为能力的", "被判处刑罚的", "被依法宣告失踪、死亡或者自然死亡的", "被村民会议或者村民代表会议连续两年民主评议为不称职的", "法律、法规规定的其他情形"]⟩
theorem rule_d25459ebc595_18 (e : Evidence) :
    confirmed check_d25459ebc595_18 e = true ↔ e.sameCase = true ∧ e.common check_d25459ebc595_18.head = .yes ∧
      (∃ s ∈ check_d25459ebc595_18.items, matched check_d25459ebc595_18 e s = true) ∧
      (requiresAll check_d25459ebc595_18.mode = true → ∀ s ∈ check_d25459ebc595_18.items, accounted check_d25459ebc595_18 e s = true) :=
  confirmed_iff check_d25459ebc595_18 e
set_option maxRecDepth 4096 in
example : tests check_d25459ebc595_18 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《西藏自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401766a5bf10f7254
原文节选
第二十条（节选）　涉及村民利益的下列事项，经村民会议讨论决定方可办理：（一）审议村民委员会的年度工作报告，评议村民委员会成员的工作；（二）本村公益事业的兴办和筹资筹劳方案、建设承包方案、集体经济项目的立项方案及其承包方案；（三）土地承包、流转经营方案；（四）征地补偿的使用、分配方案；（五）集体经济所得收益的使用和以借贷、租赁或者其他方式处分集体财产；（六）撤销或者变更村民委员会不适当的决定；（七）制定和修订村民自治章程、村规民约；（八）村民会议认为应当由村民会议讨论决定的涉及村民利益的其他事项。
连续编号分项核对·列举事项的分项归属
-/
def check_d25459ebc595_20 : Rule :=
  ⟨"涉及村民利益的下列事项，经村民会议讨论决定方可办理：", .candidate, ["审议村民委员会的年度工作报告，评议村民委员会成员的工作", "本村公益事业的兴办和筹资筹劳方案、建设承包方案、集体经济项目的立项方案及其承包方案", "土地承包、流转经营方案", "征地补偿的使用、分配方案", "集体经济所得收益的使用和以借贷、租赁或者其他方式处分集体财产", "撤销或者变更村民委员会不适当的决定", "制定和修订村民自治章程、村规民约", "村民会议认为应当由村民会议讨论决定的涉及村民利益的其他事项"]⟩
theorem rule_d25459ebc595_20 (e : Evidence) :
    confirmed check_d25459ebc595_20 e = true ↔ e.sameCase = true ∧ e.common check_d25459ebc595_20.head = .yes ∧
      (∃ s ∈ check_d25459ebc595_20.items, matched check_d25459ebc595_20 e s = true) ∧
      (requiresAll check_d25459ebc595_20.mode = true → ∀ s ∈ check_d25459ebc595_20.items, accounted check_d25459ebc595_20 e s = true) :=
  confirmed_iff check_d25459ebc595_20 e
set_option maxRecDepth 4096 in
example : tests check_d25459ebc595_20 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《西藏自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019752e65b9a44d8
原文节选
第四十九条（节选）　县级以上人民政府和有关部门应当根据残疾人的特殊困难和需求，采取下列措施，保障残疾人基本生活：（一）符合城乡最低生活保障条件的残疾人家庭应当纳入最低生活保障范围，应保尽保；（二）对无劳动能力、无抚养人或者抚养人不具有抚养能力、无生活来源的残疾人，属非农业户口的，由社会福利院或民政部门供养；属农业户口的，县级及乡（镇）人民政府应当按当地五保户标准安排其基本生活；（三）对纳入最低生活保障范围的重度残疾、一户多残、老残一体的残疾人家庭，除享受最低生活保障外，民政部门应当按照国家和自治区规定定期给予生活补助；（四）对生活不能自理的残疾人、精神残疾人和重度残疾人，可以实行居家供养、日间照料或集中托养，民政部门按照规定给予护理补贴；（五）对贫困残疾人和贫困残疾人家庭成员，除按医疗保险规定报销医疗费用外，民政部门应当给予救助；（六）将符合条件的残疾人家庭优先纳入农村住房救助对象或城市住房保障范围。
连续编号分项核对·逐项要求的履行记录
-/
def check_1dfd55235607_49 : Rule :=
  ⟨"县级以上人民政府和有关部门应当根据残疾人的特殊困难和需求，采取下列措施，保障残疾人基本生活：", .duty, ["符合城乡最低生活保障条件的残疾人家庭应当纳入最低生活保障范围，应保尽保", "对无劳动能力、无抚养人或者抚养人不具有抚养能力、无生活来源的残疾人，属非农业户口的，由社会福利院或民政部门供养；属农业户口的，县级及乡（镇）人民政府应当按当地五保户标准安排其基本生活", "对纳入最低生活保障范围的重度残疾、一户多残、老残一体的残疾人家庭，除享受最低生活保障外，民政部门应当按照国家和自治区规定定期给予生活补助", "对生活不能自理的残疾人、精神残疾人和重度残疾人，可以实行居家供养、日间照料或集中托养，民政部门按照规定给予护理补贴", "对贫困残疾人和贫困残疾人家庭成员，除按医疗保险规定报销医疗费用外，民政部门应当给予救助", "将符合条件的残疾人家庭优先纳入农村住房救助对象或城市住房保障范围"]⟩
theorem rule_1dfd55235607_49 (e : Evidence) :
    confirmed check_1dfd55235607_49 e = true ↔ e.sameCase = true ∧ e.common check_1dfd55235607_49.head = .yes ∧
      (∃ s ∈ check_1dfd55235607_49.items, matched check_1dfd55235607_49 e s = true) ∧
      (requiresAll check_1dfd55235607_49.mode = true → ∀ s ∈ check_1dfd55235607_49.items, accounted check_1dfd55235607_49 e s = true) :=
  confirmed_iff check_1dfd55235607_49 e
set_option maxRecDepth 4096 in
example : tests check_1dfd55235607_49 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《西藏自治区实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019752e79db03a52
原文节选
第十二条（节选）　县级以上人民政府卫生健康行政部门主管本行政区域内的母婴保健工作，其主要职责是：（一）负责本行政区域内的母婴保健事业发展规划和计划的实施工作；（二）对母婴保健工作实行分级管理、分类指导，指导和帮助乡（镇）、村医疗卫生机构开展母婴保健工作；（三）对从事母婴保健工作的乡村医生和家庭接生员进行培训，提高母婴保健服务的能力和水平；（四）对从事母婴保健服务的医疗、保健机构及其人员进行管理与监督；（五）对母婴保健有关的法律、法规的执行情况进行行政执法检查。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_2d3f842df26e_12 : Rule :=
  ⟨"县级以上人民政府卫生健康行政部门主管本行政区域内的母婴保健工作，其主要职责是：", .role, ["负责本行政区域内的母婴保健事业发展规划和计划的实施工作", "对母婴保健工作实行分级管理、分类指导，指导和帮助乡（镇）、村医疗卫生机构开展母婴保健工作", "对从事母婴保健工作的乡村医生和家庭接生员进行培训，提高母婴保健服务的能力和水平", "对从事母婴保健服务的医疗、保健机构及其人员进行管理与监督", "对母婴保健有关的法律、法规的执行情况进行行政执法检查"]⟩
theorem rule_2d3f842df26e_12 (e : Evidence) :
    confirmed check_2d3f842df26e_12 e = true ↔ e.sameCase = true ∧ e.common check_2d3f842df26e_12.head = .yes ∧
      (∃ s ∈ check_2d3f842df26e_12.items, matched check_2d3f842df26e_12 e s = true) ∧
      (requiresAll check_2d3f842df26e_12.mode = true → ∀ s ∈ check_2d3f842df26e_12.items, accounted check_2d3f842df26e_12 e s = true) :=
  confirmed_iff check_2d3f842df26e_12 e
set_option maxRecDepth 4096 in
example : tests check_2d3f842df26e_12 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《西藏自治区实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2702e13e0bd7
原文节选
第十条（节选）　消费者在购买、使用商品或者接受服务时，根据法律规定、行业规则和行业惯例，享有下列知情权：(一)有关商品的价格、产地、生产者、用途、性能、规格、等级、主要成份、净含量、生产日期、有效期限、检验合格证明、使用方法说明、使用技能、风险提示、售后服务等情况；(二)有关服务的内容、规格、费用、标准、检验检测报告或者维修服务记录等情况。
连续编号分项核对·列举事项的分项归属
-/
def check_eb986fca3ed3_10 : Rule :=
  ⟨"消费者在购买、使用商品或者接受服务时，根据法律规定、行业规则和行业惯例，享有下列知情权：", .candidate, ["有关商品的价格、产地、生产者、用途、性能、规格、等级、主要成份、净含量、生产日期、有效期限、检验合格证明、使用方法说明、使用技能、风险提示、售后服务等情况", "有关服务的内容、规格、费用、标准、检验检测报告或者维修服务记录等情况"]⟩
theorem rule_eb986fca3ed3_10 (e : Evidence) :
    confirmed check_eb986fca3ed3_10 e = true ↔ e.sameCase = true ∧ e.common check_eb986fca3ed3_10.head = .yes ∧
      (∃ s ∈ check_eb986fca3ed3_10.items, matched check_eb986fca3ed3_10 e s = true) ∧
      (requiresAll check_eb986fca3ed3_10.mode = true → ∀ s ∈ check_eb986fca3ed3_10.items, accounted check_eb986fca3ed3_10 e s = true) :=
  confirmed_iff check_eb986fca3ed3_10 e
set_option maxRecDepth 4096 in
example : tests check_eb986fca3ed3_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《西藏自治区实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e985d7a15362
原文节选
第四十四条（节选）　矿山事故调查处理按照下列规定进行：（一）1次轻伤、重伤1至2人或者1次性造成直接经济损失5千元以下的一般矿山事故，由事故单位的安全、工会部门自行调查处理；（二）1次死亡1至2人、重伤3至9人或者1次性造成直接经济损失5千元以上至5万元以下的较重大矿山事故，由矿山所在地（市）的劳动行政主管部门等组成事故调查组进行调查处理；（三）1次死亡3至9人、重伤10人以上或者1次性造成直接经济损失5万元以上至100万元以下的重大矿山事故，由所在地区行署、市人民政府组织劳动行政主管部门、矿山企业主管部门、公安、检察、工会组成事故调查组，进行调查处理。
连续编号分项核对·列举事项的分项归属
-/
def check_6dd67b2d6b66_44 : Rule :=
  ⟨"矿山事故调查处理按照下列规定进行：", .candidate, ["1次轻伤、重伤1至2人或者1次性造成直接经济损失5千元以下的一般矿山事故，由事故单位的安全、工会部门自行调查处理", "1次死亡1至2人、重伤3至9人或者1次性造成直接经济损失5千元以上至5万元以下的较重大矿山事故，由矿山所在地（市）的劳动行政主管部门等组成事故调查组进行调查处理", "1次死亡3至9人、重伤10人以上或者1次性造成直接经济损失5万元以上至100万元以下的重大矿山事故，由所在地区行署、市人民政府组织劳动行政主管部门、矿山企业主管部门、公安、检察、工会组成事故调查组，进行调查处理"]⟩
theorem rule_6dd67b2d6b66_44 (e : Evidence) :
    confirmed check_6dd67b2d6b66_44 e = true ↔ e.sameCase = true ∧ e.common check_6dd67b2d6b66_44.head = .yes ∧
      (∃ s ∈ check_6dd67b2d6b66_44.items, matched check_6dd67b2d6b66_44 e s = true) ∧
      (requiresAll check_6dd67b2d6b66_44.mode = true → ∀ s ∈ check_6dd67b2d6b66_44.items, accounted check_6dd67b2d6b66_44 e s = true) :=
  confirmed_iff check_6dd67b2d6b66_44 e
set_option maxRecDepth 4096 in
example : tests check_6dd67b2d6b66_44 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《西藏自治区实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e985d7a15362
原文节选
第四十五条（节选）　事故调查组的职责：（一）查明事故发生的时间、地点、过程、原因和人员伤亡、经济损失等情况；（二）确定事故性质和责任者；（三）提出事故处理意见和防范措施；（四）检查控制事故的应急措施是否得当、落实；（五）写出事故调查书面报告。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_6dd67b2d6b66_45 : Rule :=
  ⟨"事故调查组的职责：", .role, ["查明事故发生的时间、地点、过程、原因和人员伤亡、经济损失等情况", "确定事故性质和责任者", "提出事故处理意见和防范措施", "检查控制事故的应急措施是否得当、落实", "写出事故调查书面报告"]⟩
theorem rule_6dd67b2d6b66_45 (e : Evidence) :
    confirmed check_6dd67b2d6b66_45 e = true ↔ e.sameCase = true ∧ e.common check_6dd67b2d6b66_45.head = .yes ∧
      (∃ s ∈ check_6dd67b2d6b66_45.items, matched check_6dd67b2d6b66_45 e s = true) ∧
      (requiresAll check_6dd67b2d6b66_45.mode = true → ∀ s ∈ check_6dd67b2d6b66_45.items, accounted check_6dd67b2d6b66_45 e s = true) :=
  confirmed_iff check_6dd67b2d6b66_45 e
set_option maxRecDepth 4096 in
example : tests check_6dd67b2d6b66_45 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《西藏自治区实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e891a953b93
原文节选
第四十四条（节选）　草原监督检查人员履行职责时，有权采取以下措施：（一）要求被检查单位或者个人提供有关草原权属的文件和资料，进行查阅或者复印；（二）要求被检查单位或者个人对草原权属等问题作出说明；（三）进入检查现场进行拍照、摄像和勘测；（四）责令被检查单位或者个人停止违法行为，履行法定义务。
连续编号分项核对·列举事项的分项归属
-/
def check_8d22e6f31869_44 : Rule :=
  ⟨"草原监督检查人员履行职责时，有权采取以下措施：", .candidate, ["要求被检查单位或者个人提供有关草原权属的文件和资料，进行查阅或者复印", "要求被检查单位或者个人对草原权属等问题作出说明", "进入检查现场进行拍照、摄像和勘测", "责令被检查单位或者个人停止违法行为，履行法定义务"]⟩
theorem rule_8d22e6f31869_44 (e : Evidence) :
    confirmed check_8d22e6f31869_44 e = true ↔ e.sameCase = true ∧ e.common check_8d22e6f31869_44.head = .yes ∧
      (∃ s ∈ check_8d22e6f31869_44.items, matched check_8d22e6f31869_44 e s = true) ∧
      (requiresAll check_8d22e6f31869_44.mode = true → ∀ s ∈ check_8d22e6f31869_44.items, accounted check_8d22e6f31869_44 e s = true) :=
  confirmed_iff check_8d22e6f31869_44 e
set_option maxRecDepth 4096 in
example : tests check_8d22e6f31869_44 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《西藏自治区实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019758fa7d6c6b58
原文节选
第二十二条（节选）　举行集会、游行、示威有下列情形之一的公安机关应予以制止：（一）未依法申请或者申请未获许可的；（二）未按照主管机关许可的目的、方式、标语、口号、起止时间、地点、路线进行的；（三）在进行中出现危害公共安全或者严重破坏社会秩序情况的。
连续编号分项核对·择一事由的触发
-/
def check_c081b77cdcfa_22 : Rule :=
  ⟨"举行集会、游行、示威有下列情形之一的公安机关应予以制止：", .reason, ["未依法申请或者申请未获许可的", "未按照主管机关许可的目的、方式、标语、口号、起止时间、地点、路线进行的", "在进行中出现危害公共安全或者严重破坏社会秩序情况的"]⟩
theorem rule_c081b77cdcfa_22 (e : Evidence) :
    confirmed check_c081b77cdcfa_22 e = true ↔ e.sameCase = true ∧ e.common check_c081b77cdcfa_22.head = .yes ∧
      (∃ s ∈ check_c081b77cdcfa_22.items, matched check_c081b77cdcfa_22 e s = true) ∧
      (requiresAll check_c081b77cdcfa_22.mode = true → ∀ s ∈ check_c081b77cdcfa_22.items, accounted check_c081b77cdcfa_22 e s = true) :=
  confirmed_iff check_c081b77cdcfa_22 e
set_option maxRecDepth 4096 in
example : tests check_c081b77cdcfa_22 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《西藏自治区实施《中华人民共和国非物质文化遗产法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2c8b832a8
原文节选
第三十四条（节选）　县级以上人民政府文化主管部门应当根据需要，采取下列措施，支持非物质文化遗产代表性项目的代表性传承人和代表性项目保护单位开展传承、传播活动：（一）提供必要的传承场所；（二）提供必要的经费资助其开展授徒、传艺、交流等活动；（三）支持其参与社会公益性活动；（四）支持其开展传承、传播活动的其他措施。
连续编号分项核对·列举事项的分项归属
-/
def check_2f78473c90f6_34 : Rule :=
  ⟨"县级以上人民政府文化主管部门应当根据需要，采取下列措施，支持非物质文化遗产代表性项目的代表性传承人和代表性项目保护单位开展传承、传播活动：", .candidate, ["提供必要的传承场所", "提供必要的经费资助其开展授徒、传艺、交流等活动", "支持其参与社会公益性活动", "支持其开展传承、传播活动的其他措施"]⟩
theorem rule_2f78473c90f6_34 (e : Evidence) :
    confirmed check_2f78473c90f6_34 e = true ↔ e.sameCase = true ∧ e.common check_2f78473c90f6_34.head = .yes ∧
      (∃ s ∈ check_2f78473c90f6_34.items, matched check_2f78473c90f6_34 e s = true) ∧
      (requiresAll check_2f78473c90f6_34.mode = true → ∀ s ∈ check_2f78473c90f6_34.items, accounted check_2f78473c90f6_34 e s = true) :=
  confirmed_iff check_2f78473c90f6_34 e
set_option maxRecDepth 4096 in
example : tests check_2f78473c90f6_34 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《西藏自治区实施《中华人民共和国预防未成年人犯罪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019afbe259c45548
原文节选
第八条（节选）　村（居）民委员会在乡镇人民政府（街道办事处）指导下，开展以下预防未成年人犯罪工作：（一）积极开展有针对性的预防未成年人犯罪宣传活动；（二）组织、引导网格员、社会组织等参与预防未成年人犯罪工作；（三）协助公安机关维护学校周边治安秩序；（四）协助司法机关以及有关部门对接受社区矫正、刑满释放和解除矫正的未成年人做好安置帮教工作；（五）实时掌握本辖区内未成年人的监护、就学、就业、流动等情况；（六）预防未成年人犯罪的其他工作。
连续编号分项核对·列举事项的分项归属
-/
def check_b7d1c1323c52_8 : Rule :=
  ⟨"村（居）民委员会在乡镇人民政府（街道办事处）指导下，开展以下预防未成年人犯罪工作：", .candidate, ["积极开展有针对性的预防未成年人犯罪宣传活动", "组织、引导网格员、社会组织等参与预防未成年人犯罪工作", "协助公安机关维护学校周边治安秩序", "协助司法机关以及有关部门对接受社区矫正、刑满释放和解除矫正的未成年人做好安置帮教工作", "实时掌握本辖区内未成年人的监护、就学、就业、流动等情况", "预防未成年人犯罪的其他工作"]⟩
theorem rule_b7d1c1323c52_8 (e : Evidence) :
    confirmed check_b7d1c1323c52_8 e = true ↔ e.sameCase = true ∧ e.common check_b7d1c1323c52_8.head = .yes ∧
      (∃ s ∈ check_b7d1c1323c52_8.items, matched check_b7d1c1323c52_8 e s = true) ∧
      (requiresAll check_b7d1c1323c52_8.mode = true → ∀ s ∈ check_b7d1c1323c52_8.items, accounted check_b7d1c1323c52_8 e s = true) :=
  confirmed_iff check_b7d1c1323c52_8 e
set_option maxRecDepth 4096 in
example : tests check_b7d1c1323c52_8 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《西藏自治区平安建设条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816a389f7d0f3f
原文节选
第七十四条（节选）　国家机关、人民团体、企业事业单位以及其他社会组织未依法履行平安建设责任，有下列情形之一的，由平安建设组织协调机构根据情节轻重，对党政主要领导、分管领导和其他领导进行责任督导和追究：（一）不重视平安建设，相关工作措施落实不力，基层基础工作薄弱，治安秩序混乱的；（二）因组织领导不力、维稳措施落实不到位，发生影响政治安全、社会稳定、危害国家安全案（事）件，造成严重后果的；（三）因矛盾纠纷排查调解处理不及时、措施不到位，导致当事人非正常上访的；（四）因不全面履行法定职责，导致发生重特大安全事故、群体性事件、食品安全事故、刑事案件的；（五）平安建设考核评价连续两年排名末位的；（六）对人民群众反映强烈的社会治安重点地区和突出公共安全、治安问题等，没有采取有效措施或者出现反弹的；（七）瞒报、谎报、迟报、漏报重大不稳定因素、群体性事件、责任事故及其隐患，造成严重后果的；（八）发生重大安全事件且处置不当，引发网络炒作的；（九）对重点人员衔接、管理、服务工作不重视，责任不落实，工作不到位等，导致重点人员脱管、漏管，造成不良影响的；（十）发生扰乱破坏正常宗教秩序案件及各级各部门人员参与扰乱破坏正常宗教秩序的；（十一）因社会治安问题被中央或者自治区督查督办的；（十二）应当督导和追究责任的其他行为。
连续编号分项核对·择一事由的触发
-/
def check_80f33d97f99c_74 : Rule :=
  ⟨"国家机关、人民团体、企业事业单位以及其他社会组织未依法履行平安建设责任，有下列情形之一的，由平安建设组织协调机构根据情节轻重，对党政主要领导、分管领导和其他领导进行责任督导和追究：", .reason, ["不重视平安建设，相关工作措施落实不力，基层基础工作薄弱，治安秩序混乱的", "因组织领导不力、维稳措施落实不到位，发生影响政治安全、社会稳定、危害国家安全案（事）件，造成严重后果的", "因矛盾纠纷排查调解处理不及时、措施不到位，导致当事人非正常上访的", "因不全面履行法定职责，导致发生重特大安全事故、群体性事件、食品安全事故、刑事案件的", "平安建设考核评价连续两年排名末位的", "对人民群众反映强烈的社会治安重点地区和突出公共安全、治安问题等，没有采取有效措施或者出现反弹的", "瞒报、谎报、迟报、漏报重大不稳定因素、群体性事件、责任事故及其隐患，造成严重后果的", "发生重大安全事件且处置不当，引发网络炒作的", "对重点人员衔接、管理、服务工作不重视，责任不落实，工作不到位等，导致重点人员脱管、漏管，造成不良影响的", "发生扰乱破坏正常宗教秩序案件及各级各部门人员参与扰乱破坏正常宗教秩序的", "因社会治安问题被中央或者自治区督查督办的", "应当督导和追究责任的其他行为"]⟩
theorem rule_80f33d97f99c_74 (e : Evidence) :
    confirmed check_80f33d97f99c_74 e = true ↔ e.sameCase = true ∧ e.common check_80f33d97f99c_74.head = .yes ∧
      (∃ s ∈ check_80f33d97f99c_74.items, matched check_80f33d97f99c_74 e s = true) ∧
      (requiresAll check_80f33d97f99c_74.mode = true → ∀ s ∈ check_80f33d97f99c_74.items, accounted check_80f33d97f99c_74 e s = true) :=
  confirmed_iff check_80f33d97f99c_74 e
set_option maxRecDepth 4096 in
example : tests check_80f33d97f99c_74 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《西藏自治区文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f16932ba812fa
原文节选
第四十五条（节选）　县级以上人民政府应当采取政策引导、购买服务等方式鼓励支持社会力量通过下列方式依法合理利用文物：（一）建立博物馆（陈列馆）、文物保管所或者辟为参观游览场所；（二）作为社区书屋、公益讲堂、文化站等城乡公共文化空间；（三）作为展览馆、美术馆或者其他展陈场所；（四）民居古建筑和具备住宅、商业等功能的近现代建筑，可以作为小型宾馆、客栈、民宿、店铺、茶室、传统工艺作坊等服务场所；（五）参与文化创意产品开发；（六）法律法规规定的其他方式。
连续编号分项核对·列举事项的分项归属
-/
def check_51bd77633b37_45 : Rule :=
  ⟨"县级以上人民政府应当采取政策引导、购买服务等方式鼓励支持社会力量通过下列方式依法合理利用文物：", .candidate, ["建立博物馆（陈列馆）、文物保管所或者辟为参观游览场所", "作为社区书屋、公益讲堂、文化站等城乡公共文化空间", "作为展览馆、美术馆或者其他展陈场所", "民居古建筑和具备住宅、商业等功能的近现代建筑，可以作为小型宾馆、客栈、民宿、店铺、茶室、传统工艺作坊等服务场所", "参与文化创意产品开发", "法律法规规定的其他方式"]⟩
theorem rule_51bd77633b37_45 (e : Evidence) :
    confirmed check_51bd77633b37_45 e = true ↔ e.sameCase = true ∧ e.common check_51bd77633b37_45.head = .yes ∧
      (∃ s ∈ check_51bd77633b37_45.items, matched check_51bd77633b37_45 e s = true) ∧
      (requiresAll check_51bd77633b37_45.mode = true → ∀ s ∈ check_51bd77633b37_45.items, accounted check_51bd77633b37_45 e s = true) :=
  confirmed_iff check_51bd77633b37_45 e
set_option maxRecDepth 4096 in
example : tests check_51bd77633b37_45 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《西藏自治区旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd480b017cdddc106e061a
原文节选
第十一条（节选）　旅游者享有下列权利：（一）有权要求旅游经营者按照约定提供旅游产品和服务，有权拒绝旅游合同约定以外的其他旅游服务项目；（二）有权要求旅游经营者在为其提供旅游服务时，保障其人身、财产安全；（三）旅游者在人身、财产安全遇有危险时，有向所在地人民政府旅游主管部门和公安机关等部门请求救助和保护的权利；（四）人身、财产受到侵害的，有依法获得赔偿的权利；（五）人格尊严、民族风俗习惯和宗教信仰应当得到尊重；（六）法律法规规定的其他权利。
连续编号分项核对·列举事项的分项归属
-/
def check_88912db05c36_11 : Rule :=
  ⟨"旅游者享有下列权利：", .candidate, ["有权要求旅游经营者按照约定提供旅游产品和服务，有权拒绝旅游合同约定以外的其他旅游服务项目", "有权要求旅游经营者在为其提供旅游服务时，保障其人身、财产安全", "旅游者在人身、财产安全遇有危险时，有向所在地人民政府旅游主管部门和公安机关等部门请求救助和保护的权利", "人身、财产受到侵害的，有依法获得赔偿的权利", "人格尊严、民族风俗习惯和宗教信仰应当得到尊重", "法律法规规定的其他权利"]⟩
theorem rule_88912db05c36_11 (e : Evidence) :
    confirmed check_88912db05c36_11 e = true ↔ e.sameCase = true ∧ e.common check_88912db05c36_11.head = .yes ∧
      (∃ s ∈ check_88912db05c36_11.items, matched check_88912db05c36_11 e s = true) ∧
      (requiresAll check_88912db05c36_11.mode = true → ∀ s ∈ check_88912db05c36_11.items, accounted check_88912db05c36_11 e s = true) :=
  confirmed_iff check_88912db05c36_11 e
set_option maxRecDepth 4096 in
example : tests check_88912db05c36_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《西藏自治区民用机场保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed80da2d3f
原文节选
第四十九条（节选）　禁止在民用航空无线电台（站）电磁环境保护区域内，从事下列影响民用机场电磁环境的活动：（一）修建架空高压输电线、架空金属线、铁塔、铁路、公路、电力排灌站；（二）存放金属堆积物；（三）种植高大植物；（四）从事改变地形地貌的掘土、采砂、采石等活动；（五）其他影响民用机场电磁环境的行为。
连续编号分项核对·列举事项的分项归属
-/
def check_655d09f74285_49 : Rule :=
  ⟨"禁止在民用航空无线电台（站）电磁环境保护区域内，从事下列影响民用机场电磁环境的活动：", .candidate, ["修建架空高压输电线、架空金属线、铁塔、铁路、公路、电力排灌站", "存放金属堆积物", "种植高大植物", "从事改变地形地貌的掘土、采砂、采石等活动", "其他影响民用机场电磁环境的行为"]⟩
theorem rule_655d09f74285_49 (e : Evidence) :
    confirmed check_655d09f74285_49 e = true ↔ e.sameCase = true ∧ e.common check_655d09f74285_49.head = .yes ∧
      (∃ s ∈ check_655d09f74285_49.items, matched check_655d09f74285_49 e s = true) ∧
      (requiresAll check_655d09f74285_49.mode = true → ∀ s ∈ check_655d09f74285_49.items, accounted check_655d09f74285_49 e s = true) :=
  confirmed_iff check_655d09f74285_49 e
set_option maxRecDepth 4096 in
example : tests check_655d09f74285_49 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《西藏自治区流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab6301e016d6
原文节选
第三十条（节选）　流动人口在以下场所居住的应当按照下列规定申报居住登记：（一）居住在机关、团体、企业事业单位、外地在藏常设机构、工地或者个体工商户经营场所的，由提供住所的单位或者雇主负责申报；（二）居住在出租(借)房屋的，由房屋出租(借)人或者其委托代理人负责申报；（三）居住在村(居)民家中的，由户主或者其委托代管人负责申报；（四）居住在宗教活动场所的，由所在宗教活动场所管理委员会负责申报；（五）居住在其他场所的，由本人负责申报。
连续编号分项核对·列举事项的分项归属
-/
def check_485bb695aa8b_30 : Rule :=
  ⟨"流动人口在以下场所居住的应当按照下列规定申报居住登记：", .candidate, ["居住在机关、团体、企业事业单位、外地在藏常设机构、工地或者个体工商户经营场所的，由提供住所的单位或者雇主负责申报", "居住在出租(借)房屋的，由房屋出租(借)人或者其委托代理人负责申报", "居住在村(居)民家中的，由户主或者其委托代管人负责申报", "居住在宗教活动场所的，由所在宗教活动场所管理委员会负责申报", "居住在其他场所的，由本人负责申报"]⟩
theorem rule_485bb695aa8b_30 (e : Evidence) :
    confirmed check_485bb695aa8b_30 e = true ↔ e.sameCase = true ∧ e.common check_485bb695aa8b_30.head = .yes ∧
      (∃ s ∈ check_485bb695aa8b_30.items, matched check_485bb695aa8b_30 e s = true) ∧
      (requiresAll check_485bb695aa8b_30.mode = true → ∀ s ∈ check_485bb695aa8b_30.items, accounted check_485bb695aa8b_30 e s = true) :=
  confirmed_iff check_485bb695aa8b_30 e
set_option maxRecDepth 4096 in
example : tests check_485bb695aa8b_30 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《西藏自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816a7dc3a6162d
原文节选
第十六条（节选）　公安派出所应当履行下列消防工作职责：（一）开展日常消防监督检查和消防安全知识宣传教育；（二）对辖区内居民住宅区的物业服务企业、村（居）民委员会履行消防安全职责的情况进行监督检查；（三）对消防监督职责范围内的单位进行消防安全监督检查；（四）组织、参与火灾事故现场保护，协助调查火灾事故；（五）其他依法应当履行的消防安全职责。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_a62c00e7ea04_16 : Rule :=
  ⟨"公安派出所应当履行下列消防工作职责：", .role, ["开展日常消防监督检查和消防安全知识宣传教育", "对辖区内居民住宅区的物业服务企业、村（居）民委员会履行消防安全职责的情况进行监督检查", "对消防监督职责范围内的单位进行消防安全监督检查", "组织、参与火灾事故现场保护，协助调查火灾事故", "其他依法应当履行的消防安全职责"]⟩
theorem rule_a62c00e7ea04_16 (e : Evidence) :
    confirmed check_a62c00e7ea04_16 e = true ↔ e.sameCase = true ∧ e.common check_a62c00e7ea04_16.head = .yes ∧
      (∃ s ∈ check_a62c00e7ea04_16.items, matched check_a62c00e7ea04_16 e s = true) ∧
      (requiresAll check_a62c00e7ea04_16.mode = true → ∀ s ∈ check_a62c00e7ea04_16.items, accounted check_a62c00e7ea04_16 e s = true) :=
  confirmed_iff check_a62c00e7ea04_16 e
set_option maxRecDepth 4096 in
example : tests check_a62c00e7ea04_16 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《西藏自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019752ef4b8d3a6c
原文节选
第五十四条（节选）　在采矿许可证有效期内或者期满，因故停办或者闭坑的，采矿权人应当在停办或者闭坑前30日内向原发证机关提交下列资料，经批准后方可停办或者闭坑，并办理采矿许可证注销手续：（一）停办或者闭坑申请报告；（二）矿产储量核销报告及矿产储量管理部门的批准文件；（三）停办或者闭坑前采掘工程进展情况及存在的不安全隐患的说明材料；（四）经有关主管部门审核的土地复垦和环境保护情况的报告。
连续编号分项核对·列举事项的分项归属
-/
def check_94352a7cabee_54 : Rule :=
  ⟨"在采矿许可证有效期内或者期满，因故停办或者闭坑的，采矿权人应当在停办或者闭坑前30日内向原发证机关提交下列资料，经批准后方可停办或者闭坑，并办理采矿许可证注销手续：", .candidate, ["停办或者闭坑申请报告", "矿产储量核销报告及矿产储量管理部门的批准文件", "停办或者闭坑前采掘工程进展情况及存在的不安全隐患的说明材料", "经有关主管部门审核的土地复垦和环境保护情况的报告"]⟩
theorem rule_94352a7cabee_54 (e : Evidence) :
    confirmed check_94352a7cabee_54 e = true ↔ e.sameCase = true ∧ e.common check_94352a7cabee_54.head = .yes ∧
      (∃ s ∈ check_94352a7cabee_54.items, matched check_94352a7cabee_54 e s = true) ∧
      (requiresAll check_94352a7cabee_54.mode = true → ∀ s ∈ check_94352a7cabee_54.items, accounted check_94352a7cabee_54 e s = true) :=
  confirmed_iff check_94352a7cabee_54 e
set_option maxRecDepth 4096 in
example : tests check_94352a7cabee_54 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《西藏自治区见义勇为人员表彰奖励和权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d483b7081
原文节选
第三十一条（节选）　见义勇为牺牲或者致残人员本人及其直系亲属享有下列待遇和保障：（一）见义勇为人员子女享有就业、入托、入学等优先权；（二）见义勇为人员家庭生活困难的，可以享受社会救助和见义勇为机构的资助；（三）见义勇为人员及家庭符合廉租住房、公共租赁住房和经济适用住房保障条件的，优先纳入住房保障体系，优先配租、配售保障性住房或者发放住房租赁补贴；对符合农村危房改造条件的见义勇为人员家庭给予优先安排。
连续编号分项核对·列举事项的分项归属
-/
def check_9964549933cd_31 : Rule :=
  ⟨"见义勇为牺牲或者致残人员本人及其直系亲属享有下列待遇和保障：", .candidate, ["见义勇为人员子女享有就业、入托、入学等优先权", "见义勇为人员家庭生活困难的，可以享受社会救助和见义勇为机构的资助", "见义勇为人员及家庭符合廉租住房、公共租赁住房和经济适用住房保障条件的，优先纳入住房保障体系，优先配租、配售保障性住房或者发放住房租赁补贴；对符合农村危房改造条件的见义勇为人员家庭给予优先安排"]⟩
theorem rule_9964549933cd_31 (e : Evidence) :
    confirmed check_9964549933cd_31 e = true ↔ e.sameCase = true ∧ e.common check_9964549933cd_31.head = .yes ∧
      (∃ s ∈ check_9964549933cd_31.items, matched check_9964549933cd_31 e s = true) ∧
      (requiresAll check_9964549933cd_31.mode = true → ∀ s ∈ check_9964549933cd_31.items, accounted check_9964549933cd_31 e s = true) :=
  confirmed_iff check_9964549933cd_31 e
set_option maxRecDepth 4096 in
example : tests check_9964549933cd_31 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《西藏自治区邮电通信管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d5dd51c94
原文节选
第三十条（节选）　邮电通信设施的保护范围：(一)邮电局(所)、邮电标志牌、标识牌、宣传栏(牌)、邮电通信车辆及其它运输工具；(二)邮亭、信筒(箱)、信报箱、信报间、邮件转运站、邮车站、集邮销售门市部(销售亭)、其它邮电服务的场所、设备和用品；(三)公用电话亭(点)、电杆、电线、拉线、电缆、管道、线担、隔电子、人(手)孔、标桩、天线、地线、馈线、通信电源、无线电台、微波站、机务站、增音站、中继站、线路巡房、卫星地球站及其附属设施；(四)微波通道净空控制范围，通信所使用的无线电频率。
连续编号分项核对·列举事项的分项归属
-/
def check_c351da1cef2c_30 : Rule :=
  ⟨"邮电通信设施的保护范围：", .candidate, ["邮电局(所)、邮电标志牌、标识牌、宣传栏(牌)、邮电通信车辆及其它运输工具", "邮亭、信筒(箱)、信报箱、信报间、邮件转运站、邮车站、集邮销售门市部(销售亭)、其它邮电服务的场所、设备和用品", "公用电话亭(点)、电杆、电线、拉线、电缆、管道、线担、隔电子、人(手)孔、标桩、天线、地线、馈线、通信电源、无线电台、微波站、机务站、增音站、中继站、线路巡房、卫星地球站及其附属设施", "微波通道净空控制范围，通信所使用的无线电频率"]⟩
theorem rule_c351da1cef2c_30 (e : Evidence) :
    confirmed check_c351da1cef2c_30 e = true ↔ e.sameCase = true ∧ e.common check_c351da1cef2c_30.head = .yes ∧
      (∃ s ∈ check_c351da1cef2c_30.items, matched check_c351da1cef2c_30 e s = true) ∧
      (requiresAll check_c351da1cef2c_30.mode = true → ∀ s ∈ check_c351da1cef2c_30.items, accounted check_c351da1cef2c_30 e s = true) :=
  confirmed_iff check_c351da1cef2c_30 e
set_option maxRecDepth 4096 in
example : tests check_c351da1cef2c_30 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《西藏自治区邮电通信管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d5dd51c94
原文节选
第五十一条（节选）　禁止邮电工作人员有下列损害用户合法利益的行为：(一)私拆、隐匿、毁弃邮件、电报或者从中窃取财物；(二)延误邮件、电报的传递时间；(三)擅自中止对用户的邮电通信服务；(四)拒绝办理依法应当办理的邮电业务；(五)擅自改变邮电业务收费标准和增加收费项目；(六)强迫用户使用高资费邮电业务；(七)利用职务之便谋取私利；(八)玩忽职守；(九)其他损害用户合法利益的行为。
连续编号分项核对·列举禁令的行为命中
-/
def check_c351da1cef2c_51 : Rule :=
  ⟨"禁止邮电工作人员有下列损害用户合法利益的行为：", .prohibited, ["私拆、隐匿、毁弃邮件、电报或者从中窃取财物", "延误邮件、电报的传递时间", "擅自中止对用户的邮电通信服务", "拒绝办理依法应当办理的邮电业务", "擅自改变邮电业务收费标准和增加收费项目", "强迫用户使用高资费邮电业务", "利用职务之便谋取私利", "玩忽职守", "其他损害用户合法利益的行为"]⟩
theorem rule_c351da1cef2c_51 (e : Evidence) :
    confirmed check_c351da1cef2c_51 e = true ↔ e.sameCase = true ∧ e.common check_c351da1cef2c_51.head = .yes ∧
      (∃ s ∈ check_c351da1cef2c_51.items, matched check_c351da1cef2c_51 e s = true) ∧
      (requiresAll check_c351da1cef2c_51.mode = true → ∀ s ∈ check_c351da1cef2c_51.items, accounted check_c351da1cef2c_51 e s = true) :=
  confirmed_iff check_c351da1cef2c_51 e
set_option maxRecDepth 4096 in
example : tests check_c351da1cef2c_51 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
