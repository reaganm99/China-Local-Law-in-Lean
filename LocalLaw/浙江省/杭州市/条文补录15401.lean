import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《杭州之江国家旅游度假区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cb59e1bf1
原文节选
第十条（节选）　度假区管委会依法行使下列职权：（一）编制度假区的总体规划和发展计划，经杭州市人民政府批准后组织实施；（二）制定度假区的各项行政管理措施，并组织实施；（三）审批或审核报批度假区内的投资建设项目；（四）负责度假区的规划、建设、土地和房地产管理等有关工作；（五）负责度假区的园林绿化、环境保护工作；（六）负责度假区的财政、税务、审计、物价、统计、劳动、人事、治安和工商行政管理工作，受托监管国有资产；（七）管理度假区的旅游业务、对外经济技术合作和其他涉外经济活动；（八）处理度假区涉外事务；（九）统一规划和管理度假区的市政公用基础设施；（十）保障度假区内的企业依法自主经营；（十一）协调管理有关部门设在度假区内的派出机构的工作；（十二）杭州市人民政府授予的其他职权。
连续编号分项核对·列举事项的分项归属
-/
def check_c878bac02b72_10 : Rule :=
  ⟨"度假区管委会依法行使下列职权：", .candidate, ["编制度假区的总体规划和发展计划，经杭州市人民政府批准后组织实施", "制定度假区的各项行政管理措施，并组织实施", "审批或审核报批度假区内的投资建设项目", "负责度假区的规划、建设、土地和房地产管理等有关工作", "负责度假区的园林绿化、环境保护工作", "负责度假区的财政、税务、审计、物价、统计、劳动、人事、治安和工商行政管理工作，受托监管国有资产", "管理度假区的旅游业务、对外经济技术合作和其他涉外经济活动", "处理度假区涉外事务", "统一规划和管理度假区的市政公用基础设施", "保障度假区内的企业依法自主经营", "协调管理有关部门设在度假区内的派出机构的工作", "杭州市人民政府授予的其他职权"]⟩
theorem rule_c878bac02b72_10 (e : Evidence) :
    confirmed check_c878bac02b72_10 e = true ↔ e.sameCase = true ∧ e.common check_c878bac02b72_10.head = .yes ∧
      (∃ s ∈ check_c878bac02b72_10.items, matched check_c878bac02b72_10 e s = true) ∧
      (requiresAll check_c878bac02b72_10.mode = true → ∀ s ∈ check_c878bac02b72_10.items, accounted check_c878bac02b72_10 e s = true) :=
  confirmed_iff check_c878bac02b72_10 e
set_option maxRecDepth 4096 in
example : tests check_c878bac02b72_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《杭州市人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ece3cd2c9e
原文节选
第十三条（节选）　乡镇、街道人民调解委员会委员由下列人员担任：（一）本乡镇、街道辖区内设立的村民委员会、居民委员会、企业事业单位的人民调解委员会主任；（二）本乡镇、街道的司法助理员；（三）在本乡镇、街道辖区内居住的，懂法律、有专长、威望高、热心人民调解工作的社会志愿人员。
连续编号分项核对·列举事项的分项归属
-/
def check_dffff1f9936f_13 : Rule :=
  ⟨"乡镇、街道人民调解委员会委员由下列人员担任：", .candidate, ["本乡镇、街道辖区内设立的村民委员会、居民委员会、企业事业单位的人民调解委员会主任", "本乡镇、街道的司法助理员", "在本乡镇、街道辖区内居住的，懂法律、有专长、威望高、热心人民调解工作的社会志愿人员"]⟩
theorem rule_dffff1f9936f_13 (e : Evidence) :
    confirmed check_dffff1f9936f_13 e = true ↔ e.sameCase = true ∧ e.common check_dffff1f9936f_13.head = .yes ∧
      (∃ s ∈ check_dffff1f9936f_13.items, matched check_dffff1f9936f_13 e s = true) ∧
      (requiresAll check_dffff1f9936f_13.mode = true → ∀ s ∈ check_dffff1f9936f_13.items, accounted check_dffff1f9936f_13 e s = true) :=
  confirmed_iff check_dffff1f9936f_13 e
