import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《宁波东钱湖旅游度假区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280900154ae6
原文节选
第十条（节选）　度假区内的行政管理机构应当及时公开政务信息和服务信息，接受社会公众查询。
并列两项任务
-/
def check_12f93dcd5b03_10 : Rule := ⟨"度假区内的行政管理机构", "及时公开政务信息和服务信息", "接受社会公众查询", []⟩
theorem rule_12f93dcd5b03_10 (x : Record) :
    review check_12f93dcd5b03_10 x = .missing ↔ gap check_12f93dcd5b03_10 x :=
  missing_iff check_12f93dcd5b03_10 x
example : tests check_12f93dcd5b03_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宁波保税区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d2ba34da5
原文节选
第八条（节选）　保税区内的行政管理机构应当建立项目信息、中介服务信息、统计数据信息等公共信息库，及时公开政务信息和服务信息，接受社会公众查询。
并列三项任务
-/
def check_c92b2b524862_8 : Rule := ⟨"保税区内的行政管理机构", "建立项目信息、中介服务信息、统计数据信息等公共信息库", "及时公开政务信息和服务信息", ["接受社会公众查询"]⟩
theorem rule_c92b2b524862_8 (x : Record) :
    review check_c92b2b524862_8 x = .missing ↔ gap check_c92b2b524862_8 x :=
  missing_iff check_c92b2b524862_8 x
example : tests check_c92b2b524862_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宁波国家高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e82530169c23dc8d86bc8
原文节选
第二十七条（节选）　高新区管理委员会应当建立项目信息、中介服务信息、统计数据信息等公共信息库，及时公开政务信息和服务信息，接受社会公众查询。
并列三项任务
-/
def check_97021d2cfcef_27 : Rule := ⟨"高新区管理委员会", "建立项目信息、中介服务信息、统计数据信息等公共信息库", "及时公开政务信息和服务信息", ["接受社会公众查询"]⟩
theorem rule_97021d2cfcef_27 (x : Record) :
    review check_97021d2cfcef_27 x = .missing ↔ gap check_97021d2cfcef_27 x :=
  missing_iff check_97021d2cfcef_27 x
example : tests check_97021d2cfcef_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宁波国家高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e82530169c23dc8d86bc8
原文节选
第三十四条（节选）　市人民政府和高新区管理委员会应当设立创业投资引导基金，采取参股设立创业投资企业、跟进投资等方式，引导和扶持创业投资的发展。
并列三项任务
-/
def check_97021d2cfcef_34 : Rule := ⟨"市人民政府和高新区管理委员会", "设立创业投资引导基金", "采取参股设立创业投资企业、跟进投资等方式", ["引导和扶持创业投资的发展"]⟩
theorem rule_97021d2cfcef_34 (x : Record) :
    review check_97021d2cfcef_34 x = .missing ↔ gap check_97021d2cfcef_34 x :=
  missing_iff check_97021d2cfcef_34 x
example : tests check_97021d2cfcef_34 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宁波市专利管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e8d192cc5
原文节选
第六条（节选）　市和县（市）、区人民政府管理专利工作的部门应当加强对企业事业单位专利工作的指导，协助企业事业单位建立和完善专利管理制度，培训专利管理人员。
并列三项任务
-/
def check_459260f1d5f9_6 : Rule := ⟨"市和县（市）、区人民政府管理专利工作的部门", "加强对企业事业单位专利工作的指导", "协助企业事业单位建立和完善专利管理制度", ["培训专利管理人员"]⟩
theorem rule_459260f1d5f9_6 (x : Record) :
    review check_459260f1d5f9_6 x = .missing ↔ gap check_459260f1d5f9_6 x :=
  missing_iff check_459260f1d5f9_6 x
example : tests check_459260f1d5f9_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宁波市人民代表大会代表建议、批评和意见办理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286fa0182dc2
原文节选
第三条（节选）　有关机关、组织必须履行法定职责，研究办理代表建议、批评和意见并负责答复。
并列两项任务
-/
def check_254a9fbecb2d_3 : Rule := ⟨"有关机关、组织", "履行法定职责", "研究办理代表建议、批评和意见并负责答复", []⟩
theorem rule_254a9fbecb2d_3 (x : Record) :
    review check_254a9fbecb2d_3 x = .missing ↔ gap check_254a9fbecb2d_3 x :=
  missing_iff check_254a9fbecb2d_3 x
example : tests check_254a9fbecb2d_3 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宁波市人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f093e4f68
原文节选
第四条（节选）　市和县（市）区人民政府应当完善对人民调解工作的考核评价机制，推动人民调解在化解矛盾纠纷中发挥基础作用。
并列两项任务
-/
def check_059b6c9e0ed7_4 : Rule := ⟨"市和县（市）区人民政府", "完善对人民调解工作的考核评价机制", "推动人民调解在化解矛盾纠纷中发挥基础作用", []⟩
theorem rule_059b6c9e0ed7_4 (x : Record) :
    review check_059b6c9e0ed7_4 x = .missing ↔ gap check_059b6c9e0ed7_4 x :=
  missing_iff check_059b6c9e0ed7_4 x
example : tests check_059b6c9e0ed7_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宁波市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcde082a82d4b
原文节选
第四条（节选）　市和区（县、市）人民政府应当加强对物业管理的组织领导，建立健全部门分工负责、协同监管机制，协调解决物业管理的重大问题，统筹推进物业管理各项工作。
并列四项任务
-/
def check_b4d71d310d83_4 : Rule := ⟨"市和区（县、市）人民政府", "加强对物业管理的组织领导", "建立健全部门分工负责、协同监管机制", ["协调解决物业管理的重大问题", "统筹推进物业管理各项工作"]⟩
theorem rule_b4d71d310d83_4 (x : Record) :
    review check_b4d71d310d83_4 x = .missing ↔ gap check_b4d71d310d83_4 x :=
  missing_iff check_b4d71d310d83_4 x
example : tests check_b4d71d310d83_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宁波市供水和节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e597a590569b
原文节选
第八条（节选）　供水、节约用水行业协会应当完善行业自律制度，发挥宣传、服务和引导作用，促进供水、节约用水行业持续健康发展。
并列三项任务
-/
def check_6a34b440c0dd_8 : Rule := ⟨"供水、节约用水行业协会", "完善行业自律制度", "发挥宣传、服务和引导作用", ["促进供水、节约用水行业持续健康发展"]⟩
theorem rule_6a34b440c0dd_8 (x : Record) :
    review check_6a34b440c0dd_8 x = .missing ↔ gap check_6a34b440c0dd_8 x :=
  missing_iff check_6a34b440c0dd_8 x
