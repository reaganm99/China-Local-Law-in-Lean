import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《北京历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786859faa717f1
原文节选
第三十七条（节选）　街道办事处、乡镇人民政府在区人民政府的领导下，实施辖区内的历史文化街区、名镇、名村和传统村落保护工作，履行下列保护责任：（一）保持保护范围内历史格局、街巷肌理和传统风貌、空间尺度和历史环境要素的完整性；（二）开展日常巡查，及时处置危害保护对象的行为，并向相关主管部门报告；（三）落实街区保护更新和人居环境改善工作；（四）协助有关部门做好安全、防灾等工作。
逐项分工核对
-/
def check_dfbd274d6aa0_37 : Rule := ⟨.responsibility, "街道办事处、乡镇人民政府在区人民政府的领导下，实施辖区内的历史文化街区、名镇、名村和传统村落保护工作，履行下列保护责任：", ["保持保护范围内历史格局、街巷肌理和传统风貌、空间尺度和历史环境要素的完整性", "开展日常巡查，及时处置危害保护对象的行为，并向相关主管部门报告", "落实街区保护更新和人居环境改善工作", "协助有关部门做好安全、防灾等工作"]⟩
theorem rule_dfbd274d6aa0_37 (e : Evidence) (k : Nat) (s : String) (h : check_dfbd274d6aa0_37.items[k]? = some s) :
    (review check_dfbd274d6aa0_37 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_dfbd274d6aa0_37 e (k+1) = resolve .responsibility (e.acted s)) :=
  ⟨exception_iff check_dfbd274d6aa0_37 e k s h, applicable check_dfbd274d6aa0_37 e k s h⟩
example : probes check_dfbd274d6aa0_37 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside,
     .pending, .assignedResponsibility, .invalidIndex] := by rfl