set_option maxRecDepth 4096 in
example : tests check_dffff1f9936f_13 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《杭州市人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ece3cd2c9e
原文节选
第二十五条（节选）　人民调解委员会不得受理调解下列纠纷：（一）法律、法规规定只能由专门机关管辖处理的，或者法律、法规禁止采用人民调解方式解决的纠纷案件；（二）人民法院、公安机关或者其他行政机关已经受理的纠纷案件。
连续编号分项核对·列举禁令的行为命中
-/
def check_dffff1f9936f_25 : Rule :=
  ⟨"人民调解委员会不得受理调解下列纠纷：", .prohibited, ["法律、法规规定只能由专门机关管辖处理的，或者法律、法规禁止采用人民调解方式解决的纠纷案件", "人民法院、公安机关或者其他行政机关已经受理的纠纷案件"]⟩
theorem rule_dffff1f9936f_25 (e : Evidence) :
    confirmed check_dffff1f9936f_25 e = true ↔ e.sameCase = true ∧ e.common check_dffff1f9936f_25.head = .yes ∧
      (∃ s ∈ check_dffff1f9936f_25.items, matched check_dffff1f9936f_25 e s = true) ∧
      (requiresAll check_dffff1f9936f_25.mode = true → ∀ s ∈ check_dffff1f9936f_25.items, accounted check_dffff1f9936f_25 e s = true) :=
  confirmed_iff check_dffff1f9936f_25 e
set_option maxRecDepth 4096 in
example : tests check_dffff1f9936f_25 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《杭州市人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ece3cd2c9e
原文节选
第三十六条（节选）　人民调解委员会实行庭式调解的，可以由三名以上人民调解员进行调解，在调查了解纠纷事实和收集必要证据的基础上，按照以下程序进行：（一）由调解主持人核对纠纷当事人和代理人身份，告知回避事项、权利义务和注意事项，并询问纠纷当事人是否自愿参加调解和申请回避；（二）由纠纷当事人陈述纠纷的起因、经过、请求及其理由；（三）询问纠纷当事人和证人，并出示和核对有关证据；（四）对纠纷当事人进行疏导教育；（五）协商和解方案；（六）宣布调解结论。
连续编号分项核对·列举事项的分项归属
-/
def check_dffff1f9936f_36 : Rule :=
  ⟨"人民调解委员会实行庭式调解的，可以由三名以上人民调解员进行调解，在调查了解纠纷事实和收集必要证据的基础上，按照以下程序进行：", .candidate, ["由调解主持人核对纠纷当事人和代理人身份，告知回避事项、权利义务和注意事项，并询问纠纷当事人是否自愿参加调解和申请回避", "由纠纷当事人陈述纠纷的起因、经过、请求及其理由", "询问纠纷当事人和证人，并出示和核对有关证据", "对纠纷当事人进行疏导教育", "协商和解方案", "宣布调解结论"]⟩
theorem rule_dffff1f9936f_36 (e : Evidence) :
    confirmed check_dffff1f9936f_36 e = true ↔ e.sameCase = true ∧ e.common check_dffff1f9936f_36.head = .yes ∧
      (∃ s ∈ check_dffff1f9936f_36.items, matched check_dffff1f9936f_36 e s = true) ∧
      (requiresAll check_dffff1f9936f_36.mode = true → ∀ s ∈ check_dffff1f9936f_36.items, accounted check_dffff1f9936f_36 e s = true) :=
  confirmed_iff check_dffff1f9936f_36 e