example : tests check_6a34b440c0dd_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宁波市供水和节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e597a590569b
原文节选
第三十七条（节选）　区（县、市）人民政府应当统筹新建、扩建、改建工业园区的供水、排水、水处理、再生水利用以及水循环利用设施建设，推动企业间用水系统集成优化。
并列两项任务
-/
def check_6a34b440c0dd_37 : Rule := ⟨"区（县、市）人民政府", "统筹新建、扩建、改建工业园区的供水、排水、水处理、再生水利用以及水循环利用设施建设", "推动企业间用水系统集成优化", []⟩
theorem rule_6a34b440c0dd_37 (x : Record) :
    review check_6a34b440c0dd_37 x = .missing ↔ gap check_6a34b440c0dd_37 x :=
  missing_iff check_6a34b440c0dd_37 x
example : tests check_6a34b440c0dd_37 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宁波市供水和节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e597a590569b
原文节选
第三十八条（节选）　市、区（县、市）水行政主管部门应当提高灌溉用水效率，建设节水型灌区。
并列两项任务
-/
def check_6a34b440c0dd_38 : Rule := ⟨"市、区（县、市）水行政主管部门", "提高灌溉用水效率", "建设节水型灌区", []⟩
theorem rule_6a34b440c0dd_38 (x : Record) :
    review check_6a34b440c0dd_38 x = .missing ↔ gap check_6a34b440c0dd_38 x :=
  missing_iff check_6a34b440c0dd_38 x
example : tests check_6a34b440c0dd_38 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宁波市供水和节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e597a590569b
原文节选
第四十条（节选）　市、区（县、市）城镇供水主管部门应当推进城镇公共供水管网的节水改造，开展管网独立分区计量管理和压力控制管理。
并列两项任务
-/
def check_6a34b440c0dd_40 : Rule := ⟨"市、区（县、市）城镇供水主管部门", "推进城镇公共供水管网的节水改造", "开展管网独立分区计量管理和压力控制管理", []⟩
theorem rule_6a34b440c0dd_40 (x : Record) :
    review check_6a34b440c0dd_40 x = .missing ↔ gap check_6a34b440c0dd_40 x :=
  missing_iff check_6a34b440c0dd_40 x
example : tests check_6a34b440c0dd_40 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宁波市信息化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808eb884ad6
原文节选
第二十七条（节选）　市和县（市）、区人民政府应当统筹协调和领导本行政区域信息技术推广应用工作，建立和完善信息技术推广应用体系，推进各地区、各领域信息化平衡协调发展。
并列三项任务
-/
def check_ee8ab006d478_27 : Rule := ⟨"市和县（市）、区人民政府", "统筹协调和领导本行政区域信息技术推广应用工作", "建立和完善信息技术推广应用体系", ["推进各地区、各领域信息化平衡协调发展"]⟩
theorem rule_ee8ab006d478_27 (x : Record) :
    review check_ee8ab006d478_27 x = .missing ↔ gap check_ee8ab006d478_27 x :=
  missing_iff check_ee8ab006d478_27 x
example : tests check_ee8ab006d478_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宁波市信息化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808eb884ad6
原文节选
第二十九条（节选）　市和县（市）、区人民政府应当引导社会逐步建立、完善信用体系和网上结算、物流配送等信息系统，推进电子商务发展。
并列两项任务
-/
def check_ee8ab006d478_29 : Rule := ⟨"市和县（市）、区人民政府", "引导社会逐步建立、完善信用体系和网上结算、物流配送等信息系统", "推进电子商务发展", []⟩
theorem rule_ee8ab006d478_29 (x : Record) :
    review check_ee8ab006d478_29 x = .missing ↔ gap check_ee8ab006d478_29 x :=
  missing_iff check_ee8ab006d478_29 x
example : tests check_ee8ab006d478_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宁波市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017aae224b6e7d76
原文节选
第二十八条（节选）　市和区县（市）体育主管部门应当建立健全公共体育设施、全民健身活动安全管理制度，加强对从业人员的安全技能培训，强化日常安全检查、风险提示等监督管理工作。
并列三项任务
-/
def check_9278970dc434_28 : Rule := ⟨"市和区县（市）体育主管部门", "建立健全公共体育设施、全民健身活动安全管理制度", "加强对从业人员的安全技能培训", ["强化日常安全检查、风险提示等监督管理工作"]⟩
theorem rule_9278970dc434_28 (x : Record) :
    review check_9278970dc434_28 x = .missing ↔ gap check_9278970dc434_28 x :=
  missing_iff check_9278970dc434_28 x
example : tests check_9278970dc434_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宁波市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017aae224b6e7d76
原文节选
第三十二条（节选）　市和区县（市）体育主管部门、民政部门应当鼓励和支持体育社会组织发展，加大体育社会组织扶持力度，规范体育社会组织管理，提升体育社会组织的公共服务能力。
并列四项任务
-/
def check_9278970dc434_32 : Rule := ⟨"市和区县（市）体育主管部门、民政部门", "鼓励和支持体育社会组织发展", "加大体育社会组织扶持力度", ["规范体育社会组织管理", "提升体育社会组织的公共服务能力"]⟩
theorem rule_9278970dc434_32 (x : Record) :
    review check_9278970dc434_32 x = .missing ↔ gap check_9278970dc434_32 x :=
  missing_iff check_9278970dc434_32 x
example : tests check_9278970dc434_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宁波市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817355b38701735a4d84820760
原文节选
第八条（节选）　村（居）民委员会、业主委员会、物业服务企业和其他物业管理单位应当协助相关部门做好养犬管理工作，开展依法养犬、文明养犬宣传活动，引导、督促养犬人遵守养犬行为规范。
并列三项任务
-/
def check_7b35da58f37a_8 : Rule := ⟨"村（居）民委员会、业主委员会、物业服务企业和其他物业管理单位", "协助相关部门做好养犬管理工作", "开展依法养犬、文明养犬宣传活动", ["引导、督促养犬人遵守养犬行为规范"]⟩
theorem rule_7b35da58f37a_8 (x : Record) :
    review check_7b35da58f37a_8 x = .missing ↔ gap check_7b35da58f37a_8 x :=
  missing_iff check_7b35da58f37a_8 x
example : tests check_7b35da58f37a_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宁波市出租房安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8a6b9dc45ff
原文节选
第八条（节选）　市和区（县、市）人民政府及其相关部门、镇（乡）人民政府、街道办事处、村（居）民委员会应当定期开展出租房安全宣传教育活动，提高公民的安全意识。
并列两项任务
-/
def check_51ede8742c23_8 : Rule := ⟨"市和区（县、市）人民政府及其相关部门、镇（乡）人民政府、街道办事处、村（居）民委员会", "定期开展出租房安全宣传教育活动", "提高公民的安全意识", []⟩
theorem rule_51ede8742c23_8 (x : Record) :
    review check_51ede8742c23_8 x = .missing ↔ gap check_51ede8742c23_8 x :=
  missing_iff check_51ede8742c23_8 x
