import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《南通市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161c5b69e5d05d0
原文节选
第二十七条（节选）　市、县（市、区）人才公共服务机构应当做好人事档案管理服务，加强人才信息资源开发利用。
并列两项任务
-/
def check_dc288d5eb02b_27 : Rule := ⟨"市、县（市、区）人才公共服务机构", "做好人事档案管理服务", "加强人才信息资源开发利用", []⟩
theorem rule_dc288d5eb02b_27 (x : Record) :
    review check_dc288d5eb02b_27 x = .missing ↔ gap check_dc288d5eb02b_27 x :=
  missing_iff check_dc288d5eb02b_27 x
example : tests check_dc288d5eb02b_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南通市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161c5b69e5d05d0
原文节选
第二十九条（节选）　市、县（市、区）人民政府应当加大对人才创新创业的信贷支持，建立人才创新创业项目贷款风险补偿机制；
并列两项任务
-/
def check_dc288d5eb02b_29 : Rule := ⟨"市、县（市、区）人民政府", "加大对人才创新创业的信贷支持", "建立人才创新创业项目贷款风险补偿机制", []⟩
theorem rule_dc288d5eb02b_29 (x : Record) :
    review check_dc288d5eb02b_29 x = .missing ↔ gap check_dc288d5eb02b_29 x :=
  missing_iff check_dc288d5eb02b_29 x
example : tests check_dc288d5eb02b_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南通市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161c5b69e5d05d0
原文节选
第三十七条（节选）　市、县（市、区）人民政府应当扶持发展专业性、行业性人才市场，培育各类专业社会组织和人才中介服务机构。
并列两项任务
-/
def check_dc288d5eb02b_37 : Rule := ⟨"市、县（市、区）人民政府", "扶持发展专业性、行业性人才市场", "培育各类专业社会组织和人才中介服务机构", []⟩
theorem rule_dc288d5eb02b_37 (x : Record) :
    review check_dc288d5eb02b_37 x = .missing ↔ gap check_dc288d5eb02b_37 x :=
  missing_iff check_dc288d5eb02b_37 x
example : tests check_dc288d5eb02b_37 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南通市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca42a4cab6d88
原文节选
第三十五条（节选）　市、县（市、区）人民政府应当持续推进高水平开放，加快推动规则、规制、管理、标准等制度型开放，构建与高标准全球经贸规则相衔接的规则制度。
并列三项任务
-/
def check_2def7840c361_35 : Rule := ⟨"市、县（市、区）人民政府", "持续推进高水平开放", "加快推动规则、规制、管理、标准等制度型开放", ["构建与高标准全球经贸规则相衔接的规则制度"]⟩
theorem rule_2def7840c361_35 (x : Record) :
    review check_2def7840c361_35 x = .missing ↔ gap check_2def7840c361_35 x :=
  missing_iff check_2def7840c361_35 x
example : tests check_2def7840c361_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南通市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca42a4cab6d88
原文节选
第三十七条（节选）　市、县（市、区）人民政府应当建立多元化外商投资促进工作体系，推动形成政府、引资机构、行业协会商会、中介机构、产业链龙头企业等多方参与、灵活高效的外商投资促进协调联动机制。
并列两项任务
-/
def check_2def7840c361_37 : Rule := ⟨"市、县（市、区）人民政府", "建立多元化外商投资促进工作体系", "推动形成政府、引资机构、行业协会商会、中介机构、产业链龙头企业等多方参与、灵活高效的外商投资促进协调联动机制", []⟩
theorem rule_2def7840c361_37 (x : Record) :
    review check_2def7840c361_37 x = .missing ↔ gap check_2def7840c361_37 x :=
  missing_iff check_2def7840c361_37 x
example : tests check_2def7840c361_37 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南通市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca42a4cab6d88
原文节选
第三十八条（节选）　市、县（市、区）人民政府以及有关部门应当支持市场主体开展对外贸易和境外投资活动，提供涉外政策解读、风险防范化解等指导服务。
并列两项任务
-/
def check_2def7840c361_38 : Rule := ⟨"市、县（市、区）人民政府以及有关部门", "支持市场主体开展对外贸易和境外投资活动", "提供涉外政策解读、风险防范化解等指导服务", []⟩
theorem rule_2def7840c361_38 (x : Record) :
    review check_2def7840c361_38 x = .missing ↔ gap check_2def7840c361_38 x :=
  missing_iff check_2def7840c361_38 x
example : tests check_2def7840c361_38 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南通市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca42a4cab6d88
原文节选
第四十八条（节选）　市、县（市、区）人民政府应当统筹推进人力资源公共服务体系建设，促进人力资源服务业发展，完善人才培养、引进、激励和服务保障机制。
并列三项任务
-/
def check_2def7840c361_48 : Rule := ⟨"市、县（市、区）人民政府", "统筹推进人力资源公共服务体系建设", "促进人力资源服务业发展", ["完善人才培养、引进、激励和服务保障机制"]⟩
theorem rule_2def7840c361_48 (x : Record) :
    review check_2def7840c361_48 x = .missing ↔ gap check_2def7840c361_48 x :=
  missing_iff check_2def7840c361_48 x
example : tests check_2def7840c361_48 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南通市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca42a4cab6d88
原文节选
第五十一条（节选）　市、县（市、区）人民政府以及有关部门应当强化政务诚信建设，完善政务诚信监测和评价体系，建立健全政务失信记录、公示披露、督促整改、责任追究等政务守信践诺机制。
并列三项任务
-/
def check_2def7840c361_51 : Rule := ⟨"市、县（市、区）人民政府以及有关部门", "强化政务诚信建设", "完善政务诚信监测和评价体系", ["建立健全政务失信记录、公示披露、督促整改、责任追究等政务守信践诺机制"]⟩
theorem rule_2def7840c361_51 (x : Record) :
    review check_2def7840c361_51 x = .missing ↔ gap check_2def7840c361_51 x :=
  missing_iff check_2def7840c361_51 x