set_option maxRecDepth 4096 in
example : tests check_dffff1f9936f_36 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《杭州市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae1301670727af52145f
原文节选
第十二条（节选）　禁止吸烟场所或者区域内的任何人可以行使以下权利：（一）要求吸烟者立即停止吸烟；（二）要求该场所经营者或者管理者劝阻吸烟者吸烟或者劝其离开该场所、区域；（三）向有关控烟监管部门举报违反本条例规定的行为。
连续编号分项核对·列举事项的分项归属
-/
def check_7fbaf7880c02_12 : Rule :=
  ⟨"禁止吸烟场所或者区域内的任何人可以行使以下权利：", .candidate, ["要求吸烟者立即停止吸烟", "要求该场所经营者或者管理者劝阻吸烟者吸烟或者劝其离开该场所、区域", "向有关控烟监管部门举报违反本条例规定的行为"]⟩
theorem rule_7fbaf7880c02_12 (e : Evidence) :
    confirmed check_7fbaf7880c02_12 e = true ↔ e.sameCase = true ∧ e.common check_7fbaf7880c02_12.head = .yes ∧
      (∃ s ∈ check_7fbaf7880c02_12.items, matched check_7fbaf7880c02_12 e s = true) ∧
      (requiresAll check_7fbaf7880c02_12.mode = true → ∀ s ∈ check_7fbaf7880c02_12.items, accounted check_7fbaf7880c02_12 e s = true) :=
  confirmed_iff check_7fbaf7880c02_12 e
set_option maxRecDepth 4096 in
example : tests check_7fbaf7880c02_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《杭州市公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cbef81bf9
原文节选
第十七条（节选）　公园业主单位应加强公园设施的维护和管理，保持其安全、完好、整洁，色彩、外形与园容相协调，并符合下列规定：（一）游乐设施保养、维修、更新符合有关规定；（二）环境卫生设施保持其使用有效；（三）说明牌、警示牌、导游牌等标牌应按规定标识，采用中外文对照，并保持齐全、清晰、准确。
连续编号分项核对·列举事项的分项归属
-/
def check_f8c0ebd8656b_17 : Rule :=
  ⟨"公园业主单位应加强公园设施的维护和管理，保持其安全、完好、整洁，色彩、外形与园容相协调，并符合下列规定：", .candidate, ["游乐设施保养、维修、更新符合有关规定", "环境卫生设施保持其使用有效", "说明牌、警示牌、导游牌等标牌应按规定标识，采用中外文对照，并保持齐全、清晰、准确"]⟩
theorem rule_f8c0ebd8656b_17 (e : Evidence) :
    confirmed check_f8c0ebd8656b_17 e = true ↔ e.sameCase = true ∧ e.common check_f8c0ebd8656b_17.head = .yes ∧
      (∃ s ∈ check_f8c0ebd8656b_17.items, matched check_f8c0ebd8656b_17 e s = true) ∧
      (requiresAll check_f8c0ebd8656b_17.mode = true → ∀ s ∈ check_f8c0ebd8656b_17.items, accounted check_f8c0ebd8656b_17 e s = true) :=
  confirmed_iff check_f8c0ebd8656b_17 e
set_option maxRecDepth 4096 in
example : tests check_f8c0ebd8656b_17 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《杭州市城市国际化促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900ad00fe280e
原文节选
第四十三条（节选）　市和区、县（市）人民政府应当在以下方面采取措施，鼓励文化国际交流合作：（一）依托影剧院、音乐厅、美术馆、图书馆、文化馆、博物馆、纪念馆、非物质文化遗产馆、书画院等场所，举办有国际影响力的戏剧、音乐、舞蹈、影视、动漫、文学、美术、艺术品拍卖等文化交流活动；（二）引进在文化领域具有先进技术和管理经验的人才；（三）支持创作富有杭州特色和国际元素的文化作品；（四）引导社会力量参与对外文化交流，拓展境外文化市场；（五）加强与国际知名文化组织、机构合作，建设国际文化交流平台。
连续编号分项核对·列举事项的分项归属
-/
def check_b7fbb9fe4361_43 : Rule :=
  ⟨"市和区、县（市）人民政府应当在以下方面采取措施，鼓励文化国际交流合作：", .candidate, ["依托影剧院、音乐厅、美术馆、图书馆、文化馆、博物馆、纪念馆、非物质文化遗产馆、书画院等场所，举办有国际影响力的戏剧、音乐、舞蹈、影视、动漫、文学、美术、艺术品拍卖等文化交流活动", "引进在文化领域具有先进技术和管理经验的人才", "支持创作富有杭州特色和国际元素的文化作品", "引导社会力量参与对外文化交流，拓展境外文化市场", "加强与国际知名文化组织、机构合作，建设国际文化交流平台"]⟩