example : tests check_51ede8742c23_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宁波市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cd8ab2eb365df
原文节选
第八条（节选）　市和区（县、市）人民政府应当加强历史文化名城、街区、名镇、名村保护与全域国土空间综合整治、城市更新、乡村振兴等工作的协同，统筹城乡空间布局，改善保护范围内的基础设施、公共服务设施和居住环境，促进协调发展。
并列四项任务
-/
def check_584f3ba643b1_8 : Rule := ⟨"市和区（县、市）人民政府", "加强历史文化名城、街区、名镇、名村保护与全域国土空间综合整治、城市更新、乡村振兴等工作的协同", "统筹城乡空间布局", ["改善保护范围内的基础设施、公共服务设施和居住环境", "促进协调发展"]⟩
theorem rule_584f3ba643b1_8 (x : Record) :
    review check_584f3ba643b1_8 x = .missing ↔ gap check_584f3ba643b1_8 x :=
  missing_iff check_584f3ba643b1_8 x
example : tests check_584f3ba643b1_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宁波市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cd8ab2eb365df
原文节选
第十条（节选）　市和区（县、市）人民政府及其有关部门应当加强历史文化名城、街区、名镇、名村以及历史建筑特色文化资源的收集、整理、研究和传播，支持相关单位、市场主体创作生产和宣传推广以历史文化名城、街区、名镇、名村以及历史建筑为题材的文学艺术作品、特色传统剧目、广播电影电视节目等，促进历史文化传播。
并列三项任务
-/
def check_584f3ba643b1_10 : Rule := ⟨"市和区（县、市）人民政府及其有关部门", "加强历史文化名城、街区、名镇、名村以及历史建筑特色文化资源的收集、整理、研究和传播", "支持相关单位、市场主体创作生产和宣传推广以历史文化名城、街区、名镇、名村以及历史建筑为题材的文学艺术作品、特色传统剧目、广播电影电视节目等", ["促进历史文化传播"]⟩
theorem rule_584f3ba643b1_10 (x : Record) :
    review check_584f3ba643b1_10 x = .missing ↔ gap check_584f3ba643b1_10 x :=
  missing_iff check_584f3ba643b1_10 x
example : tests check_584f3ba643b1_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宁波市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6005e8b42697
原文节选
第十八条（节选）　市、县（市）人民政府应当落实国土空间规划要求，加强城市设计编制和管理工作，指导建筑设计和城市特色风貌塑造。
并列三项任务
-/
def check_b3a1bd18e58b_18 : Rule := ⟨"市、县（市）人民政府", "落实国土空间规划要求", "加强城市设计编制和管理工作", ["指导建筑设计和城市特色风貌塑造"]⟩
theorem rule_b3a1bd18e58b_18 (x : Record) :
    review check_b3a1bd18e58b_18 x = .missing ↔ gap check_b3a1bd18e58b_18 x :=
  missing_iff check_b3a1bd18e58b_18 x
example : tests check_b3a1bd18e58b_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宁波市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e0439b772792
原文节选
第三十二条（节选）　市和区（县、市）地名行政主管部门应当鼓励社会力量参与历史地名保护，支持相关单位和个人依法合理利用历史地名。
并列两项任务
-/
def check_f0863ea7d5ca_32 : Rule := ⟨"市和区（县、市）地名行政主管部门", "鼓励社会力量参与历史地名保护", "支持相关单位和个人依法合理利用历史地名", []⟩
theorem rule_f0863ea7d5ca_32 (x : Record) :
    review check_f0863ea7d5ca_32 x = .missing ↔ gap check_f0863ea7d5ca_32 x :=
  missing_iff check_f0863ea7d5ca_32 x
example : tests check_f0863ea7d5ca_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宁波市地理信息资源管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301653220fc92014a
原文节选
第二十三条（节选）　有关部门和单位应当建立与高等院校、科研机构和相关企业联合培养人才的机制，制定优秀人才评定和奖励政策，加强地理信息产业人才培养和引进工作。
并列三项任务
-/
def check_e85c6ecd56fb_23 : Rule := ⟨"有关部门和单位", "建立与高等院校、科研机构和相关企业联合培养人才的机制", "制定优秀人才评定和奖励政策", ["加强地理信息产业人才培养和引进工作"]⟩
theorem rule_e85c6ecd56fb_23 (x : Record) :
    review check_e85c6ecd56fb_23 x = .missing ↔ gap check_e85c6ecd56fb_23 x :=
  missing_iff check_e85c6ecd56fb_23 x
example : tests check_e85c6ecd56fb_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宁波市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f36aee1401bd3
原文节选
第八条（节选）　住房和城乡建设、自然资源和规划等部门应当加强城市更新法律法规和政策、典型案例的宣传，引导、支持公众参与城市更新活动。
并列两项任务
-/
def check_f29068d5e79f_8 : Rule := ⟨"住房和城乡建设、自然资源和规划等部门", "加强城市更新法律法规和政策、典型案例的宣传", "引导、支持公众参与城市更新活动", []⟩
theorem rule_f29068d5e79f_8 (x : Record) :
    review check_f29068d5e79f_8 x = .missing ↔ gap check_f29068d5e79f_8 x :=
  missing_iff check_f29068d5e79f_8 x
example : tests check_f29068d5e79f_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宁波市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f36aee1401bd3
原文节选
第二十九条（节选）　市住房和城乡建设部门应当完善政策措施，引导、鼓励在城市更新中对既有住宅加装电梯。
并列两项任务
-/
def check_f29068d5e79f_29 : Rule := ⟨"市住房和城乡建设部门", "完善政策措施", "引导、鼓励在城市更新中对既有住宅加装电梯", []⟩
theorem rule_f29068d5e79f_29 (x : Record) :
    review check_f29068d5e79f_29 x = .missing ↔ gap check_f29068d5e79f_29 x :=
  missing_iff check_f29068d5e79f_29 x
example : tests check_f29068d5e79f_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宁波市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f36aee1401bd3
原文节选
第四十条（节选）　市和区（县、市）人民政府应当建立财政支持、社会力量参与、物业权利人合理承担、金融服务保障的多元化城市更新资金筹措体系，完善与城市更新项目类型、规模等相适应的投资融资制度。
并列两项任务
-/
def check_f29068d5e79f_40 : Rule := ⟨"市和区（县、市）人民政府", "建立财政支持、社会力量参与、物业权利人合理承担、金融服务保障的多元化城市更新资金筹措体系", "完善与城市更新项目类型、规模等相适应的投资融资制度", []⟩
theorem rule_f29068d5e79f_40 (x : Record) :
    review check_f29068d5e79f_40 x = .missing ↔ gap check_f29068d5e79f_40 x :=
  missing_iff check_f29068d5e79f_40 x