/- 《北京市人民代表大会常务委员会财政经济工作监督办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056eea2e53688
原文节选
第二十条（节选）　市人民政府有关部门应当在财政经济委员会对发展规划草案进行初步审查时，按照要求提交下列材料：（一）本五年发展规划实施情况的总结评估报告；（二）下一个五年发展规划草案；（三）发展规划编制情况说明，其中应当对本五年发展规划主要目标和任务完成情况、市人民代表大会决议贯彻落实情况、下一个五年发展规划主要目标和重点任务的编制依据和考虑等情况作出说明和解释；（四）拟编制的下一个五年专项规划目录；（五）初步审查需要的其他材料。
逐项履行核对
-/
def check_c1a93b6a9d2c_20 : Rule := ⟨.duty, "市人民政府有关部门应当在财政经济委员会对发展规划草案进行初步审查时，按照要求提交下列材料：", ["本五年发展规划实施情况的总结评估报告", "下一个五年发展规划草案", "发展规划编制情况说明，其中应当对本五年发展规划主要目标和任务完成情况、市人民代表大会决议贯彻落实情况、下一个五年发展规划主要目标和重点任务的编制依据和考虑等情况作出说明和解释", "拟编制的下一个五年专项规划目录", "初步审查需要的其他材料"]⟩
theorem rule_c1a93b6a9d2c_20 (e : Evidence) (k : Nat) (s : String) (h : check_c1a93b6a9d2c_20.items[k]? = some s) :
    (review check_c1a93b6a9d2c_20 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_c1a93b6a9d2c_20 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_c1a93b6a9d2c_20 e k s h, applicable check_c1a93b6a9d2c_20 e k s h⟩
example : probes check_c1a93b6a9d2c_20 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《北京市单用途预付卡管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dbd099f3b530e
原文节选
第十二条（节选）　消费者享有下列权利：（一）了解经营者备案及预收资金存管情况；（二）向经营者全面了解预付卡所兑付的商品或者服务内容、数量和质量、价格和费用、有效期限、余额退回、风险警示、违约责任、争议解决等信息；（三）自主决定购买预付卡；（四）了解预付卡使用情况、查询消费记录、余额等信息；（五）法律、法规规定的其他权利。
逐项权利核对
-/
def check_490acade2619_12 : Rule := ⟨.right, "消费者享有下列权利：", ["了解经营者备案及预收资金存管情况", "向经营者全面了解预付卡所兑付的商品或者服务内容、数量和质量、价格和费用、有效期限、余额退回、风险警示、违约责任、争议解决等信息", "自主决定购买预付卡", "了解预付卡使用情况、查询消费记录、余额等信息", "法律、法规规定的其他权利"]⟩
theorem rule_490acade2619_12 (e : Evidence) (k : Nat) (s : String) (h : check_490acade2619_12.items[k]? = some s) :
    (review check_490acade2619_12 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_490acade2619_12 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_490acade2619_12 e k s h, applicable check_490acade2619_12 e k s h⟩
example : probes check_490acade2619_12 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《北京市图书馆条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e91504ef1
原文节选
第二十九条（节选）　读者在图书馆享有下列权利：（一）免费进行书目检索；（二）免费借阅图书、报刊；（三）获得工作人员提供的关于利用馆藏和网络文献信息资源的指导；（四）参加各种读书活动；（五）向图书馆或者其主管部门提出建议和意见。
逐项权利核对
-/
def check_f4d13b260f20_29 : Rule := ⟨.right, "读者在图书馆享有下列权利：", ["免费进行书目检索", "免费借阅图书、报刊", "获得工作人员提供的关于利用馆藏和网络文献信息资源的指导", "参加各种读书活动", "向图书馆或者其主管部门提出建议和意见"]⟩
theorem rule_f4d13b260f20_29 (e : Evidence) (k : Nat) (s : String) (h : check_f4d13b260f20_29.items[k]? = some s) :
    (review check_f4d13b260f20_29 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_f4d13b260f20_29 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_f4d13b260f20_29 e k s h, applicable check_f4d13b260f20_29 e k s h⟩
example : probes check_f4d13b260f20_29 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《北京市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0569bc359300d
原文节选
第七条（节选）　代表享有下列权利：（一）出席本级人民代表大会会议，参加审议各项议案、报告和其他议题，发表意见；（二）依法联名提出议案、质询案、罢免案等；（三）提出对各方面工作的建议、批评和意见；（四）参加本级人民代表大会的各项选举；（五）参加本级人民代表大会的各项表决；（六）参加本级人民代表大会闭会期间统一组织的履职活动；（七）获得依法履职所需的信息资料和各项保障；（八）法律规定的其他权利。
逐项权利核对
-/
def check_c2c574d595ee_7 : Rule := ⟨.right, "代表享有下列权利：", ["出席本级人民代表大会会议，参加审议各项议案、报告和其他议题，发表意见", "依法联名提出议案、质询案、罢免案等", "提出对各方面工作的建议、批评和意见", "参加本级人民代表大会的各项选举", "参加本级人民代表大会的各项表决", "参加本级人民代表大会闭会期间统一组织的履职活动", "获得依法履职所需的信息资料和各项保障", "法律规定的其他权利"]⟩
theorem rule_c2c574d595ee_7 (e : Evidence) (k : Nat) (s : String) (h : check_c2c574d595ee_7.items[k]? = some s) :
    (review check_c2c574d595ee_7 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_c2c574d595ee_7 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_c2c574d595ee_7 e k s h, applicable check_c2c574d595ee_7 e k s h⟩
example : probes check_c2c574d595ee_7 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《北京市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176fe7dfacb0b88
原文节选
第十四条（节选）　志愿者依法享有下列权利：（一）按照个人意愿和能力选择参与志愿服务活动；（二）获得有关志愿服务的真实、准确、完整信息，了解志愿服务过程中可能发生的风险；（三）获得开展志愿服务活动必需的条件和必要的保障；（四）获得开展志愿服务活动所需的教育和培训；（五）请求开展志愿服务活动的组织解决在志愿服务活动中遇到的困难；（六）要求开展志愿服务活动的组织无偿、如实、及时出具志愿服务记录证明；（七）因从事志愿服务导致本人人身、财产损害时，依法获得救济和补偿；（八）对志愿服务组织进行监督，提出批评和建议；（九）依法享有的其他权利。
逐项权利核对
-/
def check_1c2eccfbe339_14 : Rule := ⟨.right, "志愿者依法享有下列权利：", ["按照个人意愿和能力选择参与志愿服务活动", "获得有关志愿服务的真实、准确、完整信息，了解志愿服务过程中可能发生的风险", "获得开展志愿服务活动必需的条件和必要的保障", "获得开展志愿服务活动所需的教育和培训", "请求开展志愿服务活动的组织解决在志愿服务活动中遇到的困难", "要求开展志愿服务活动的组织无偿、如实、及时出具志愿服务记录证明", "因从事志愿服务导致本人人身、财产损害时，依法获得救济和补偿", "对志愿服务组织进行监督，提出批评和建议", "依法享有的其他权利"]⟩
theorem rule_1c2eccfbe339_14 (e : Evidence) (k : Nat) (s : String) (h : check_1c2eccfbe339_14.items[k]? = some s) :
    (review check_1c2eccfbe339_14 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_1c2eccfbe339_14 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_1c2eccfbe339_14 e k s h, applicable check_1c2eccfbe339_14 e k s h⟩
example : probes check_1c2eccfbe339_14 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《北京市永定河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b25b019aedbbd0a63cf5
原文节选
第二十条（节选）　禁止在永定河流域开展下列活动：（一）在河道、湖泊管理范围内建设妨碍行洪的建筑物、构筑物；（二）在河道、湖泊管理范围内倾倒垃圾、渣土，从事影响河势稳定、危害河岸堤防安全和其他妨碍河道行洪的活动；（三）在行洪河道内种植阻碍行洪的林木和高秆作物；（四）法律法规禁止的其他活动。
逐项禁令核对
-/
def check_a1d28a3cc3d7_20 : Rule := ⟨.prohibition, "禁止在永定河流域开展下列活动：", ["在河道、湖泊管理范围内建设妨碍行洪的建筑物、构筑物", "在河道、湖泊管理范围内倾倒垃圾、渣土，从事影响河势稳定、危害河岸堤防安全和其他妨碍河道行洪的活动", "在行洪河道内种植阻碍行洪的林木和高秆作物", "法律法规禁止的其他活动"]⟩
theorem rule_a1d28a3cc3d7_20 (e : Evidence) (k : Nat) (s : String) (h : check_a1d28a3cc3d7_20.items[k]? = some s) :
    (review check_a1d28a3cc3d7_20 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_a1d28a3cc3d7_20 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_a1d28a3cc3d7_20 e k s h, applicable check_a1d28a3cc3d7_20 e k s h⟩
example : probes check_a1d28a3cc3d7_20 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《北京市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196561690e44c66
原文节选
第四十七条（节选）　建筑物管理使用人应当按照消防技术标准和管理规定设置、维护管理安全疏散设施，确保安全疏散设施符合下列消防安全规定：（一）疏散通道、安全出口应当设置安全疏散指示标志和应急照明设施，不得予以遮挡；（二）防火门、防火卷帘、消防安全疏散指示标志、应急照明、排烟送风、消防应急广播等设施保持正常状态；（三）疏散通道、安全出口保持畅通，不得占用或者设置影响疏散的障碍物，不得在营业使用期间封闭安全出口。
逐项履行核对
-/
def check_e9ae54ac125c_47 : Rule := ⟨.duty, "建筑物管理使用人应当按照消防技术标准和管理规定设置、维护管理安全疏散设施，确保安全疏散设施符合下列消防安全规定：", ["疏散通道、安全出口应当设置安全疏散指示标志和应急照明设施，不得予以遮挡", "防火门、防火卷帘、消防安全疏散指示标志、应急照明、排烟送风、消防应急广播等设施保持正常状态", "疏散通道、安全出口保持畅通，不得占用或者设置影响疏散的障碍物，不得在营业使用期间封闭安全出口"]⟩
theorem rule_e9ae54ac125c_47 (e : Evidence) (k : Nat) (s : String) (h : check_e9ae54ac125c_47.items[k]? = some s) :
    (review check_e9ae54ac125c_47 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_e9ae54ac125c_47 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_e9ae54ac125c_47 e k s h, applicable check_e9ae54ac125c_47 e k s h⟩
example : probes check_e9ae54ac125c_47 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《北京市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef52824412e07
原文节选
第二十七条（节选）　业主在物业管理活动中，享有下列权利：（一）自行管理物业；（二）要求物业服务人按照物业服务合同的约定提供服务；（三）提议召开业主大会，并就物业管理的有关事项提出建议；（四）提出制定和修改临时管理规约、管理规约、业主大会议事规则的建议；（五）参加业主大会会议，行使投票权；（六）选举业主委员会委员，并享有被选举权；（七）监督业主大会筹备组、业主委员会或者物业管理委员会的工作；（八）监督物业服务人履行物业服务合同；（九）对共用部位、共用设施设备和相关场地使用享有知情权、监督权和收益权；（十）监督专项维修资金的管理和使用；（十一）法律法规规定的其他权利。
逐项权利核对
-/
def check_f6387d871123_27 : Rule := ⟨.right, "业主在物业管理活动中，享有下列权利：", ["自行管理物业", "要求物业服务人按照物业服务合同的约定提供服务", "提议召开业主大会，并就物业管理的有关事项提出建议", "提出制定和修改临时管理规约、管理规约、业主大会议事规则的建议", "参加业主大会会议，行使投票权", "选举业主委员会委员，并享有被选举权", "监督业主大会筹备组、业主委员会或者物业管理委员会的工作", "监督物业服务人履行物业服务合同", "对共用部位、共用设施设备和相关场地使用享有知情权、监督权和收益权", "监督专项维修资金的管理和使用", "法律法规规定的其他权利"]⟩
theorem rule_f6387d871123_27 (e : Evidence) (k : Nat) (s : String) (h : check_f6387d871123_27.items[k]? = some s) :
    (review check_f6387d871123_27 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_f6387d871123_27 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_f6387d871123_27 e k s h, applicable check_f6387d871123_27 e k s h⟩
example : probes check_f6387d871123_27 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《北京市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef52824412e07
原文节选
第七十一条（节选）　物业服务人应当建立、保存下列档案和资料：（一）小区共有部分经营管理档案；（二）小区监控系统、电梯、水泵、有限空间等共用部位、共用设施设备档案及其管理、运行、维修、养护记录；（三）水箱清洗记录及水箱水质检测报告；（四）住宅装饰装修管理资料；（五）业主名册；（六）签订的供水、供电、垃圾清运等书面协议；（七）物业服务活动中形成的与业主利益相关的其他资料。
逐项履行核对
-/
def check_f6387d871123_71 : Rule := ⟨.duty, "物业服务人应当建立、保存下列档案和资料：", ["小区共有部分经营管理档案", "小区监控系统、电梯、水泵、有限空间等共用部位、共用设施设备档案及其管理、运行、维修、养护记录", "水箱清洗记录及水箱水质检测报告", "住宅装饰装修管理资料", "业主名册", "签订的供水、供电、垃圾清运等书面协议", "物业服务活动中形成的与业主利益相关的其他资料"]⟩
theorem rule_f6387d871123_71 (e : Evidence) (k : Nat) (s : String) (h : check_f6387d871123_71.items[k]? = some s) :
    (review check_f6387d871123_71 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_f6387d871123_71 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_f6387d871123_71 e k s h, applicable check_f6387d871123_71 e k s h⟩
example : probes check_f6387d871123_71 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《北京市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811a0e9521c
原文节选
第二十六条（节选）　科普工作者享有下列权利：（一）依法创办或者参加科普组织，自主开展科普活动；（二）从事科普研究、创作，参加科普学术交流；（三）申请科普项目经费，获得科普创作、出版资金资助；（四）评定专业技术职称并享受相应待遇；（五）接受专业技术培训；（六）对科普工作提出意见和建议。
逐项权利核对
-/
def check_d02355c26278_26 : Rule := ⟨.right, "科普工作者享有下列权利：", ["依法创办或者参加科普组织，自主开展科普活动", "从事科普研究、创作，参加科普学术交流", "申请科普项目经费，获得科普创作、出版资金资助", "评定专业技术职称并享受相应待遇", "接受专业技术培训", "对科普工作提出意见和建议"]⟩
theorem rule_d02355c26278_26 (e : Evidence) (k : Nat) (s : String) (h : check_d02355c26278_26.items[k]? = some s) :
    (review check_d02355c26278_26 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_d02355c26278_26 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_d02355c26278_26 e k s h, applicable check_d02355c26278_26 e k s h⟩
example : probes check_d02355c26278_26 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《北京市非机动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b564019aed97bf5838b2
原文节选
第二十六条（节选）　禁止对电动自行车实施下列行为：（一）拼装电动自行车；（二）改装、加装电动机和电池等动力装置，或者更换为不符合国家标准的电动机和电池等动力装置；（三）拆除或者改动限速处理装置；（四）改装、加装车篷、车厢、座位、照明装置、高分贝喇叭等装置或者设备；（五）其他影响通行安全的改装、加装行为。
逐项禁令核对
-/
def check_3b6d4c5db074_26 : Rule := ⟨.prohibition, "禁止对电动自行车实施下列行为：", ["拼装电动自行车", "改装、加装电动机和电池等动力装置，或者更换为不符合国家标准的电动机和电池等动力装置", "拆除或者改动限速处理装置", "改装、加装车篷、车厢、座位、照明装置、高分贝喇叭等装置或者设备", "其他影响通行安全的改装、加装行为"]⟩
theorem rule_3b6d4c5db074_26 (e : Evidence) (k : Nat) (s : String) (h : check_3b6d4c5db074_26.items[k]? = some s) :
    (review check_3b6d4c5db074_26 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_3b6d4c5db074_26 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_3b6d4c5db074_26 e k s h, applicable check_3b6d4c5db074_26 e k s h⟩
example : probes check_3b6d4c5db074_26 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

end LocalLaw.Supplement