theorem rule_b7fbb9fe4361_43 (e : Evidence) :
    confirmed check_b7fbb9fe4361_43 e = true ↔ e.sameCase = true ∧ e.common check_b7fbb9fe4361_43.head = .yes ∧
      (∃ s ∈ check_b7fbb9fe4361_43.items, matched check_b7fbb9fe4361_43 e s = true) ∧
      (requiresAll check_b7fbb9fe4361_43.mode = true → ∀ s ∈ check_b7fbb9fe4361_43.items, accounted check_b7fbb9fe4361_43 e s = true) :=
  confirmed_iff check_b7fbb9fe4361_43 e
set_option maxRecDepth 4096 in
example : tests check_b7fbb9fe4361_43 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《杭州市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec94422c4d
原文节选
第七条（节选）　工会依法维护劳动者的合法权益，对用人单位执行劳动法律、法规、规章的下列情况进行监督：（一）劳动者就业权利保障的情况；（二）订立、履行、变更、解除、终止劳动合同的情况；（三）履行集体合同的情况；（四）工作时间、休息、休假的情况；（五）支付工资报酬、执行最低工资标准的情况；（六）劳动保护、劳动安全卫生、职工伤亡事故和职业病防治以及危害处理的情况；（七）女职工、未成年工和残疾职工特殊保护的情况；（八）职业培训和职业技能考核的情况；（九）社会保险、福利待遇的情况；（十）劳动者参与用人单位民主管理的情况；（十一）其他执行劳动法律、法规、规章的情况。
连续编号分项核对·列举事项的分项归属
-/
def check_b19ab68d1b0c_7 : Rule :=
  ⟨"工会依法维护劳动者的合法权益，对用人单位执行劳动法律、法规、规章的下列情况进行监督：", .candidate, ["劳动者就业权利保障的情况", "订立、履行、变更、解除、终止劳动合同的情况", "履行集体合同的情况", "工作时间、休息、休假的情况", "支付工资报酬、执行最低工资标准的情况", "劳动保护、劳动安全卫生、职工伤亡事故和职业病防治以及危害处理的情况", "女职工、未成年工和残疾职工特殊保护的情况", "职业培训和职业技能考核的情况", "社会保险、福利待遇的情况", "劳动者参与用人单位民主管理的情况", "其他执行劳动法律、法规、规章的情况"]⟩
theorem rule_b19ab68d1b0c_7 (e : Evidence) :
    confirmed check_b19ab68d1b0c_7 e = true ↔ e.sameCase = true ∧ e.common check_b19ab68d1b0c_7.head = .yes ∧
      (∃ s ∈ check_b19ab68d1b0c_7.items, matched check_b19ab68d1b0c_7 e s = true) ∧
      (requiresAll check_b19ab68d1b0c_7.mode = true → ∀ s ∈ check_b19ab68d1b0c_7.items, accounted check_b19ab68d1b0c_7 e s = true) :=
  confirmed_iff check_b19ab68d1b0c_7 e