example : tests check_f29068d5e79f_40 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宁波市基层公共卫生服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2cb95d233f37
原文节选
第四条（节选）　市和区（县、市）人民政府应当建立基层公共卫生服务重大事项协调机制，统筹协调基层医疗卫生机构设置、突发公共卫生事件应急保障与处置等重大事项。
并列两项任务
-/
def check_13ec7d6d111d_4 : Rule := ⟨"市和区（县、市）人民政府", "建立基层公共卫生服务重大事项协调机制", "统筹协调基层医疗卫生机构设置、突发公共卫生事件应急保障与处置等重大事项", []⟩
theorem rule_13ec7d6d111d_4 (x : Record) :
    review check_13ec7d6d111d_4 x = .missing ↔ gap check_13ec7d6d111d_4 x :=
  missing_iff check_13ec7d6d111d_4 x
example : tests check_13ec7d6d111d_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宁波市基层公共卫生服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2cb95d233f37
原文节选
第九条（节选）　市和区（县、市）人民政府应当建立健全健康教育体系，宣传、普及健康知识和技能，推进城乡居民形成健康生活方式。
并列三项任务
-/
def check_13ec7d6d111d_9 : Rule := ⟨"市和区（县、市）人民政府", "建立健全健康教育体系", "宣传、普及健康知识和技能", ["推进城乡居民形成健康生活方式"]⟩
theorem rule_13ec7d6d111d_9 (x : Record) :
    review check_13ec7d6d111d_9 x = .missing ↔ gap check_13ec7d6d111d_9 x :=
  missing_iff check_13ec7d6d111d_9 x
example : tests check_13ec7d6d111d_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宁波市基层公共卫生服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2cb95d233f37
原文节选
第二十条（节选）　市和区（县、市）卫生健康主管部门应当制定和实施母婴健康安全保障和出生缺陷综合防治计划，建立涵盖婚前、孕前、孕期、新生儿、儿童各阶段的出生缺陷防治体系。
并列两项任务
-/
def check_13ec7d6d111d_20 : Rule := ⟨"市和区（县、市）卫生健康主管部门", "制定和实施母婴健康安全保障和出生缺陷综合防治计划", "建立涵盖婚前、孕前、孕期、新生儿、儿童各阶段的出生缺陷防治体系", []⟩
theorem rule_13ec7d6d111d_20 (x : Record) :
    review check_13ec7d6d111d_20 x = .missing ↔ gap check_13ec7d6d111d_20 x :=
  missing_iff check_13ec7d6d111d_20 x
example : tests check_13ec7d6d111d_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宁波市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fddaa5046
原文节选
第七条（节选）　市和县（市、区）人民政府应当鼓励和支持大气污染防治的科学技术研究，推广先进实用的防治技术和装备。
并列两项任务
-/
def check_32273f68a95a_7 : Rule := ⟨"市和县（市、区）人民政府", "鼓励和支持大气污染防治的科学技术研究", "推广先进实用的防治技术和装备", []⟩
theorem rule_32273f68a95a_7 (x : Record) :
    review check_32273f68a95a_7 x = .missing ↔ gap check_32273f68a95a_7 x :=
  missing_iff check_32273f68a95a_7 x
example : tests check_32273f68a95a_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宁波市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fddaa5046
原文节选
第十四条（节选）　排污单位应当建立环境保护责任制度，明确单位负责人和相关人员的责任，并接受环境保护主管部门及其委托的环境监察机构和其他负有大气环境保护监督管理职责部门的监督检查。
并列三项任务
-/
def check_32273f68a95a_14 : Rule := ⟨"排污单位", "建立环境保护责任制度", "明确单位负责人和相关人员的责任", ["并接受环境保护主管部门及其委托的环境监察机构和其他负有大气环境保护监督管理职责部门的监督检查"]⟩
theorem rule_32273f68a95a_14 (x : Record) :
    review check_32273f68a95a_14 x = .missing ↔ gap check_32273f68a95a_14 x :=
  missing_iff check_32273f68a95a_14 x
example : tests check_32273f68a95a_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宁波市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d1f3271aa597c
原文节选
第六十二条（节选）　市和区县(市)市容环境卫生行政主管部门和综合行政执法部门应当加强执法队伍建设，实行执法责任制和行政过错责任追究制，规范监督检查行为，加强行政指导，实施行政处罚自由裁量基准制度和说理式行政处罚制度，提高执法水平和效率。
并列六项任务
-/
def check_df9634484fae_62 : Rule := ⟨"市和区县(市)市容环境卫生行政主管部门和综合行政执法部门", "加强执法队伍建设", "实行执法责任制和行政过错责任追究制", ["规范监督检查行为", "加强行政指导", "实施行政处罚自由裁量基准制度和说理式行政处罚制度", "提高执法水平和效率"]⟩
theorem rule_df9634484fae_62 (x : Record) :
    review check_df9634484fae_62 x = .missing ↔ gap check_df9634484fae_62 x :=
  missing_iff check_df9634484fae_62 x
example : tests check_df9634484fae_62 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宁波市广播电视管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0163fbf75a157083
原文节选
第二十条（节选）　广播电视台（站）、广播电视网络运营单位、信息网络传播视听节目服务单位和公共视听载体运营单位应当建立健全与国家网络信息安全相适应的安全管理制度、保障体系和技术保障手段，履行安全保障义务。
并列两项任务
-/
def check_645e77e2a964_20 : Rule := ⟨"广播电视台（站）、广播电视网络运营单位、信息网络传播视听节目服务单位和公共视听载体运营单位", "建立健全与国家网络信息安全相适应的安全管理制度、保障体系和技术保障手段", "履行安全保障义务", []⟩
theorem rule_645e77e2a964_20 (x : Record) :
    review check_645e77e2a964_20 x = .missing ↔ gap check_645e77e2a964_20 x :=
  missing_iff check_645e77e2a964_20 x
example : tests check_645e77e2a964_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宁波市广播电视管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0163fbf75a157083
原文节选
第二十五条（节选）　市和区县(市)广播电视主管部门应当采取措施，引导、推动广播电视网络运营单位之间开展合作和采用共同定制、集中采购等方式，提高广播电视机顶盒等用户终端设备在本市行政区域内的通用水平。
并列三项任务
-/
def check_645e77e2a964_25 : Rule := ⟨"市和区县(市)广播电视主管部门", "采取措施", "引导、推动广播电视网络运营单位之间开展合作和采用共同定制、集中采购等方式", ["提高广播电视机顶盒等用户终端设备在本市行政区域内的通用水平"]⟩
theorem rule_645e77e2a964_25 (x : Record) :
    review check_645e77e2a964_25 x = .missing ↔ gap check_645e77e2a964_25 x :=
  missing_iff check_645e77e2a964_25 x