example : tests check_2def7840c361_51 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南通市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca42a4cab6d88
原文节选
第五十六条（节选）　市人民政府有关部门应当依法制定涉企轻微违法行为不予处罚、涉企一般违法行为从轻减轻处罚清单，实行动态管理，并及时公布。
并列三项任务
-/
def check_2def7840c361_56 : Rule := ⟨"市人民政府有关部门", "依法制定涉企轻微违法行为不予处罚、涉企一般违法行为从轻减轻处罚清单", "实行动态管理", ["并及时公布"]⟩
theorem rule_2def7840c361_56 (x : Record) :
    review check_2def7840c361_56 x = .missing ↔ gap check_2def7840c361_56 x :=
  missing_iff check_2def7840c361_56 x
example : tests check_2def7840c361_56 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南通市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca42a4cab6d88
原文节选
第六十一条（节选）　人民法院应当加强一站式诉讼服务中心建设，完善综合诉讼服务平台，推进诉讼服务掌上办理，提高民商事案件诉讼服务全程线上办理水平。
并列四项任务
-/
def check_2def7840c361_61 : Rule := ⟨"人民法院", "加强一站式诉讼服务中心建设", "完善综合诉讼服务平台", ["推进诉讼服务掌上办理", "提高民商事案件诉讼服务全程线上办理水平"]⟩
theorem rule_2def7840c361_61 (x : Record) :
    review check_2def7840c361_61 x = .missing ↔ gap check_2def7840c361_61 x :=
  missing_iff check_2def7840c361_61 x
example : tests check_2def7840c361_61 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南通市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca42a4cab6d88
原文节选
第六十三条（节选）　人民法院应当建立破产案件繁简分流、简易破产案件快速审理机制，优化审理流程，提高审判效率。
并列三项任务
-/
def check_2def7840c361_63 : Rule := ⟨"人民法院", "建立破产案件繁简分流、简易破产案件快速审理机制", "优化审理流程", ["提高审判效率"]⟩
theorem rule_2def7840c361_63 (x : Record) :
    review check_2def7840c361_63 x = .missing ↔ gap check_2def7840c361_63 x :=
  missing_iff check_2def7840c361_63 x
example : tests check_2def7840c361_63 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南通市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca42a4cab6d88
原文节选
第六十四条（节选）　人民法院应当完善执行联动机制，加强与有关部门、企事业单位的协作，健全信息共享机制。
并列三项任务
-/
def check_2def7840c361_64 : Rule := ⟨"人民法院", "完善执行联动机制", "加强与有关部门、企事业单位的协作", ["健全信息共享机制"]⟩
theorem rule_2def7840c361_64 (x : Record) :
    review check_2def7840c361_64 x = .missing ↔ gap check_2def7840c361_64 x :=
  missing_iff check_2def7840c361_64 x
example : tests check_2def7840c361_64 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南通市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f0185850e05c411a9
原文节选
第五十二条（节选）　市、县级人民政府应当制定政策，支持老旧住宅小区加装电梯。
并列两项任务
-/
def check_2af68e9d832a_52 : Rule := ⟨"市、县级人民政府", "制定政策", "支持老旧住宅小区加装电梯", []⟩
theorem rule_2af68e9d832a_52 (x : Record) :
    review check_2af68e9d832a_52 x = .missing ↔ gap check_2af68e9d832a_52 x :=
  missing_iff check_2af68e9d832a_52 x
example : tests check_2af68e9d832a_52 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南通市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db86a32624939
原文节选
第五条（节选）　市人民政府应当健全定期例会、跟踪督办等制度，协调处理旅游项目建设、文旅闲置资产盘活利用等重大问题，建立旅游发展工作评价制度。
并列三项任务
-/
def check_b5ae21e98051_5 : Rule := ⟨"市人民政府", "健全定期例会、跟踪督办等制度", "协调处理旅游项目建设、文旅闲置资产盘活利用等重大问题", ["建立旅游发展工作评价制度"]⟩
theorem rule_b5ae21e98051_5 (x : Record) :
    review check_b5ae21e98051_5 x = .missing ↔ gap check_b5ae21e98051_5 x :=
  missing_iff check_b5ae21e98051_5 x
example : tests check_b5ae21e98051_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南通市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db86a32624939
原文节选
第二十五条（节选）　市、县级人民政府及其体育等部门应当加强体育公园、健身步道、全民健身中心、公共体育场等体育设施建设，支持举办足球、篮球、排球、马拉松、击剑、体操、乒乓球、羽毛球、武术等国际国内体育赛事，发展户外运动项目，建设高质量户外运动目的地。
并列四项任务
-/
def check_b5ae21e98051_25 : Rule := ⟨"市、县级人民政府及其体育等部门", "加强体育公园、健身步道、全民健身中心、公共体育场等体育设施建设", "支持举办足球、篮球、排球、马拉松、击剑、体操、乒乓球、羽毛球、武术等国际国内体育赛事", ["发展户外运动项目", "建设高质量户外运动目的地"]⟩
theorem rule_b5ae21e98051_25 (x : Record) :
    review check_b5ae21e98051_25 x = .missing ↔ gap check_b5ae21e98051_25 x :=
  missing_iff check_b5ae21e98051_25 x