set_option maxRecDepth 4096 in
example : tests check_b19ab68d1b0c_7 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《杭州市市政公用事业特许经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec99982c51
原文节选
第四条（节选）　下列直接关系公共利益、涉及公共资源配置的项目，可实行特许经营：（一）城市供水、管道燃气、集中供热、公共汽（电）车、城市轨道交通；（二）城市污水处理、城市地下共同管沟；（三）生活垃圾处理；（四）法律、法规规定的其他市政公用项目。
连续编号分项核对·列举事项的分项归属
-/
def check_e7856c8760e3_4 : Rule :=
  ⟨"下列直接关系公共利益、涉及公共资源配置的项目，可实行特许经营：", .candidate, ["城市供水、管道燃气、集中供热、公共汽（电）车、城市轨道交通", "城市污水处理、城市地下共同管沟", "生活垃圾处理", "法律、法规规定的其他市政公用项目"]⟩
theorem rule_e7856c8760e3_4 (e : Evidence) :
    confirmed check_e7856c8760e3_4 e = true ↔ e.sameCase = true ∧ e.common check_e7856c8760e3_4.head = .yes ∧
      (∃ s ∈ check_e7856c8760e3_4.items, matched check_e7856c8760e3_4 e s = true) ∧
      (requiresAll check_e7856c8760e3_4.mode = true → ∀ s ∈ check_e7856c8760e3_4.items, accounted check_e7856c8760e3_4 e s = true) :=
  confirmed_iff check_e7856c8760e3_4 e
set_option maxRecDepth 4096 in
example : tests check_e7856c8760e3_4 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《杭州市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601964819a2242388
原文节选
第十九条（节选）　装修垃圾管理责任人按照下列规定确定：（一）城市居住区，聘请物业服务人的，物业服务人为管理责任人；未聘请物业服务人的，社区居民委员会为管理责任人；（二）农村居住区，村民委员会为管理责任人；（三）机场、车站、码头、旅游景点、公园等公共场所，经营管理单位为管理责任人；（四）商场、集贸市场、超市、饭店、展览展销等经营场所，经营管理单位为管理责任人；（五）机关、团体、部队、企业事业等单位的办公管理区域，该单位为管理责任人。
连续编号分项核对·列举事项的分项归属
-/
def check_e93747391600_19 : Rule :=
  ⟨"装修垃圾管理责任人按照下列规定确定：", .candidate, ["城市居住区，聘请物业服务人的，物业服务人为管理责任人；未聘请物业服务人的，社区居民委员会为管理责任人", "农村居住区，村民委员会为管理责任人", "机场、车站、码头、旅游景点、公园等公共场所，经营管理单位为管理责任人", "商场、集贸市场、超市、饭店、展览展销等经营场所，经营管理单位为管理责任人", "机关、团体、部队、企业事业等单位的办公管理区域，该单位为管理责任人"]⟩
theorem rule_e93747391600_19 (e : Evidence) :
    confirmed check_e93747391600_19 e = true ↔ e.sameCase = true ∧ e.common check_e93747391600_19.head = .yes ∧
      (∃ s ∈ check_e93747391600_19.items, matched check_e93747391600_19 e s = true) ∧
      (requiresAll check_e93747391600_19.mode = true → ∀ s ∈ check_e93747391600_19.items, accounted check_e93747391600_19 e s = true) :=
  confirmed_iff check_e93747391600_19 e
set_option maxRecDepth 4096 in
example : tests check_e93747391600_19 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《杭州市建设工程施工安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eda6142d62
原文节选
第三十六条（节选）　建设行政主管部门或其委托的建设工程安全监督机构检查人员执行监督检查任务时应当出示有效证件，有权采取下列措施，有关单位和个人应当予以配合：（一）要求被检查单位提供有关建设工程施工安全的文件和资料；（二）进入建设工程施工现场进行安全生产监督检查；（三）对违反建设工程安全生产管理规定的行为，责令限期改正；（四）对检查中发现的安全事故隐患，责令立即排除。
连续编号分项核对·列举事项的分项归属
-/
def check_9068ab1e158f_36 : Rule :=
  ⟨"建设行政主管部门或其委托的建设工程安全监督机构检查人员执行监督检查任务时应当出示有效证件，有权采取下列措施，有关单位和个人应当予以配合：", .candidate, ["要求被检查单位提供有关建设工程施工安全的文件和资料", "进入建设工程施工现场进行安全生产监督检查", "对违反建设工程安全生产管理规定的行为，责令限期改正", "对检查中发现的安全事故隐患，责令立即排除"]⟩