example : tests check_645e77e2a964_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宁波市慈善事业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944f4b76ec2bff
原文节选
第十条（节选）　慈善联合会等慈善行业组织应当建立健全行业规范，加强行业自律，规范行业行为，提高慈善行业公信力。
并列四项任务
-/
def check_f432637d663b_10 : Rule := ⟨"慈善联合会等慈善行业组织", "建立健全行业规范", "加强行业自律", ["规范行业行为", "提高慈善行业公信力"]⟩
theorem rule_f432637d663b_10 (x : Record) :
    review check_f432637d663b_10 x = .missing ↔ gap check_f432637d663b_10 x :=
  missing_iff check_f432637d663b_10 x
example : tests check_f432637d663b_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宁波市数据应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdcafb132b95
原文节选
第七条（节选）　数据相关行业协会应当加强行业自律，推动行业诚信建设，引导从业者依法开展数据应用相关活动。
并列三项任务
-/
def check_17a0f069791d_7 : Rule := ⟨"数据相关行业协会", "加强行业自律", "推动行业诚信建设", ["引导从业者依法开展数据应用相关活动"]⟩
theorem rule_17a0f069791d_7 (x : Record) :
    review check_17a0f069791d_7 x = .missing ↔ gap check_17a0f069791d_7 x :=
  missing_iff check_17a0f069791d_7 x
example : tests check_17a0f069791d_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宁波市数据应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdcafb132b95
原文节选
第九条（节选）　市和区（县、市）人民政府及其有关部门应当加强数据应用领域相关知识、技术、政策的宣传、教育、培训，提高全社会数据认知和应用水平，提升公众的数据素养和数字技能。
并列三项任务
-/
def check_17a0f069791d_9 : Rule := ⟨"市和区（县、市）人民政府及其有关部门", "加强数据应用领域相关知识、技术、政策的宣传、教育、培训", "提高全社会数据认知和应用水平", ["提升公众的数据素养和数字技能"]⟩
theorem rule_17a0f069791d_9 (x : Record) :
    review check_17a0f069791d_9 x = .missing ↔ gap check_17a0f069791d_9 x :=
  missing_iff check_17a0f069791d_9 x
example : tests check_17a0f069791d_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宁波市数据应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdcafb132b95
原文节选
第二十七条（节选）　市和区（县、市）人民政府及其有关部门应当培育数据集成、数据经纪、合规认证、安全审计、数据公证、数据保险、数据托管、资产评估、争议处理、风险评估、人才培训等专业服务机构，提升数据流通交易全流程服务能力。
并列两项任务
-/
def check_17a0f069791d_27 : Rule := ⟨"市和区（县、市）人民政府及其有关部门", "培育数据集成、数据经纪、合规认证、安全审计、数据公证、数据保险、数据托管、资产评估、争议处理、风险评估、人才培训等专业服务机构", "提升数据流通交易全流程服务能力", []⟩
theorem rule_17a0f069791d_27 (x : Record) :
    review check_17a0f069791d_27 x = .missing ↔ gap check_17a0f069791d_27 x :=
  missing_iff check_17a0f069791d_27 x
example : tests check_17a0f069791d_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宁波市数据应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdcafb132b95
原文节选
第三十条（节选）　市和区（县、市）人民政府及其有关部门应当制定数据产业培育发展相关政策，加大资金扶持力度，引导数据要素高效应用，推动构建大中小企业融通发展、产业链上下游协同创新的数据产业生态体系。
并列四项任务
-/
def check_17a0f069791d_30 : Rule := ⟨"市和区（县、市）人民政府及其有关部门", "制定数据产业培育发展相关政策", "加大资金扶持力度", ["引导数据要素高效应用", "推动构建大中小企业融通发展、产业链上下游协同创新的数据产业生态体系"]⟩
theorem rule_17a0f069791d_30 (x : Record) :
    review check_17a0f069791d_30 x = .missing ↔ gap check_17a0f069791d_30 x :=
  missing_iff check_17a0f069791d_30 x
example : tests check_17a0f069791d_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宁波市数据应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdcafb132b95
原文节选
第三十三条（节选）　市和区（县、市）人民政府及其科学技术等部门应当提高科技领域数据汇聚整合和开发利用水平，推动数据支撑和服务科学研究、技术创新，提升协同创新能力。
并列三项任务
-/
def check_17a0f069791d_33 : Rule := ⟨"市和区（县、市）人民政府及其科学技术等部门", "提高科技领域数据汇聚整合和开发利用水平", "推动数据支撑和服务科学研究、技术创新", ["提升协同创新能力"]⟩
theorem rule_17a0f069791d_33 (x : Record) :
    review check_17a0f069791d_33 x = .missing ↔ gap check_17a0f069791d_33 x :=
  missing_iff check_17a0f069791d_33 x
example : tests check_17a0f069791d_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宁波市数据应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdcafb132b95
原文节选
第四十一条（节选）　市和区（县、市）各行业主管部门应当建立健全首席数据官和数据专员制度，统筹推进本部门、本行业数字化发展、数据资源管理和市场化开发利用、数据安全等工作。
并列两项任务
-/
def check_17a0f069791d_41 : Rule := ⟨"市和区（县、市）各行业主管部门", "建立健全首席数据官和数据专员制度", "统筹推进本部门、本行业数字化发展、数据资源管理和市场化开发利用、数据安全等工作", []⟩
theorem rule_17a0f069791d_41 (x : Record) :
    review check_17a0f069791d_41 x = .missing ↔ gap check_17a0f069791d_41 x :=
  missing_iff check_17a0f069791d_41 x
example : tests check_17a0f069791d_41 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宁波市数据应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdcafb132b95
原文节选
第四十六条（节选）　市和区（县、市）人民政府应当建立和完善数据安全综合治理体系，落实数据分类分级保护制度，保障数据在应用环节的安全。
并列三项任务
-/
def check_17a0f069791d_46 : Rule := ⟨"市和区（县、市）人民政府", "建立和完善数据安全综合治理体系", "落实数据分类分级保护制度", ["保障数据在应用环节的安全"]⟩
theorem rule_17a0f069791d_46 (x : Record) :
    review check_17a0f069791d_46 x = .missing ↔ gap check_17a0f069791d_46 x :=
  missing_iff check_17a0f069791d_46 x