example : tests check_b5ae21e98051_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南通市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db86a32624939
原文节选
第三十四条（节选）　市、县级人民政府及其商务、旅游等部门应当鼓励和支持度假酒店、主题酒店、特色民宿等创新发展，加强旅游宣传，鼓励酒店参与星级旅游饭店和绿色旅游饭店评定、民宿参与等级旅游民宿评定，提升服务品质。
并列四项任务
-/
def check_b5ae21e98051_34 : Rule := ⟨"市、县级人民政府及其商务、旅游等部门", "鼓励和支持度假酒店、主题酒店、特色民宿等创新发展", "加强旅游宣传", ["鼓励酒店参与星级旅游饭店和绿色旅游饭店评定、民宿参与等级旅游民宿评定", "提升服务品质"]⟩
theorem rule_b5ae21e98051_34 (x : Record) :
    review check_b5ae21e98051_34 x = .missing ↔ gap check_b5ae21e98051_34 x :=
  missing_iff check_b5ae21e98051_34 x
example : tests check_b5ae21e98051_34 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南通市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db86a32624939
原文节选
第三十六条（节选）　旅游、住房和城乡建设、农业农村、商务、市场监督管理等部门应当鼓励和支持市场主体研发旅游商品，引导地理标志产品、地方特色商品向旅游商品转化，传承和弘扬老字号品牌，加强知识产权保护，培育、创新南通特色旅游商品。
并列五项任务
-/
def check_b5ae21e98051_36 : Rule := ⟨"旅游、住房和城乡建设、农业农村、商务、市场监督管理等部门", "鼓励和支持市场主体研发旅游商品", "引导地理标志产品、地方特色商品向旅游商品转化", ["传承和弘扬老字号品牌", "加强知识产权保护", "培育、创新南通特色旅游商品"]⟩
theorem rule_b5ae21e98051_36 (x : Record) :
    review check_b5ae21e98051_36 x = .missing ↔ gap check_b5ae21e98051_36 x :=
  missing_iff check_b5ae21e98051_36 x
example : tests check_b5ae21e98051_36 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南通市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db86a32624939
原文节选
第三十八条（节选）　市、县级人民政府应当支持和引导社会资本参与旅游业发展，完善重点文旅项目多元投入机制。
并列两项任务
-/
def check_b5ae21e98051_38 : Rule := ⟨"市、县级人民政府", "支持和引导社会资本参与旅游业发展", "完善重点文旅项目多元投入机制", []⟩
theorem rule_b5ae21e98051_38 (x : Record) :
    review check_b5ae21e98051_38 x = .missing ↔ gap check_b5ae21e98051_38 x :=
  missing_iff check_b5ae21e98051_38 x
example : tests check_b5ae21e98051_38 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南通市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db86a32624939
原文节选
第四十二条（节选）　市、县级人民政府及其交通运输、旅游、公安等部门应当优化全域旅游交通专线布局，完善道路旅游指示标识设置，建立连接市区、景区、交通枢纽的快速交通网络。
并列三项任务
-/
def check_b5ae21e98051_42 : Rule := ⟨"市、县级人民政府及其交通运输、旅游、公安等部门", "优化全域旅游交通专线布局", "完善道路旅游指示标识设置", ["建立连接市区、景区、交通枢纽的快速交通网络"]⟩
theorem rule_b5ae21e98051_42 (x : Record) :
    review check_b5ae21e98051_42 x = .missing ↔ gap check_b5ae21e98051_42 x :=
  missing_iff check_b5ae21e98051_42 x
example : tests check_b5ae21e98051_42 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南通市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db86a32624939
原文节选
第四十四条（节选）　市、县级人民政府应当制定旅游人才发展专项规划，加大文化创意、文化遗产保护利用、旅游管理、数智文旅等人才培养和引进力度。
并列两项任务
-/
def check_b5ae21e98051_44 : Rule := ⟨"市、县级人民政府", "制定旅游人才发展专项规划", "加大文化创意、文化遗产保护利用、旅游管理、数智文旅等人才培养和引进力度", []⟩
theorem rule_b5ae21e98051_44 (x : Record) :
    review check_b5ae21e98051_44 x = .missing ↔ gap check_b5ae21e98051_44 x :=
  missing_iff check_b5ae21e98051_44 x
example : tests check_b5ae21e98051_44 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南通市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db86a32624939
原文节选
第四十七条（节选）　市、县级人民政府应当加强旅游市场监管统筹，健全旅游综合监管机制，构建旅游市场执法协调监督工作体系。
并列三项任务
-/
def check_b5ae21e98051_47 : Rule := ⟨"市、县级人民政府", "加强旅游市场监管统筹", "健全旅游综合监管机制", ["构建旅游市场执法协调监督工作体系"]⟩
theorem rule_b5ae21e98051_47 (x : Record) :
    review check_b5ae21e98051_47 x = .missing ↔ gap check_b5ae21e98051_47 x :=
  missing_iff check_b5ae21e98051_47 x
example : tests check_b5ae21e98051_47 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南通市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941ac217b1670c
原文节选
第七条（节选）　市、县级人民政府应当开展长三角区域养老协同合作，促进养老服务资源要素自由流动，推动区域养老服务一体化高质量发展。
并列三项任务
-/
def check_0b0128ef2a8e_7 : Rule := ⟨"市、县级人民政府", "开展长三角区域养老协同合作", "促进养老服务资源要素自由流动", ["推动区域养老服务一体化高质量发展"]⟩
theorem rule_0b0128ef2a8e_7 (x : Record) :
    review check_0b0128ef2a8e_7 x = .missing ↔ gap check_0b0128ef2a8e_7 x :=
  missing_iff check_0b0128ef2a8e_7 x