theorem rule_9068ab1e158f_36 (e : Evidence) :
    confirmed check_9068ab1e158f_36 e = true ↔ e.sameCase = true ∧ e.common check_9068ab1e158f_36.head = .yes ∧
      (∃ s ∈ check_9068ab1e158f_36.items, matched check_9068ab1e158f_36 e s = true) ∧
      (requiresAll check_9068ab1e158f_36.mode = true → ∀ s ∈ check_9068ab1e158f_36.items, accounted check_9068ab1e158f_36 e s = true) :=
  confirmed_iff check_9068ab1e158f_36 e
set_option maxRecDepth 4096 in
example : tests check_9068ab1e158f_36 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《杭州市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd6b9b3e6d
原文节选
第二十条（节选）　法律援助主要采取下列形式：（一）法律咨询、代拟法律文书；（二）刑事辩护和刑事代理；（三）民事诉讼代理；（四）行政复议和行政诉讼代理；（五）各类诉讼案件的申诉代理；（六）仲裁代理；（七）非诉讼法律事务代理；（八）公证证明；（九）司法鉴定；（十）其他形式法律服务。
连续编号分项核对·列举事项的分项归属
-/
def check_d8f27f9cc890_20 : Rule :=
  ⟨"法律援助主要采取下列形式：", .candidate, ["法律咨询、代拟法律文书", "刑事辩护和刑事代理", "民事诉讼代理", "行政复议和行政诉讼代理", "各类诉讼案件的申诉代理", "仲裁代理", "非诉讼法律事务代理", "公证证明", "司法鉴定", "其他形式法律服务"]⟩
theorem rule_d8f27f9cc890_20 (e : Evidence) :
    confirmed check_d8f27f9cc890_20 e = true ↔ e.sameCase = true ∧ e.common check_d8f27f9cc890_20.head = .yes ∧
      (∃ s ∈ check_d8f27f9cc890_20.items, matched check_d8f27f9cc890_20 e s = true) ∧
      (requiresAll check_d8f27f9cc890_20.mode = true → ∀ s ∈ check_d8f27f9cc890_20.items, accounted check_d8f27f9cc890_20 e s = true) :=
  confirmed_iff check_d8f27f9cc890_20 e
set_option maxRecDepth 4096 in
example : tests check_d8f27f9cc890_20 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《杭州市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dcdc4f38d332a
原文节选
第五十三条（节选）　下列依法需要公告的事项，公安机关交通管理部门可以在互联网公众信息平台发布：（一）需要采取限制交通的措施或者作出与公众道路交通活动直接有关的决定的；（二）增设或者调换限速、单行、禁止转弯等禁令性交通标志、标线的；（三）车辆被依法扣留，当事人逾期未接受处理的；（四）机动车所有人逾期未办理注销登记，该机动车登记证书、号牌、行驶证作废的；（五）机动车驾驶证停止使用的；（六）机动车驾驶证作废的；（七）其他依法需要公告的事项。
连续编号分项核对·列举事项的分项归属
-/
def check_77762c64847f_53 : Rule :=
  ⟨"下列依法需要公告的事项，公安机关交通管理部门可以在互联网公众信息平台发布：", .candidate, ["需要采取限制交通的措施或者作出与公众道路交通活动直接有关的决定的", "增设或者调换限速、单行、禁止转弯等禁令性交通标志、标线的", "车辆被依法扣留，当事人逾期未接受处理的", "机动车所有人逾期未办理注销登记，该机动车登记证书、号牌、行驶证作废的", "机动车驾驶证停止使用的", "机动车驾驶证作废的", "其他依法需要公告的事项"]⟩