example : tests check_17a0f069791d_46 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宁波市施工噪声污染防治规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a13e1f7f63999
原文节选
第十一条（节选）　建筑业、市政业、建筑装饰装修等行业协会应当加强行业自律，依法制定相关行业公约，定期组织开展培训交流，宣传推广低噪声施工工艺，推动行业内施工噪声污染防治工作。
并列五项任务
-/
def check_ded307e0fa1f_11 : Rule := ⟨"建筑业、市政业、建筑装饰装修等行业协会", "加强行业自律", "依法制定相关行业公约", ["定期组织开展培训交流", "宣传推广低噪声施工工艺", "推动行业内施工噪声污染防治工作"]⟩
theorem rule_ded307e0fa1f_11 (x : Record) :
    review check_ded307e0fa1f_11 x = .missing ↔ gap check_ded307e0fa1f_11 x :=
  missing_iff check_ded307e0fa1f_11 x
example : tests check_ded307e0fa1f_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宁波市法治乡村建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc96f456499a
原文节选
第二十一条（节选）　市和区县（市）人民法院、人民检察院、公安机关、司法行政部门应当加强基层法庭、检察室、派出所、司法所的建设，指导其参与法治乡村建设工作。
并列两项任务
-/
def check_baaeaea0ec70_21 : Rule := ⟨"市和区县（市）人民法院、人民检察院、公安机关、司法行政部门", "加强基层法庭、检察室、派出所、司法所的建设", "指导其参与法治乡村建设工作", []⟩
theorem rule_baaeaea0ec70_21 (x : Record) :
    review check_baaeaea0ec70_21 x = .missing ↔ gap check_baaeaea0ec70_21 x :=
  missing_iff check_baaeaea0ec70_21 x
example : tests check_baaeaea0ec70_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宁波市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174cdafa25e0895
原文节选
第四十五条（节选）　市、县（市）区人民政府应当建立燃气发展工作协调机制，明确各有关部门的管理职责，研究解决与燃气事业发展、燃气监督管理相关的重大问题。
并列三项任务
-/
def check_96e9ff15fea7_45 : Rule := ⟨"市、县（市）区人民政府", "建立燃气发展工作协调机制", "明确各有关部门的管理职责", ["研究解决与燃气事业发展、燃气监督管理相关的重大问题"]⟩
theorem rule_96e9ff15fea7_45 (x : Record) :
    review check_96e9ff15fea7_45 x = .missing ↔ gap check_96e9ff15fea7_45 x :=
  missing_iff check_96e9ff15fea7_45 x
example : tests check_96e9ff15fea7_45 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宁波市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174cdafa25e0895
原文节选
第四十九条（节选）　市、县（市）人民政府应当建立健全燃气应急储备制度，组织编制燃气供气应急预案。
并列两项任务
-/
def check_96e9ff15fea7_49 : Rule := ⟨"市、县（市）人民政府", "建立健全燃气应急储备制度", "组织编制燃气供气应急预案", []⟩
theorem rule_96e9ff15fea7_49 (x : Record) :
    review check_96e9ff15fea7_49 x = .missing ↔ gap check_96e9ff15fea7_49 x :=
  missing_iff check_96e9ff15fea7_49 x
example : tests check_96e9ff15fea7_49 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宁波市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612860044b1f29
原文节选
第十四条（节选）　工程承建单位应当开展灭防活动，清除建筑工地内老鼠、苍蝇、蚊子、蟑螂的孳生环境条件。
并列两项任务
-/
def check_6189c2d16e07_14 : Rule := ⟨"工程承建单位", "开展灭防活动", "清除建筑工地内老鼠、苍蝇、蚊子、蟑螂的孳生环境条件", []⟩
theorem rule_6189c2d16e07_14 (x : Record) :
    review check_6189c2d16e07_14 x = .missing ↔ gap check_6189c2d16e07_14 x :=
  missing_iff check_6189c2d16e07_14 x
example : tests check_6189c2d16e07_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宁波市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c238d565e351f
原文节选
第三十九条（节选）　工会、共青团、妇联、科协等人民团体应当发挥各自优势，组织开展宣传，推动全社会共同参与生活垃圾分类工作。
并列三项任务
-/
def check_1532cc55f251_39 : Rule := ⟨"工会、共青团、妇联、科协等人民团体", "发挥各自优势", "组织开展宣传", ["推动全社会共同参与生活垃圾分类工作"]⟩
theorem rule_1532cc55f251_39 (x : Record) :
    review check_1532cc55f251_39 x = .missing ↔ gap check_1532cc55f251_39 x :=
  missing_iff check_1532cc55f251_39 x
example : tests check_1532cc55f251_39 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宁波市电动自行车充电安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bd0e0264032f3
原文节选
第三条（节选）　市和区（县、市）人民政府及其有关部门应当落实电动自行车安全充电相关保障措施，加大充电设施的建设投入，支持社会力量参与建设，加强宣传教育，引导公民安全充电。
并列五项任务
-/
def check_4f342117b5fa_3 : Rule := ⟨"市和区（县、市）人民政府及其有关部门", "落实电动自行车安全充电相关保障措施", "加大充电设施的建设投入", ["支持社会力量参与建设", "加强宣传教育", "引导公民安全充电"]⟩
theorem rule_4f342117b5fa_3 (x : Record) :
    review check_4f342117b5fa_3 x = .missing ↔ gap check_4f342117b5fa_3 x :=
  missing_iff check_4f342117b5fa_3 x
example : tests check_4f342117b5fa_3 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宁波市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964828f46c199c
原文节选
第六条（节选）　人民法院应当依法履行审判职责，建立健全诉讼与非诉讼衔接的矛盾纠纷多元化解机制，引导当事人选择适宜的方式化解矛盾纠纷。
并列三项任务
-/
def check_0e4e72e7324c_6 : Rule := ⟨"人民法院", "依法履行审判职责", "建立健全诉讼与非诉讼衔接的矛盾纠纷多元化解机制", ["引导当事人选择适宜的方式化解矛盾纠纷"]⟩
theorem rule_0e4e72e7324c_6 (x : Record) :
    review check_0e4e72e7324c_6 x = .missing ↔ gap check_0e4e72e7324c_6 x :=
  missing_iff check_0e4e72e7324c_6 x
example : tests check_0e4e72e7324c_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宁波市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e5a326ec56f4
原文节选
第七条（节选）　市和区（县、市）人民政府应当加强政务诚信建设，完善政务信用记录、政务失信约束和问责机制。
并列两项任务
-/
def check_ad1ef6f1b9bd_7 : Rule := ⟨"市和区（县、市）人民政府", "加强政务诚信建设", "完善政务信用记录、政务失信约束和问责机制", []⟩
theorem rule_ad1ef6f1b9bd_7 (x : Record) :
    review check_ad1ef6f1b9bd_7 x = .missing ↔ gap check_ad1ef6f1b9bd_7 x :=
  missing_iff check_ad1ef6f1b9bd_7 x