example : tests check_0b0128ef2a8e_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南通市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941ac217b1670c
原文节选
第十六条（节选）　市、县级人民政府应当加强基本养老服务制度建设，制定发布本地区基本养老服务清单，明确基本养老服务的对象、项目、内容、标准以及责任部门等。
并列三项任务
-/
def check_0b0128ef2a8e_16 : Rule := ⟨"市、县级人民政府", "加强基本养老服务制度建设", "制定发布本地区基本养老服务清单", ["明确基本养老服务的对象、项目、内容、标准以及责任部门等"]⟩
theorem rule_0b0128ef2a8e_16 (x : Record) :
    review check_0b0128ef2a8e_16 x = .missing ↔ gap check_0b0128ef2a8e_16 x :=
  missing_iff check_0b0128ef2a8e_16 x
example : tests check_0b0128ef2a8e_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南通市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941ac217b1670c
原文节选
第十八条（节选）　市、县级人民政府应当建立困难老年人精准识别和动态管理机制，保障其依法享有基本养老服务。
并列两项任务
-/
def check_0b0128ef2a8e_18 : Rule := ⟨"市、县级人民政府", "建立困难老年人精准识别和动态管理机制", "保障其依法享有基本养老服务", []⟩
theorem rule_0b0128ef2a8e_18 (x : Record) :
    review check_0b0128ef2a8e_18 x = .missing ↔ gap check_0b0128ef2a8e_18 x :=
  missing_iff check_0b0128ef2a8e_18 x
example : tests check_0b0128ef2a8e_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南通市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941ac217b1670c
原文节选
第三十五条（节选）　市、县级人民政府应当提高老年医疗服务保障能力，加快老年医疗机构建设，优化老年医疗资源配置。
并列三项任务
-/
def check_0b0128ef2a8e_35 : Rule := ⟨"市、县级人民政府", "提高老年医疗服务保障能力", "加快老年医疗机构建设", ["优化老年医疗资源配置"]⟩
theorem rule_0b0128ef2a8e_35 (x : Record) :
    review check_0b0128ef2a8e_35 x = .missing ↔ gap check_0b0128ef2a8e_35 x :=
  missing_iff check_0b0128ef2a8e_35 x
example : tests check_0b0128ef2a8e_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南通市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941ac217b1670c
原文节选
第四十六条（节选）　市、县级人民政府应当建立健全养老服务综合监管制度，明确各部门监管职责，完善协同监管机制，加强养老服务事中事后监管，依法维护老年人合法权益。
并列五项任务
-/
def check_0b0128ef2a8e_46 : Rule := ⟨"市、县级人民政府", "建立健全养老服务综合监管制度", "明确各部门监管职责", ["完善协同监管机制", "加强养老服务事中事后监管", "依法维护老年人合法权益"]⟩
theorem rule_0b0128ef2a8e_46 (x : Record) :
    review check_0b0128ef2a8e_46 x = .missing ↔ gap check_0b0128ef2a8e_46 x :=
  missing_iff check_0b0128ef2a8e_46 x
example : tests check_0b0128ef2a8e_46 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南通市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941ac217b1670c
原文节选
第四十七条（节选）　市、县级人民政府应当加强养老服务标准体系建设，组织相关行政部门和单位实施养老服务国家标准、行业标准和地方标准。
并列两项任务
-/
def check_0b0128ef2a8e_47 : Rule := ⟨"市、县级人民政府", "加强养老服务标准体系建设", "组织相关行政部门和单位实施养老服务国家标准、行业标准和地方标准", []⟩
theorem rule_0b0128ef2a8e_47 (x : Record) :
    review check_0b0128ef2a8e_47 x = .missing ↔ gap check_0b0128ef2a8e_47 x :=
  missing_iff check_0b0128ef2a8e_47 x
example : tests check_0b0128ef2a8e_47 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南通市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61cd4ff55de5
原文节选
第六十三条（节选）　市、县（市、区）人民政府及其有关部门应当加强地方性法规的宣传和贯彻实施，提高法规的实施效果。
并列两项任务
-/
def check_87603b381bc0_63 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", "加强地方性法规的宣传和贯彻实施", "提高法规的实施效果", []⟩
theorem rule_87603b381bc0_63 (x : Record) :
    review check_87603b381bc0_63 x = .missing ↔ gap check_87603b381bc0_63 x :=
  missing_iff check_87603b381bc0_63 x
example : tests check_87603b381bc0_63 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南通市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a21adc37ccb
原文节选
第三十五条（节选）　市、县级人民政府应当加强与长三角区域相关城市的合作，建立建筑垃圾协同监管机制，推进信息共享和执法协作。
并列三项任务
-/
def check_3024b1473153_35 : Rule := ⟨"市、县级人民政府", "加强与长三角区域相关城市的合作", "建立建筑垃圾协同监管机制", ["推进信息共享和执法协作"]⟩
theorem rule_3024b1473153_35 (x : Record) :
    review check_3024b1473153_35 x = .missing ↔ gap check_3024b1473153_35 x :=
  missing_iff check_3024b1473153_35 x
example : tests check_3024b1473153_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南通市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858512fb281211
原文节选
第六条（节选）　市、县级人民政府应当组织开展房屋安全宣传教育，普及房屋安全知识，提高社会公众的主体责任意识和公共安全意识。
并列三项任务
-/
def check_e2a012d66b7d_6 : Rule := ⟨"市、县级人民政府", "组织开展房屋安全宣传教育", "普及房屋安全知识", ["提高社会公众的主体责任意识和公共安全意识"]⟩
theorem rule_e2a012d66b7d_6 (x : Record) :
    review check_e2a012d66b7d_6 x = .missing ↔ gap check_e2a012d66b7d_6 x :=
  missing_iff check_e2a012d66b7d_6 x
example : tests check_e2a012d66b7d_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南通市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017f00496b4b1789
原文节选
第十四条（节选）　医疗机构、红十字会等单位应当普及急救知识，开展急救培训，提升社会公众救护能力。
并列三项任务
-/
def check_1aff33edb91e_14 : Rule := ⟨"医疗机构、红十字会等单位", "普及急救知识", "开展急救培训", ["提升社会公众救护能力"]⟩
theorem rule_1aff33edb91e_14 (x : Record) :
    review check_1aff33edb91e_14 x = .missing ↔ gap check_1aff33edb91e_14 x :=
  missing_iff check_1aff33edb91e_14 x