theorem rule_77762c64847f_53 (e : Evidence) :
    confirmed check_77762c64847f_53 e = true ↔ e.sameCase = true ∧ e.common check_77762c64847f_53.head = .yes ∧
      (∃ s ∈ check_77762c64847f_53.items, matched check_77762c64847f_53 e s = true) ∧
      (requiresAll check_77762c64847f_53.mode = true → ∀ s ∈ check_77762c64847f_53.items, accounted check_77762c64847f_53 e s = true) :=
  confirmed_iff check_77762c64847f_53 e
set_option maxRecDepth 4096 in
example : tests check_77762c64847f_53 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《杭州市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dcdc4f38d332a
原文节选
第五十九条（节选）　机动车驾驶人违反本条例规定，有下列情形之一的，由公安机关交通管理部门处五十元罚款：（一）开关车门影响其他车辆和行人通行的；（二）在夜间照明良好路段行驶时使用远光灯的；（三）城市公共客运车辆不按照规定进出站点的。
连续编号分项核对·择一事由的触发
-/
def check_77762c64847f_59 : Rule :=
  ⟨"机动车驾驶人违反本条例规定，有下列情形之一的，由公安机关交通管理部门处五十元罚款：", .reason, ["开关车门影响其他车辆和行人通行的", "在夜间照明良好路段行驶时使用远光灯的", "城市公共客运车辆不按照规定进出站点的"]⟩
theorem rule_77762c64847f_59 (e : Evidence) :
    confirmed check_77762c64847f_59 e = true ↔ e.sameCase = true ∧ e.common check_77762c64847f_59.head = .yes ∧
      (∃ s ∈ check_77762c64847f_59.items, matched check_77762c64847f_59 e s = true) ∧
      (requiresAll check_77762c64847f_59.mode = true → ∀ s ∈ check_77762c64847f_59.items, accounted check_77762c64847f_59 e s = true) :=
  confirmed_iff check_77762c64847f_59 e
set_option maxRecDepth 4096 in
example : tests check_77762c64847f_59 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《浙江天目山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191ef8234e60136
原文节选
第十二条（节选）　天目山保护区的主要保护对象为：（一）亚热带常绿阔叶林、北亚热带常绿落叶阔叶混交林和暖温带落叶阔叶林等森林生态系统；（二）银杏、金钱松、天目铁木、黑麂、华南梅花鹿、安吉小鲵等珍稀濒危野生动植物资源；（三）天目山独特的自然地貌、地质遗迹等自然景观；（四）天目山独特的红色资源、儒释道文化等人文资源；（五）柳杉古树群落等其他具有天目山保护区特色需要保护的对象。
连续编号分项核对·列举事项的分项归属
-/
def check_8ae7a8bb0dd5_12 : Rule :=
  ⟨"天目山保护区的主要保护对象为：", .candidate, ["亚热带常绿阔叶林、北亚热带常绿落叶阔叶混交林和暖温带落叶阔叶林等森林生态系统", "银杏、金钱松、天目铁木、黑麂、华南梅花鹿、安吉小鲵等珍稀濒危野生动植物资源", "天目山独特的自然地貌、地质遗迹等自然景观", "天目山独特的红色资源、儒释道文化等人文资源", "柳杉古树群落等其他具有天目山保护区特色需要保护的对象"]⟩
theorem rule_8ae7a8bb0dd5_12 (e : Evidence) :
    confirmed check_8ae7a8bb0dd5_12 e = true ↔ e.sameCase = true ∧ e.common check_8ae7a8bb0dd5_12.head = .yes ∧
      (∃ s ∈ check_8ae7a8bb0dd5_12.items, matched check_8ae7a8bb0dd5_12 e s = true) ∧
      (requiresAll check_8ae7a8bb0dd5_12.mode = true → ∀ s ∈ check_8ae7a8bb0dd5_12.items, accounted check_8ae7a8bb0dd5_12 e s = true) :=
  confirmed_iff check_8ae7a8bb0dd5_12 e
set_option maxRecDepth 4096 in
example : tests check_8ae7a8bb0dd5_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