example : tests check_ad1ef6f1b9bd_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宁波市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e5a326ec56f4
原文节选
第二十九条（节选）　社会信用主管部门应当探索与其他城市社会信用体系建设的合作，加强信用产品互认、信用经济发展、诚信建设经验等方面的交流，推进信用信息共享、信用标准统一和信用联合奖惩。
并列三项任务
-/
def check_ad1ef6f1b9bd_29 : Rule := ⟨"社会信用主管部门", "探索与其他城市社会信用体系建设的合作", "加强信用产品互认、信用经济发展、诚信建设经验等方面的交流", ["推进信用信息共享、信用标准统一和信用联合奖惩"]⟩
theorem rule_ad1ef6f1b9bd_29 (x : Record) :
    review check_ad1ef6f1b9bd_29 x = .missing ↔ gap check_ad1ef6f1b9bd_29 x :=
  missing_iff check_ad1ef6f1b9bd_29 x
example : tests check_ad1ef6f1b9bd_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宁波市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01685acbc6f50f56
原文节选
第三十七条（节选）　科技、教育、人力资源和社会保障等主管部门和科学技术协会等单位应当定期组织科普工作者开展专业培训，提升科普工作者的科学素质和科学传播能力。
并列两项任务
-/
def check_60c958db5407_37 : Rule := ⟨"科技、教育、人力资源和社会保障等主管部门和科学技术协会等单位", "定期组织科普工作者开展专业培训", "提升科普工作者的科学素质和科学传播能力", []⟩
theorem rule_60c958db5407_37 (x : Record) :
    review check_60c958db5407_37 x = .missing ↔ gap check_60c958db5407_37 x :=
  missing_iff check_60c958db5407_37 x
example : tests check_60c958db5407_37 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宁波市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601964821c133240c
原文节选
第四条（节选）　市和区（县、市）人民政府应当制定科技创新发展规划，明确科技创新平台和基础设施建设、关键核心技术攻关、科学技术人才支撑、科技成果转化、创新生态优化、新质生产力培育等方面的目标和任务。
并列两项任务
-/
def check_934c12544aa9_4 : Rule := ⟨"市和区（县、市）人民政府", "制定科技创新发展规划", "明确科技创新平台和基础设施建设、关键核心技术攻关、科学技术人才支撑、科技成果转化、创新生态优化、新质生产力培育等方面的目标和任务", []⟩
theorem rule_934c12544aa9_4 (x : Record) :
    review check_934c12544aa9_4 x = .missing ↔ gap check_934c12544aa9_4 x :=
  missing_iff check_934c12544aa9_4 x
example : tests check_934c12544aa9_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宁波市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601964821c133240c
原文节选
第九条（节选）　市和区（县、市）人民政府应当加强科学技术研究的规划和部署，强化项目、人才、平台系统布局，优化发展机制，促进以前沿科学、战略需求为导向的基础研究和以关键核心技术攻关为主的应用研究融通发展。
并列四项任务
-/
def check_934c12544aa9_9 : Rule := ⟨"市和区（县、市）人民政府", "加强科学技术研究的规划和部署", "强化项目、人才、平台系统布局", ["优化发展机制", "促进以前沿科学、战略需求为导向的基础研究和以关键核心技术攻关为主的应用研究融通发展"]⟩
theorem rule_934c12544aa9_9 (x : Record) :
    review check_934c12544aa9_9 x = .missing ↔ gap check_934c12544aa9_9 x :=
  missing_iff check_934c12544aa9_9 x
example : tests check_934c12544aa9_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宁波市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601964821c133240c
原文节选
第二十一条（节选）　市和区（县、市）人民政府应当建立健全科技企业创新发展促进和梯次孵化培育机制，推动各类创新要素向科技企业集聚，加大对初创科技企业、科技型中小微企业、高新技术企业、专精特新企业、制造业单项冠军企业等的扶持力度，培育具有核心竞争力的科技领军企业。
并列四项任务
-/
def check_934c12544aa9_21 : Rule := ⟨"市和区（县、市）人民政府", "建立健全科技企业创新发展促进和梯次孵化培育机制", "推动各类创新要素向科技企业集聚", ["加大对初创科技企业、科技型中小微企业、高新技术企业、专精特新企业、制造业单项冠军企业等的扶持力度", "培育具有核心竞争力的科技领军企业"]⟩
theorem rule_934c12544aa9_21 (x : Record) :
    review check_934c12544aa9_21 x = .missing ↔ gap check_934c12544aa9_21 x :=
  missing_iff check_934c12544aa9_21 x
example : tests check_934c12544aa9_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宁波市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601964821c133240c
原文节选
第三十一条（节选）　市和区（县、市）人民政府及其相关部门应当健全保险补偿、应用奖励等激励保障机制，加大对首台（套）装备、首批次新材料、首版次软件的采购力度，支持政府投资、国有投资项目使用新技术、新产品。
并列三项任务
-/
def check_934c12544aa9_31 : Rule := ⟨"市和区（县、市）人民政府及其相关部门", "健全保险补偿、应用奖励等激励保障机制", "加大对首台（套）装备、首批次新材料、首版次软件的采购力度", ["支持政府投资、国有投资项目使用新技术、新产品"]⟩
theorem rule_934c12544aa9_31 (x : Record) :
    review check_934c12544aa9_31 x = .missing ↔ gap check_934c12544aa9_31 x :=
  missing_iff check_934c12544aa9_31 x
example : tests check_934c12544aa9_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宁波市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601964821c133240c
原文节选
第三十七条（节选）　市和区（县、市）人力社保、教育、经济和信息化、发展和改革等部门应当优化产业技能人才培养政策，支持高等学校、中等职业学校、企业等建立健全产业技能人才实习、实训、交流、激励等机制。
并列两项任务
-/
def check_934c12544aa9_37 : Rule := ⟨"市和区（县、市）人力社保、教育、经济和信息化、发展和改革等部门", "优化产业技能人才培养政策", "支持高等学校、中等职业学校、企业等建立健全产业技能人才实习、实训、交流、激励等机制", []⟩
theorem rule_934c12544aa9_37 (x : Record) :
    review check_934c12544aa9_37 x = .missing ↔ gap check_934c12544aa9_37 x :=
  missing_iff check_934c12544aa9_37 x