example : tests check_1aff33edb91e_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南通市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017f00496b4b1789
原文节选
第二十六条（节选）　市、县（市、区）人民政府应当推进新时代文明实践中心（所、站）建设，提供资金保障，宣传科学理论和政策、培育践行主流价值、丰富活跃文化生活、持续推动移风易俗、倡导文明健康生活方式，引导群众提高思想觉悟、道德水准、文明素养和法治观念。
并列四项任务
-/
def check_1aff33edb91e_26 : Rule := ⟨"市、县（市、区）人民政府", "推进新时代文明实践中心（所、站）建设", "提供资金保障", ["宣传科学理论和政策、培育践行主流价值、丰富活跃文化生活、持续推动移风易俗、倡导文明健康生活方式", "引导群众提高思想觉悟、道德水准、文明素养和法治观念"]⟩
theorem rule_1aff33edb91e_26 (x : Record) :
    review check_1aff33edb91e_26 x = .missing ↔ gap check_1aff33edb91e_26 x :=
  missing_iff check_1aff33edb91e_26 x
example : tests check_1aff33edb91e_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南通市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843621d10e1acd
原文节选
第十一条（节选）　有关部门应当公布投诉、举报电话和线上举报等监督方式，依法查处相关违法行为。
并列两项任务
-/
def check_ce0b4a0c23b1_11 : Rule := ⟨"有关部门", "公布投诉、举报电话和线上举报等监督方式", "依法查处相关违法行为", []⟩
theorem rule_ce0b4a0c23b1_11 (x : Record) :
    review check_ce0b4a0c23b1_11 x = .missing ↔ gap check_ce0b4a0c23b1_11 x :=
  missing_iff check_ce0b4a0c23b1_11 x
example : tests check_ce0b4a0c23b1_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南通市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7346b0ef08ae
原文节选
第九条（节选）　机关、团体、企业、事业等单位应当落实消防安全主体责任，依法履行国家和省、市规定的消防安全职责，实行消防安全标准化管理，建立消防安全风险自查、隐患自除工作机制，制定灭火和应急疏散预案，定期组织开展消防安全培训和消防演练。
并列六项任务
-/
def check_499aab650e6e_9 : Rule := ⟨"机关、团体、企业、事业等单位", "落实消防安全主体责任", "依法履行国家和省、市规定的消防安全职责", ["实行消防安全标准化管理", "建立消防安全风险自查、隐患自除工作机制", "制定灭火和应急疏散预案", "定期组织开展消防安全培训和消防演练"]⟩
theorem rule_499aab650e6e_9 (x : Record) :
    review check_499aab650e6e_9 x = .missing ↔ gap check_499aab650e6e_9 x :=
  missing_iff check_499aab650e6e_9 x
example : tests check_499aab650e6e_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南通市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7346b0ef08ae
原文节选
第十七条（节选）　市、县级人民政府应当加强对农村消防工作的领导，做好农村公共消防设施的建设和维护管理工作，提高农村地区火灾预防和扑救能力。
并列三项任务
-/
def check_499aab650e6e_17 : Rule := ⟨"市、县级人民政府", "加强对农村消防工作的领导", "做好农村公共消防设施的建设和维护管理工作", ["提高农村地区火灾预防和扑救能力"]⟩
theorem rule_499aab650e6e_17 (x : Record) :
    review check_499aab650e6e_17 x = .missing ↔ gap check_499aab650e6e_17 x :=
  missing_iff check_499aab650e6e_17 x
example : tests check_499aab650e6e_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南通市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0841013fa05ac
原文节选
第三条（节选）　市、县级人民政府应当加强对畜禽养殖污染防治工作的组织领导，促进畜禽养殖业持续健康发展。
并列两项任务
-/
def check_e4888f7058ec_3 : Rule := ⟨"市、县级人民政府", "加强对畜禽养殖污染防治工作的组织领导", "促进畜禽养殖业持续健康发展", []⟩
theorem rule_e4888f7058ec_3 (x : Record) :
    review check_e4888f7058ec_3 x = .missing ↔ gap check_e4888f7058ec_3 x :=
  missing_iff check_e4888f7058ec_3 x
example : tests check_e4888f7058ec_3 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南通市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941abd99d466fa
原文节选
第六条（节选）　市、县级人民政府及其有关部门应当加强与长江三角洲区域以及其他地区在知识产权领域的交流协作，推进建设长江口产业创新绿色发展协同区，促进信息互通、执法互助、经验互鉴，推动实现区域知识产权制度建设和实施机制一体化。
并列四项任务
-/
def check_6d630212b1b1_6 : Rule := ⟨"市、县级人民政府及其有关部门", "加强与长江三角洲区域以及其他地区在知识产权领域的交流协作", "推进建设长江口产业创新绿色发展协同区", ["促进信息互通、执法互助、经验互鉴", "推动实现区域知识产权制度建设和实施机制一体化"]⟩
theorem rule_6d630212b1b1_6 (x : Record) :
    review check_6d630212b1b1_6 x = .missing ↔ gap check_6d630212b1b1_6 x :=
  missing_iff check_6d630212b1b1_6 x
example : tests check_6d630212b1b1_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南通市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941abd99d466fa
原文节选
第十二条（节选）　版权等部门应当采取措施，鼓励和支持作品创作和传播，引导著作权人依法进行著作权登记，推动数字经济、文化创意等领域的著作权创造和产业转化；
并列四项任务
-/
def check_6d630212b1b1_12 : Rule := ⟨"版权等部门", "采取措施", "鼓励和支持作品创作和传播", ["引导著作权人依法进行著作权登记", "推动数字经济、文化创意等领域的著作权创造和产业转化"]⟩
theorem rule_6d630212b1b1_12 (x : Record) :
    review check_6d630212b1b1_12 x = .missing ↔ gap check_6d630212b1b1_12 x :=
  missing_iff check_6d630212b1b1_12 x
example : tests check_6d630212b1b1_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南通市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941abd99d466fa
原文节选
第十三条（节选）　市、县级人民政府及其有关部门应当推进商标品牌建设，支持有关组织围绕区域特色产业申请注册集体商标、证明商标，培育企业品牌、产业集群品牌和区域品牌；
并列三项任务
-/
def check_6d630212b1b1_13 : Rule := ⟨"市、县级人民政府及其有关部门", "推进商标品牌建设", "支持有关组织围绕区域特色产业申请注册集体商标、证明商标", ["培育企业品牌、产业集群品牌和区域品牌"]⟩
theorem rule_6d630212b1b1_13 (x : Record) :
    review check_6d630212b1b1_13 x = .missing ↔ gap check_6d630212b1b1_13 x :=
  missing_iff check_6d630212b1b1_13 x
example : tests check_6d630212b1b1_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南通市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941abd99d466fa
原文节选
第十八条（节选）　金融监督管理、财政、市场监督管理（知识产权）等部门应当鼓励、支持金融机构创新金融产品和服务模式，优化知识产权质押融资、保险、风险投资、证券化、信托等金融服务，完善知识产权质押融资风险补偿机制和知识产权保险补贴机制。
并列三项任务
-/
def check_6d630212b1b1_18 : Rule := ⟨"金融监督管理、财政、市场监督管理（知识产权）等部门", "鼓励、支持金融机构创新金融产品和服务模式", "优化知识产权质押融资、保险、风险投资、证券化、信托等金融服务", ["完善知识产权质押融资风险补偿机制和知识产权保险补贴机制"]⟩
theorem rule_6d630212b1b1_18 (x : Record) :
    review check_6d630212b1b1_18 x = .missing ↔ gap check_6d630212b1b1_18 x :=
  missing_iff check_6d630212b1b1_18 x
example : tests check_6d630212b1b1_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南通市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941abd99d466fa
原文节选
第十九条（节选）　市、县级人民政府应当鼓励高等学校、科研院所建立专业化知识产权转移转化机构，支持其通过多种途径筹资设立知识产权管理资金和运营基金。
并列两项任务
-/
def check_6d630212b1b1_19 : Rule := ⟨"市、县级人民政府", "鼓励高等学校、科研院所建立专业化知识产权转移转化机构", "支持其通过多种途径筹资设立知识产权管理资金和运营基金", []⟩
theorem rule_6d630212b1b1_19 (x : Record) :
    review check_6d630212b1b1_19 x = .missing ↔ gap check_6d630212b1b1_19 x :=
  missing_iff check_6d630212b1b1_19 x
example : tests check_6d630212b1b1_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南通市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941abd99d466fa
原文节选
第二十条（节选）　市、县级人民政府及其有关部门应当指导、促进和规范知识产权市场化定价和交易，推进知识产权交易平台建设，优化信息发布、交易撮合、登记结算等服务，推动知识产权成果转化。
并列四项任务
-/
def check_6d630212b1b1_20 : Rule := ⟨"市、县级人民政府及其有关部门", "指导、促进和规范知识产权市场化定价和交易", "推进知识产权交易平台建设", ["优化信息发布、交易撮合、登记结算等服务", "推动知识产权成果转化"]⟩
theorem rule_6d630212b1b1_20 (x : Record) :
    review check_6d630212b1b1_20 x = .missing ↔ gap check_6d630212b1b1_20 x :=
  missing_iff check_6d630212b1b1_20 x
example : tests check_6d630212b1b1_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南通市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941abd99d466fa
原文节选
第二十一条（节选）　市、县级人民政府及其有关部门应当支持企业、高等学校、科研院所、服务机构等组建产业知识产权创新联合体，建设运营重点产业专利池，推动知识产权与创新链、产业链、资金链、人才链深度融合。
并列三项任务
-/
def check_6d630212b1b1_21 : Rule := ⟨"市、县级人民政府及其有关部门", "支持企业、高等学校、科研院所、服务机构等组建产业知识产权创新联合体", "建设运营重点产业专利池", ["推动知识产权与创新链、产业链、资金链、人才链深度融合"]⟩
theorem rule_6d630212b1b1_21 (x : Record) :
    review check_6d630212b1b1_21 x = .missing ↔ gap check_6d630212b1b1_21 x :=
  missing_iff check_6d630212b1b1_21 x
example : tests check_6d630212b1b1_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南通市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941abd99d466fa
原文节选
第二十二条（节选）　市、县级人民政府应当推动建立行政执法、司法保护、仲裁调解、行业自律、公民诚信等协同配合的知识产权保护机制，加强知识产权执法队伍建设，推进知识产权治理创新，构建严保护、大保护、快保护、同保护的工作格局。
并列四项任务
-/
def check_6d630212b1b1_22 : Rule := ⟨"市、县级人民政府", "推动建立行政执法、司法保护、仲裁调解、行业自律、公民诚信等协同配合的知识产权保护机制", "加强知识产权执法队伍建设", ["推进知识产权治理创新", "构建严保护、大保护、快保护、同保护的工作格局"]⟩
theorem rule_6d630212b1b1_22 (x : Record) :
    review check_6d630212b1b1_22 x = .missing ↔ gap check_6d630212b1b1_22 x :=
  missing_iff check_6d630212b1b1_22 x