example : tests check_934c12544aa9_37 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宁波市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601964821c133240c
原文节选
第五十条（节选）　市和区（县、市）人民政府应当采取政府资金引导、社会资本参与、市场化运作等方式，建立覆盖天使投资、创业投资、产业基金等类型的科技创新基金体系。
并列两项任务
-/
def check_934c12544aa9_50 : Rule := ⟨"市和区（县、市）人民政府", "采取政府资金引导、社会资本参与、市场化运作等方式", "建立覆盖天使投资、创业投资、产业基金等类型的科技创新基金体系", []⟩
theorem rule_934c12544aa9_50 (x : Record) :
    review check_934c12544aa9_50 x = .missing ↔ gap check_934c12544aa9_50 x :=
  missing_iff check_934c12544aa9_50 x
example : tests check_934c12544aa9_50 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宁波市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601964821c133240c
原文节选
第五十八条（节选）　市和区（县、市）人民政府应当制定和实施知识产权战略，建立和完善知识产权保护、扶持、资助和奖励制度，鼓励企业加大知识产权投入，促进高价值发明专利的创造、运用。
并列四项任务
-/
def check_934c12544aa9_58 : Rule := ⟨"市和区（县、市）人民政府", "制定和实施知识产权战略", "建立和完善知识产权保护、扶持、资助和奖励制度", ["鼓励企业加大知识产权投入", "促进高价值发明专利的创造、运用"]⟩
theorem rule_934c12544aa9_58 (x : Record) :
    review check_934c12544aa9_58 x = .missing ↔ gap check_934c12544aa9_58 x :=
  missing_iff check_934c12544aa9_58 x
example : tests check_934c12544aa9_58 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宁波市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fff421f25
原文节选
第七条（节选）　市和县（市）区人民政府应当采取措施，改善工作条件，加强职业保护，保障精神科执业医师、注册护士和精神卫生社会工作者的合法权益。
并列四项任务
-/
def check_37398e1d1bef_7 : Rule := ⟨"市和县（市）区人民政府", "采取措施", "改善工作条件", ["加强职业保护", "保障精神科执业医师、注册护士和精神卫生社会工作者的合法权益"]⟩
theorem rule_37398e1d1bef_7 (x : Record) :
    review check_37398e1d1bef_7 x = .missing ↔ gap check_37398e1d1bef_7 x :=
  missing_iff check_37398e1d1bef_7 x
example : tests check_37398e1d1bef_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宁波市终身教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280b5c044c44
原文节选
第十五条（节选）　教育等部门和妇联、共青团等单位应当指导和推进妇女儿童教育和青少年校外教育，普及家庭教育知识，促进以家庭教育素养、身心健康素养为主题的家长素养工程。
并列三项任务
-/
def check_c6d7483ef278_15 : Rule := ⟨"教育等部门和妇联、共青团等单位", "指导和推进妇女儿童教育和青少年校外教育", "普及家庭教育知识", ["促进以家庭教育素养、身心健康素养为主题的家长素养工程"]⟩
theorem rule_c6d7483ef278_15 (x : Record) :
    review check_c6d7483ef278_15 x = .missing ↔ gap check_c6d7483ef278_15 x :=
  missing_iff check_c6d7483ef278_15 x
example : tests check_c6d7483ef278_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宁波市终身教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280b5c044c44
原文节选
第二十四条（节选）　各行业、各部门应当整合优化区域内的终身教育资源，提高终身教育资源的使用效率。
并列两项任务
-/
def check_c6d7483ef278_24 : Rule := ⟨"各行业、各部门", "整合优化区域内的终身教育资源", "提高终身教育资源的使用效率", []⟩
theorem rule_c6d7483ef278_24 (x : Record) :
    review check_c6d7483ef278_24 x = .missing ↔ gap check_c6d7483ef278_24 x :=
  missing_iff check_c6d7483ef278_24 x
example : tests check_c6d7483ef278_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宁波市职业技能培训条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019be4a9df5e2275
原文节选
第三十条（节选）　危险化学品企业集中的区（县、市）人民政府应当建设安全技能公共实训基地，开展高危行业企业从业人员和特种作业人员安全技能实操实训。
并列两项任务
-/
def check_f6abd23a9fe9_30 : Rule := ⟨"危险化学品企业集中的区（县、市）人民政府", "建设安全技能公共实训基地", "开展高危行业企业从业人员和特种作业人员安全技能实操实训", []⟩
theorem rule_f6abd23a9fe9_30 (x : Record) :
    review check_f6abd23a9fe9_30 x = .missing ↔ gap check_f6abd23a9fe9_30 x :=
  missing_iff check_f6abd23a9fe9_30 x
example : tests check_f6abd23a9fe9_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宁波市职业技能培训条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019be4a9df5e2275
原文节选
第三十一条（节选）　市和区（县、市）人民政府应当建立健全职业技能竞赛体系，完善多方参与机制，推动有关部门和群团组织以及企业、职业学校、职业技能培训机构、行业组织等开展竞赛活动；
并列三项任务
-/
def check_f6abd23a9fe9_31 : Rule := ⟨"市和区（县、市）人民政府", "建立健全职业技能竞赛体系", "完善多方参与机制", ["推动有关部门和群团组织以及企业、职业学校、职业技能培训机构、行业组织等开展竞赛活动"]⟩
theorem rule_f6abd23a9fe9_31 (x : Record) :
    review check_f6abd23a9fe9_31 x = .missing ↔ gap check_f6abd23a9fe9_31 x :=
  missing_iff check_f6abd23a9fe9_31 x
example : tests check_f6abd23a9fe9_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宁波市职业教育校企合作促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175bf15db7379ad
原文节选
第十八条（节选）　教育、人力资源社会保障等部门应当采取措施，促进职业院校与企业人才的合理流动、有效配置。
并列两项任务
-/
def check_e16403980e23_18 : Rule := ⟨"教育、人力资源社会保障等部门", "采取措施", "促进职业院校与企业人才的合理流动、有效配置", []⟩
theorem rule_e16403980e23_18 (x : Record) :
    review check_e16403980e23_18 x = .missing ↔ gap check_e16403980e23_18 x :=
  missing_iff check_e16403980e23_18 x
example : tests check_e16403980e23_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宁波市非机动车管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c23883ae63515
原文节选
第六条（节选）　电动自行车行业协会、互联网租赁非机动车企业、快递企业、外卖企业等组织和单位应当加强行业自律和内部管理，建立安全管理规范，协助相关部门依法做好非机动车管理工作。
并列三项任务
-/
def check_019cb12078a6_6 : Rule := ⟨"电动自行车行业协会、互联网租赁非机动车企业、快递企业、外卖企业等组织和单位", "加强行业自律和内部管理", "建立安全管理规范", ["协助相关部门依法做好非机动车管理工作"]⟩
theorem rule_019cb12078a6_6 (x : Record) :
    review check_019cb12078a6_6 x = .missing ↔ gap check_019cb12078a6_6 x :=
  missing_iff check_019cb12078a6_6 x
example : tests check_019cb12078a6_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