example : tests check_6d630212b1b1_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南通市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941abd99d466fa
原文节选
第二十三条（节选）　市、县级人民政府及其有关部门应当完善知识产权快速协同保护机制，推进知识产权保护中心和具有区域产业特色的知识产权快速维权中心建设。
并列两项任务
-/
def check_6d630212b1b1_23 : Rule := ⟨"市、县级人民政府及其有关部门", "完善知识产权快速协同保护机制", "推进知识产权保护中心和具有区域产业特色的知识产权快速维权中心建设", []⟩
theorem rule_6d630212b1b1_23 (x : Record) :
    review check_6d630212b1b1_23 x = .missing ↔ gap check_6d630212b1b1_23 x :=
  missing_iff check_6d630212b1b1_23 x
example : tests check_6d630212b1b1_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南通市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941abd99d466fa
原文节选
第二十九条（节选）　人民检察院应当加强对知识产权民事、刑事、行政诉讼的法律监督，推进知识产权检察综合履职，探索知识产权行政、民事公益诉讼。
并列三项任务
-/
def check_6d630212b1b1_29 : Rule := ⟨"人民检察院", "加强对知识产权民事、刑事、行政诉讼的法律监督", "推进知识产权检察综合履职", ["探索知识产权行政、民事公益诉讼"]⟩
theorem rule_6d630212b1b1_29 (x : Record) :
    review check_6d630212b1b1_29 x = .missing ↔ gap check_6d630212b1b1_29 x :=
  missing_iff check_6d630212b1b1_29 x
example : tests check_6d630212b1b1_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南通市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941abd99d466fa
原文节选
第三十六条（节选）　负有知识产权管理职责的部门应当加强对专业市场的监管，推进专业市场知识产权保护规范化建设。
并列两项任务
-/
def check_6d630212b1b1_36 : Rule := ⟨"负有知识产权管理职责的部门", "加强对专业市场的监管", "推进专业市场知识产权保护规范化建设", []⟩
theorem rule_6d630212b1b1_36 (x : Record) :
    review check_6d630212b1b1_36 x = .missing ↔ gap check_6d630212b1b1_36 x :=
  missing_iff check_6d630212b1b1_36 x
example : tests check_6d630212b1b1_36 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南通市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941abd99d466fa
原文节选
第三十七条（节选）　市场监督管理（知识产权）、商务等部门应当加强对展会知识产权保护的协调、监督、检查，指导展会主办方、承办方及时处理纠纷。
并列两项任务
-/
def check_6d630212b1b1_37 : Rule := ⟨"市场监督管理（知识产权）、商务等部门", "加强对展会知识产权保护的协调、监督、检查", "指导展会主办方、承办方及时处理纠纷", []⟩
theorem rule_6d630212b1b1_37 (x : Record) :
    review check_6d630212b1b1_37 x = .missing ↔ gap check_6d630212b1b1_37 x :=
  missing_iff check_6d630212b1b1_37 x
example : tests check_6d630212b1b1_37 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南通市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941abd99d466fa
原文节选
第四十条（节选）　市、县级人民政府及其有关部门应当建立标准化、智能化、便利化的知识产权公共服务体系，发布公共服务清单、标准和流程，提供法律咨询、维权援助、纠纷调解等一站式服务，支持技术与创新支持中心、高校国家知识产权信息服务中心、国家知识产权信息公共服务网点等建设。
并列四项任务
-/
def check_6d630212b1b1_40 : Rule := ⟨"市、县级人民政府及其有关部门", "建立标准化、智能化、便利化的知识产权公共服务体系", "发布公共服务清单、标准和流程", ["提供法律咨询、维权援助、纠纷调解等一站式服务", "支持技术与创新支持中心、高校国家知识产权信息服务中心、国家知识产权信息公共服务网点等建设"]⟩
theorem rule_6d630212b1b1_40 (x : Record) :
    review check_6d630212b1b1_40 x = .missing ↔ gap check_6d630212b1b1_40 x :=
  missing_iff check_6d630212b1b1_40 x
example : tests check_6d630212b1b1_40 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南通市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941abd99d466fa
原文节选
第四十一条（节选）　市、县级人民政府及其有关部门应当采取措施，支持知识产权代理、运营、评估、法律、信息、咨询等服务机构发展，提升专业化、规范化水平。
并列三项任务
-/
def check_6d630212b1b1_41 : Rule := ⟨"市、县级人民政府及其有关部门", "采取措施", "支持知识产权代理、运营、评估、法律、信息、咨询等服务机构发展", ["提升专业化、规范化水平"]⟩
theorem rule_6d630212b1b1_41 (x : Record) :
    review check_6d630212b1b1_41 x = .missing ↔ gap check_6d630212b1b1_41 x :=
  missing_iff check_6d630212b1b1_41 x
example : tests check_6d630212b1b1_41 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南通市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4257b173c47
原文节选
第四条（节选）　市、县（市、区）人民政府应当加强对本行政区域内科技创新工作的组织和管理，编制科技创新发展规划，制定科技创新政策，完善科技创新体制机制，实施科技创新举措，协调解决科技创新活动中的重大问题。
并列六项任务
-/
def check_84f95c50e780_4 : Rule := ⟨"市、县（市、区）人民政府", "加强对本行政区域内科技创新工作的组织和管理", "编制科技创新发展规划", ["制定科技创新政策", "完善科技创新体制机制", "实施科技创新举措", "协调解决科技创新活动中的重大问题"]⟩
theorem rule_84f95c50e780_4 (x : Record) :
    review check_84f95c50e780_4 x = .missing ↔ gap check_84f95c50e780_4 x :=
  missing_iff check_84f95c50e780_4 x
example : tests check_84f95c50e780_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南通市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4257b173c47
原文节选
第十一条（节选）　市、县（市、区）人民政府应当组织推进数字技术创新，建设与数字经济发展相适应的技术创新体系，推进智能化改造和数字化转型。
并列三项任务
-/
def check_84f95c50e780_11 : Rule := ⟨"市、县（市、区）人民政府", "组织推进数字技术创新", "建设与数字经济发展相适应的技术创新体系", ["推进智能化改造和数字化转型"]⟩
theorem rule_84f95c50e780_11 (x : Record) :
    review check_84f95c50e780_11 x = .missing ↔ gap check_84f95c50e780_11 x :=
  missing_iff check_84f95c50e780_11 x
example : tests check_84f95c50e780_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南通市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4257b173c47
原文节选
第十三条（节选）　市、县（市、区）人民政府应当组织推进绿色技术创新基地平台建设和应用，提升风电、光伏、储能、动力电池、绿色建筑等领域前沿技术创新。
并列两项任务
-/
def check_84f95c50e780_13 : Rule := ⟨"市、县（市、区）人民政府", "组织推进绿色技术创新基地平台建设和应用", "提升风电、光伏、储能、动力电池、绿色建筑等领域前沿技术创新", []⟩
theorem rule_84f95c50e780_13 (x : Record) :
    review check_84f95c50e780_13 x = .missing ↔ gap check_84f95c50e780_13 x :=
  missing_iff check_84f95c50e780_13 x
example : tests check_84f95c50e780_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南通市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4257b173c47
原文节选
第十六条（节选）　市、县（市、区）人民政府应当发展和完善科技成果转化服务平台、技术市场，支持南通科技大市场建设。
并列两项任务
-/
def check_84f95c50e780_16 : Rule := ⟨"市、县（市、区）人民政府", "发展和完善科技成果转化服务平台、技术市场", "支持南通科技大市场建设", []⟩
theorem rule_84f95c50e780_16 (x : Record) :
    review check_84f95c50e780_16 x = .missing ↔ gap check_84f95c50e780_16 x :=
  missing_iff check_84f95c50e780_16 x
example : tests check_84f95c50e780_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南通市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4257b173c47
原文节选
第三十三条（节选）　市、县（市、区）人民政府应当加强众创空间、孵化器、加速器、产业园等科技孵化全链条载体建设，完善以服务能力、孵化绩效、可持续性发展为导向的评价体系。
并列两项任务
-/
def check_84f95c50e780_33 : Rule := ⟨"市、县（市、区）人民政府", "加强众创空间、孵化器、加速器、产业园等科技孵化全链条载体建设", "完善以服务能力、孵化绩效、可持续性发展为导向的评价体系", []⟩
theorem rule_84f95c50e780_33 (x : Record) :
    review check_84f95c50e780_33 x = .missing ↔ gap check_84f95c50e780_33 x :=
  missing_iff check_84f95c50e780_33 x
example : tests check_84f95c50e780_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南通市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4257b173c47
原文节选
第四十四条（节选）　市、县（市、区）人民政府应当建立稳定长效的知识产权发展投入保障机制，健全知识产权公共服务体系，推进国家知识产权强市、强县建设。
并列三项任务
-/
def check_84f95c50e780_44 : Rule := ⟨"市、县（市、区）人民政府", "建立稳定长效的知识产权发展投入保障机制", "健全知识产权公共服务体系", ["推进国家知识产权强市、强县建设"]⟩
theorem rule_84f95c50e780_44 (x : Record) :
    review check_84f95c50e780_44 x = .missing ↔ gap check_84f95c50e780_44 x :=
  missing_iff check_84f95c50e780_44 x
example : tests check_84f95c50e780_44 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南通市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4257b173c47
原文节选
第四十八条（节选）　市、县（市、区）人民政府应当鼓励和引导企事业单位建立科技专员制度，协调科技创新和科技管理中的相关工作。
并列两项任务
-/
def check_84f95c50e780_48 : Rule := ⟨"市、县（市、区）人民政府", "鼓励和引导企事业单位建立科技专员制度", "协调科技创新和科技管理中的相关工作", []⟩
theorem rule_84f95c50e780_48 (x : Record) :
    review check_84f95c50e780_48 x = .missing ↔ gap check_84f95c50e780_48 x :=
  missing_iff check_84f95c50e780_48 x
example : tests check_84f95c50e780_48 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南通市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a99320c272a
原文节选
第四十条（节选）　住房和城乡建设、交通运输等相关部门应当加强轨道交通安全监督管理，督促轨道交通经营单位采取措施及时消除安全隐患。
并列两项任务
-/
def check_512384e65fdf_40 : Rule := ⟨"住房和城乡建设、交通运输等相关部门", "加强轨道交通安全监督管理", "督促轨道交通经营单位采取措施及时消除安全隐患", []⟩
theorem rule_512384e65fdf_40 (x : Record) :
    review check_512384e65fdf_40 x = .missing ↔ gap check_512384e65fdf_40 x :=
  missing_iff check_512384e65fdf_40 x
example : tests check_512384e65fdf_40 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《江苏南通狼山国家森林公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818180929401819398fbe90cf8
原文节选
第十四条（节选）　森林公园管理机构、有关行政主管部门应当采取组织义务植树、人工造林、封山育林、景观营造等措施，提高森林公园森林覆盖率。
并列两项任务
-/
def check_8ff9306daebf_14 : Rule := ⟨"森林公园管理机构、有关行政主管部门", "采取组织义务植树、人工造林、封山育林、景观营造等措施", "提高森林公园森林覆盖率", []⟩
theorem rule_8ff9306daebf_14 (x : Record) :
    review check_8ff9306daebf_14 x = .missing ↔ gap check_8ff9306daebf_14 x :=
  missing_iff check_8ff9306daebf_14 x
example : tests check_8ff9306daebf_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
