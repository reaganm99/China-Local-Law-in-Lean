import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《中国—马来西亚钦州产业园区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d53777090
原文节选
第四条（节选）　产业园区应当主动服务中国—东盟战略伙伴关系发展，加强中国—马来西亚投资与贸易合作，探索与马来西亚及其他东盟国家合作发展的新机制、新模式、新途径，发挥平台示范作用。
适用语境与履行义务
-/
def check_d28d182bb973_4 : Rule :=
  ⟨"产业园区", "产业园区", "", "主动服务中国—东盟战略伙伴关系发展，加强中国—马来西亚投资与贸易合作，探索与马来西亚及其他东盟国家合作发展的新机制、新模式、新途径，发挥平台示范作用", .duty⟩
theorem rule_d28d182bb973_4 (e : Evidence) :
    review check_d28d182bb973_4 e = outcome check_d28d182bb973_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_d28d182bb973_4.context = .yes ∧ e.party check_d28d182bb973_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d28d182bb973_4.action = .yes ∧ qualification check_d28d182bb973_4 e = .yes :=
  review_iff check_d28d182bb973_4 e
example : tests check_d28d182bb973_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《中国—马来西亚钦州产业园区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d53777090
原文节选
第十一条（节选）　园区管委会应当编制年度工作报告，报自治区人民政府。
适用语境与履行义务
-/
def check_d28d182bb973_11 : Rule :=
  ⟨"园区管委会", "园区管委会", "", "编制年度工作报告，报自治区人民政府", .duty⟩
theorem rule_d28d182bb973_11 (e : Evidence) :
    review check_d28d182bb973_11 e = outcome check_d28d182bb973_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_d28d182bb973_11.context = .yes ∧ e.party check_d28d182bb973_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d28d182bb973_11.action = .yes ∧ qualification check_d28d182bb973_11 e = .yes :=
  review_iff check_d28d182bb973_11 e
example : tests check_d28d182bb973_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《中国—马来西亚钦州产业园区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d53777090
原文节选
第十五条（节选）　中马合资公司受中国法律的管辖和保护，其一切活动应当遵守中国的法律法规。
适用语境与履行义务
-/
def check_d28d182bb973_15 : Rule :=
  ⟨"中马合资公司受中国法律的管辖和保护", "其一切活动", "", "遵守中国的法律法规", .duty⟩
theorem rule_d28d182bb973_15 (e : Evidence) :
    review check_d28d182bb973_15 e = outcome check_d28d182bb973_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_d28d182bb973_15.context = .yes ∧ e.party check_d28d182bb973_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d28d182bb973_15.action = .yes ∧ qualification check_d28d182bb973_15 e = .yes :=
  review_iff check_d28d182bb973_15 e
example : tests check_d28d182bb973_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《中国—马来西亚钦州产业园区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d53777090
原文节选
第二十六条（节选）　园区管委会可以创新征地搬迁安置模式，鼓励和引导农村集体经济组织参与征地搬迁安置工作，探索实行净地征收政策。
适用语境与选择办理
-/
def check_d28d182bb973_26 : Rule :=
  ⟨"园区管委会", "园区管委会", "", "创新征地搬迁安置模式，鼓励和引导农村集体经济组织参与征地搬迁安置工作，探索实行净地征收政策", .choice⟩
theorem rule_d28d182bb973_26 (e : Evidence) :
    review check_d28d182bb973_26 e = outcome check_d28d182bb973_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_d28d182bb973_26.context = .yes ∧ e.party check_d28d182bb973_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d28d182bb973_26.action = .yes ∧ qualification check_d28d182bb973_26 e = .yes :=
  review_iff check_d28d182bb973_26 e
example : tests check_d28d182bb973_26 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《中国—马来西亚钦州产业园区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d53777090
原文节选
第二十七条（节选）　园区管委会可以根据产业园区开发建设的实际需要，依法制定政府投资项目招标投标、政府采购和财政投资评审标准。
适用语境与选择办理
-/
def check_d28d182bb973_27 : Rule :=
  ⟨"园区管委会", "园区管委会", "", "根据产业园区开发建设的实际需要，依法制定政府投资项目招标投标、政府采购和财政投资评审标准", .choice⟩
theorem rule_d28d182bb973_27 (e : Evidence) :
    review check_d28d182bb973_27 e = outcome check_d28d182bb973_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_d28d182bb973_27.context = .yes ∧ e.party check_d28d182bb973_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d28d182bb973_27.action = .yes ∧ qualification check_d28d182bb973_27 e = .yes :=
  review_iff check_d28d182bb973_27 e
example : tests check_d28d182bb973_27 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《中国—马来西亚钦州产业园区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d53777090
原文节选
第二十八条（节选）　产业园区应当坚持绿色发展理念，构建绿色产业体系和空间格局，完善生态保护设施和措施，大力发展生态产业，建设节能环保智慧园区，推进产业和城市一体化生态新城建设。
适用语境与履行义务
-/
def check_d28d182bb973_28 : Rule :=
  ⟨"产业园区", "产业园区", "", "坚持绿色发展理念，构建绿色产业体系和空间格局，完善生态保护设施和措施，大力发展生态产业，建设节能环保智慧园区，推进产业和城市一体化生态新城建设", .duty⟩
theorem rule_d28d182bb973_28 (e : Evidence) :
    review check_d28d182bb973_28 e = outcome check_d28d182bb973_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_d28d182bb973_28.context = .yes ∧ e.party check_d28d182bb973_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d28d182bb973_28.action = .yes ∧ qualification check_d28d182bb973_28 e = .yes :=
  review_iff check_d28d182bb973_28 e
example : tests check_d28d182bb973_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《中国—马来西亚钦州产业园区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d53777090
原文节选
第二十九条（节选）　产业园区的产业项目应当符合经国家批准的产业发展指导目录的要求。
适用语境与履行义务
-/
def check_d28d182bb973_29 : Rule :=
  ⟨"产业园区的产业项目", "产业园区的产业项目", "", "符合经国家批准的产业发展指导目录的要求", .duty⟩
theorem rule_d28d182bb973_29 (e : Evidence) :
    review check_d28d182bb973_29 e = outcome check_d28d182bb973_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_d28d182bb973_29.context = .yes ∧ e.party check_d28d182bb973_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d28d182bb973_29.action = .yes ∧ qualification check_d28d182bb973_29 e = .yes :=
  review_iff check_d28d182bb973_29 e
example : tests check_d28d182bb973_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《中国—马来西亚钦州产业园区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d53777090
原文节选
第三十一条（节选）　自治区人民政府、园区管委会应当完善科技成果转化、产业化体制机制和大众创业、万众创新扶持政策。
适用语境与履行义务
-/
def check_d28d182bb973_31 : Rule :=
  ⟨"自治区人民政府、园区管委会", "自治区人民政府、园区管委会", "", "完善科技成果转化、产业化体制机制和大众创业、万众创新扶持政策", .duty⟩
theorem rule_d28d182bb973_31 (e : Evidence) :
    review check_d28d182bb973_31 e = outcome check_d28d182bb973_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_d28d182bb973_31.context = .yes ∧ e.party check_d28d182bb973_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d28d182bb973_31.action = .yes ∧ qualification check_d28d182bb973_31 e = .yes :=
  review_iff check_d28d182bb973_31 e
example : tests check_d28d182bb973_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《中国—马来西亚钦州产业园区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d53777090
原文节选
第三十四条（节选）　产业园区应当建立和完善产业园区生态环保指标体系，推广产业园区能源循环利用、水资源综合利用和废弃物的减量化、无害化、资源化，控制重点污染物排放总量，促进低碳循环经济发展。
适用语境与履行义务
-/
def check_d28d182bb973_34 : Rule :=
  ⟨"产业园区", "产业园区", "", "建立和完善产业园区生态环保指标体系，推广产业园区能源循环利用、水资源综合利用和废弃物的减量化、无害化、资源化，控制重点污染物排放总量，促进低碳循环经济发展", .duty⟩
theorem rule_d28d182bb973_34 (e : Evidence) :
    review check_d28d182bb973_34 e = outcome check_d28d182bb973_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_d28d182bb973_34.context = .yes ∧ e.party check_d28d182bb973_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d28d182bb973_34.action = .yes ∧ qualification check_d28d182bb973_34 e = .yes :=
  review_iff check_d28d182bb973_34 e
example : tests check_d28d182bb973_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《中国—马来西亚钦州产业园区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d53777090
原文节选
第四十条（节选）　产业园区应当建立与国际惯例相衔接的商事登记制度，实施多证合一、一照一码登记制度改革，简化企业设立登记程序，对企业设立、变更、投资实行一表申请、一口受理、一章审批。
适用语境与履行义务
-/
def check_d28d182bb973_40 : Rule :=
  ⟨"产业园区", "产业园区", "", "建立与国际惯例相衔接的商事登记制度，实施多证合一、一照一码登记制度改革，简化企业设立登记程序，对企业设立、变更、投资实行一表申请、一口受理、一章审批", .duty⟩
theorem rule_d28d182bb973_40 (e : Evidence) :
    review check_d28d182bb973_40 e = outcome check_d28d182bb973_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_d28d182bb973_40.context = .yes ∧ e.party check_d28d182bb973_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d28d182bb973_40.action = .yes ∧ qualification check_d28d182bb973_40 e = .yes :=
  review_iff check_d28d182bb973_40 e
example : tests check_d28d182bb973_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《中国—马来西亚钦州产业园区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d53777090
原文节选
第四十三条（节选）　产业园区应当完善市政设施配套和城市服务功能，加强产业园区内公共服务平台建设和管理，创新公共管理领域的管理机制和运作规则，营造良好的公共服务环境。
适用语境与履行义务
-/
def check_d28d182bb973_43 : Rule :=
  ⟨"产业园区", "产业园区", "", "完善市政设施配套和城市服务功能，加强产业园区内公共服务平台建设和管理，创新公共管理领域的管理机制和运作规则，营造良好的公共服务环境", .duty⟩
theorem rule_d28d182bb973_43 (e : Evidence) :
    review check_d28d182bb973_43 e = outcome check_d28d182bb973_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_d28d182bb973_43.context = .yes ∧ e.party check_d28d182bb973_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d28d182bb973_43.action = .yes ∧ qualification check_d28d182bb973_43 e = .yes :=
  review_iff check_d28d182bb973_43 e
example : tests check_d28d182bb973_43 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《中国—马来西亚钦州产业园区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d53777090
原文节选
第四十七条（节选）　产业园区应当建立健全利益协调机制和权益保障机制，健全重大决策社会稳定风险评估机制，畅通诉求表达和权益保障机制，建立健全社会舆情汇集和分析机制，完善纠纷排查调处工作制度。
适用语境与履行义务
-/
def check_d28d182bb973_47 : Rule :=
  ⟨"产业园区", "产业园区", "", "建立健全利益协调机制和权益保障机制，健全重大决策社会稳定风险评估机制，畅通诉求表达和权益保障机制，建立健全社会舆情汇集和分析机制，完善纠纷排查调处工作制度", .duty⟩
theorem rule_d28d182bb973_47 (e : Evidence) :
    review check_d28d182bb973_47 e = outcome check_d28d182bb973_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_d28d182bb973_47.context = .yes ∧ e.party check_d28d182bb973_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d28d182bb973_47.action = .yes ∧ qualification check_d28d182bb973_47 e = .yes :=
  review_iff check_d28d182bb973_47 e
example : tests check_d28d182bb973_47 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西北部湾经济区条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174423586e403ac
原文节选
第十二条（节选）　北部湾经济区应当优化开放结构，创新合作机制，提升合作层次，打造国际合作平台，扩大平台辐射能力。
适用语境与履行义务
-/
def check_2448ebc1a6ee_12 : Rule :=
  ⟨"北部湾经济区", "北部湾经济区", "", "优化开放结构，创新合作机制，提升合作层次，打造国际合作平台，扩大平台辐射能力", .duty⟩
theorem rule_2448ebc1a6ee_12 (e : Evidence) :
    review check_2448ebc1a6ee_12 e = outcome check_2448ebc1a6ee_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_2448ebc1a6ee_12.context = .yes ∧ e.party check_2448ebc1a6ee_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2448ebc1a6ee_12.action = .yes ∧ qualification check_2448ebc1a6ee_12 e = .yes :=
  review_iff check_2448ebc1a6ee_12 e
example : tests check_2448ebc1a6ee_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西北部湾经济区条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174423586e403ac
原文节选
第十五条（节选）　北部湾经济区应当依据区域总体功能定位和资源环境承载能力，确定开发重点。
适用语境与履行义务
-/
def check_2448ebc1a6ee_15 : Rule :=
  ⟨"北部湾经济区", "北部湾经济区", "", "依据区域总体功能定位和资源环境承载能力，确定开发重点", .duty⟩
theorem rule_2448ebc1a6ee_15 (e : Evidence) :
    review check_2448ebc1a6ee_15 e = outcome check_2448ebc1a6ee_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_2448ebc1a6ee_15.context = .yes ∧ e.party check_2448ebc1a6ee_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2448ebc1a6ee_15.action = .yes ∧ qualification check_2448ebc1a6ee_15 e = .yes :=
  review_iff check_2448ebc1a6ee_15 e
example : tests check_2448ebc1a6ee_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西北部湾经济区条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174423586e403ac
原文节选
第二十一条（节选）　自治区人民政府及其有关部门和北部湾经济区各设区的市人民政府应当健全与海关、海事、税务、邮政、金融监管等中央驻桂单位的沟通协调机制，主动研究提出推进投资开放、贸易便利和金融创新等方面的改革创新措施，争取国家有关部门支持在北部湾经济区先行先试。
适用语境与履行义务
-/
def check_2448ebc1a6ee_21 : Rule :=
  ⟨"自治区人民政府及其有关部门和北部湾经济区各设区的市人民政府", "自治区人民政府及其有关部门和北部湾经济区各设区的市人民政府", "", "健全与海关、海事、税务、邮政、金融监管等中央驻桂单位的沟通协调机制，主动研究提出推进投资开放、贸易便利和金融创新等方面的改革创新措施，争取国家有关部门支持在北部湾经济区先行先试", .duty⟩
theorem rule_2448ebc1a6ee_21 (e : Evidence) :
    review check_2448ebc1a6ee_21 e = outcome check_2448ebc1a6ee_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_2448ebc1a6ee_21.context = .yes ∧ e.party check_2448ebc1a6ee_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2448ebc1a6ee_21.action = .yes ∧ qualification check_2448ebc1a6ee_21 e = .yes :=
  review_iff check_2448ebc1a6ee_21 e
example : tests check_2448ebc1a6ee_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西北部湾经济区条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174423586e403ac
原文节选
第二十六条（节选）　北部湾经济区应当推行一窗受理、一网通办、容缺受理等行政审批制度改革，建立健全以信用监管为核心，与负面清单管理方式相适应的事中事后监管为主的动态监管体制机制。
适用语境与履行义务
-/
def check_2448ebc1a6ee_26 : Rule :=
  ⟨"北部湾经济区", "北部湾经济区", "", "推行一窗受理、一网通办、容缺受理等行政审批制度改革，建立健全以信用监管为核心，与负面清单管理方式相适应的事中事后监管为主的动态监管体制机制", .duty⟩
theorem rule_2448ebc1a6ee_26 (e : Evidence) :
    review check_2448ebc1a6ee_26 e = outcome check_2448ebc1a6ee_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_2448ebc1a6ee_26.context = .yes ∧ e.party check_2448ebc1a6ee_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2448ebc1a6ee_26.action = .yes ∧ qualification check_2448ebc1a6ee_26 e = .yes :=
  review_iff check_2448ebc1a6ee_26 e
example : tests check_2448ebc1a6ee_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西北部湾经济区条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174423586e403ac
原文节选
第二十七条（节选）　北部湾经济区应当不断创新与东盟国家园区合作新模式，积极推进与国内其他省区市、港澳台地区和大型企业共建跨区域园区。
适用语境与履行义务
-/
def check_2448ebc1a6ee_27 : Rule :=
  ⟨"北部湾经济区", "北部湾经济区", "", "不断创新与东盟国家园区合作新模式，积极推进与国内其他省区市、港澳台地区和大型企业共建跨区域园区", .duty⟩
theorem rule_2448ebc1a6ee_27 (e : Evidence) :
    review check_2448ebc1a6ee_27 e = outcome check_2448ebc1a6ee_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_2448ebc1a6ee_27.context = .yes ∧ e.party check_2448ebc1a6ee_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2448ebc1a6ee_27.action = .yes ∧ qualification check_2448ebc1a6ee_27 e = .yes :=
  review_iff check_2448ebc1a6ee_27 e
example : tests check_2448ebc1a6ee_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西北部湾经济区条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174423586e403ac
原文节选
第二十八条（节选）　北部湾经济区应当创新口岸管理体制，全面整合口岸功能，优化口岸通关环境，实行口岸信息共享，统筹北部湾经济区内各通关口岸实现联动。
适用语境与履行义务
-/
def check_2448ebc1a6ee_28 : Rule :=
  ⟨"北部湾经济区", "北部湾经济区", "", "创新口岸管理体制，全面整合口岸功能，优化口岸通关环境，实行口岸信息共享，统筹北部湾经济区内各通关口岸实现联动", .duty⟩
theorem rule_2448ebc1a6ee_28 (e : Evidence) :
    review check_2448ebc1a6ee_28 e = outcome check_2448ebc1a6ee_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_2448ebc1a6ee_28.context = .yes ∧ e.party check_2448ebc1a6ee_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2448ebc1a6ee_28.action = .yes ∧ qualification check_2448ebc1a6ee_28 e = .yes :=
  review_iff check_2448ebc1a6ee_28 e
example : tests check_2448ebc1a6ee_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西北部湾经济区条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174423586e403ac
原文节选
第二十九条（节选）　北部湾经济区应当按照风险可控、服务实体经济的原则，深化金融体制机制改革，稳步开展扩大人民币跨境使用、促进投融资业务发展等试点工作。
适用语境与履行义务
-/
def check_2448ebc1a6ee_29 : Rule :=
  ⟨"北部湾经济区", "北部湾经济区", "", "按照风险可控、服务实体经济的原则，深化金融体制机制改革，稳步开展扩大人民币跨境使用、促进投融资业务发展等试点工作", .duty⟩
theorem rule_2448ebc1a6ee_29 (e : Evidence) :
    review check_2448ebc1a6ee_29 e = outcome check_2448ebc1a6ee_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_2448ebc1a6ee_29.context = .yes ∧ e.party check_2448ebc1a6ee_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2448ebc1a6ee_29.action = .yes ∧ qualification check_2448ebc1a6ee_29 e = .yes :=
  review_iff check_2448ebc1a6ee_29 e
example : tests check_2448ebc1a6ee_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西北部湾经济区条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174423586e403ac
原文节选
第四十四条（节选）　自治区人民政府有关部门财政预算安排的专项资金应当重点支持北部湾经济区开放开发。
适用语境与履行义务
-/
def check_2448ebc1a6ee_44 : Rule :=
  ⟨"自治区人民政府有关部门财政预算安排的专项资金", "自治区人民政府有关部门财政预算安排的专项资金", "", "重点支持北部湾经济区开放开发", .duty⟩
theorem rule_2448ebc1a6ee_44 (e : Evidence) :
    review check_2448ebc1a6ee_44 e = outcome check_2448ebc1a6ee_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_2448ebc1a6ee_44.context = .yes ∧ e.party check_2448ebc1a6ee_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2448ebc1a6ee_44.action = .yes ∧ qualification check_2448ebc1a6ee_44 e = .yes :=
  review_iff check_2448ebc1a6ee_44 e
example : tests check_2448ebc1a6ee_44 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西北部湾经济区条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174423586e403ac
原文节选
第四十七条（节选）　北部湾经济区应当充分盘活利用产业园区存量土地。
适用语境与履行义务
-/
def check_2448ebc1a6ee_47 : Rule :=
  ⟨"北部湾经济区", "北部湾经济区", "", "充分盘活利用产业园区存量土地", .duty⟩
theorem rule_2448ebc1a6ee_47 (e : Evidence) :
    review check_2448ebc1a6ee_47 e = outcome check_2448ebc1a6ee_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_2448ebc1a6ee_47.context = .yes ∧ e.party check_2448ebc1a6ee_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2448ebc1a6ee_47.action = .yes ∧ qualification check_2448ebc1a6ee_47 e = .yes :=
  review_iff check_2448ebc1a6ee_47 e
example : tests check_2448ebc1a6ee_47 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西北部湾经济区条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174423586e403ac
原文节选
第四十八条（节选）　自治区北部湾经济区规划建设管理机构和有关部门，可以自行或者委托第三方开展开放开发、体制机制创新以及先行先试政策实施情况和风险防范等方面的评估，为进一步完善扩大开放领域、改革试点任务和制度创新等方面的措施提供政策建议。
适用语境与选择办理
-/
def check_2448ebc1a6ee_48 : Rule :=
  ⟨"自治区北部湾经济区规划建设管理机构和有关部门", "自治区北部湾经济区规划建设管理机构和有关部门", "", "自行或者委托第三方开展开放开发、体制机制创新以及先行先试政策实施情况和风险防范等方面的评估，为进一步完善扩大开放领域、改革试点任务和制度创新等方面的措施提供政策建议", .choice⟩
theorem rule_2448ebc1a6ee_48 (e : Evidence) :
    review check_2448ebc1a6ee_48 e = outcome check_2448ebc1a6ee_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_2448ebc1a6ee_48.context = .yes ∧ e.party check_2448ebc1a6ee_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2448ebc1a6ee_48.action = .yes ∧ qualification check_2448ebc1a6ee_48 e = .yes :=
  review_iff check_2448ebc1a6ee_48 e
example : tests check_2448ebc1a6ee_48 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4f69623fc
原文节选
第十二条（节选）　在专业技术职务评审中，专利应当作为其发明人、设计人申报和评定相近序列专业技术职务的依据。
适用语境与履行义务
-/
def check_eff5ff5e8164_12 : Rule :=
  ⟨"在专业技术职务评审中", "专利", "", "作为其发明人、设计人申报和评定相近序列专业技术职务的依据", .duty⟩
theorem rule_eff5ff5e8164_12 (e : Evidence) :
    review check_eff5ff5e8164_12 e = outcome check_eff5ff5e8164_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_eff5ff5e8164_12.context = .yes ∧ e.party check_eff5ff5e8164_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_eff5ff5e8164_12.action = .yes ∧ qualification check_eff5ff5e8164_12 e = .yes :=
  review_iff check_eff5ff5e8164_12 e
example : tests check_eff5ff5e8164_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区个体工商户条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0b0064c4c4b
原文节选
第八条（节选）　个体工商户从业人员有权申报并依法取得相应的专业技术任职资格。
适用语境与行使权利
-/
def check_7dfbe8463b86_8 : Rule :=
  ⟨"个体工商户从业人员", "个体工商户从业人员", "", "申报并依法取得相应的专业技术任职资格", .right⟩
theorem rule_7dfbe8463b86_8 (e : Evidence) :
    review check_7dfbe8463b86_8 e = outcome check_7dfbe8463b86_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_7dfbe8463b86_8.context = .yes ∧ e.party check_7dfbe8463b86_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7dfbe8463b86_8.action = .yes ∧ qualification check_7dfbe8463b86_8 e = .yes :=
  review_iff check_7dfbe8463b86_8 e
example : tests check_7dfbe8463b86_8 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《广西壮族自治区中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301910be0e5067621
原文节选
第六条（节选）　自治区人民政府统计部门应当会同同级工业和信息化主管部门完善中小企业统计监测制度。
适用语境与履行义务
-/
def check_1d5c2d7c2c8b_6 : Rule :=
  ⟨"自治区人民政府统计部门", "自治区人民政府统计部门", "", "会同同级工业和信息化主管部门完善中小企业统计监测制度", .duty⟩
theorem rule_1d5c2d7c2c8b_6 (e : Evidence) :
    review check_1d5c2d7c2c8b_6 e = outcome check_1d5c2d7c2c8b_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_1d5c2d7c2c8b_6.context = .yes ∧ e.party check_1d5c2d7c2c8b_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1d5c2d7c2c8b_6.action = .yes ∧ qualification check_1d5c2d7c2c8b_6 e = .yes :=
  review_iff check_1d5c2d7c2c8b_6 e
example : tests check_1d5c2d7c2c8b_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301910be0e5067621
原文节选
第八条（节选）　中小企业依法享有平等进入、自主经营的权利，其合法权益受法律保护，任何单位和个人不得侵犯。
适用语境与禁止行为
-/
def check_1d5c2d7c2c8b_8 : Rule :=
  ⟨"中小企业依法享有平等进入、自主经营的权利，其合法权益受法律保护", "任何单位和个人", "", "侵犯", .ban⟩
theorem rule_1d5c2d7c2c8b_8 (e : Evidence) :
    review check_1d5c2d7c2c8b_8 e = outcome check_1d5c2d7c2c8b_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_1d5c2d7c2c8b_8.context = .yes ∧ e.party check_1d5c2d7c2c8b_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1d5c2d7c2c8b_8.action = .yes ∧ qualification check_1d5c2d7c2c8b_8 e = .yes :=
  review_iff check_1d5c2d7c2c8b_8 e
example : tests check_1d5c2d7c2c8b_8 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广西壮族自治区中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301910be0e5067621
原文节选
第四十六条（节选）　中小企业及其出资人的合法财产和权益受法律保护，任何单位和个人不得违法改变企业的产权关系。
适用语境与禁止行为
-/
def check_1d5c2d7c2c8b_46 : Rule :=
  ⟨"中小企业及其出资人的合法财产和权益受法律保护", "任何单位和个人", "", "违法改变企业的产权关系", .ban⟩
theorem rule_1d5c2d7c2c8b_46 (e : Evidence) :
    review check_1d5c2d7c2c8b_46 e = outcome check_1d5c2d7c2c8b_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_1d5c2d7c2c8b_46.context = .yes ∧ e.party check_1d5c2d7c2c8b_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1d5c2d7c2c8b_46.action = .yes ∧ qualification check_1d5c2d7c2c8b_46 e = .yes :=
  review_iff check_1d5c2d7c2c8b_46 e
example : tests check_1d5c2d7c2c8b_46 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广西壮族自治区乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f0182106ea352275c
原文节选
第十四条（节选）　乡、民族乡、镇人民代表大会会议举行十日前，乡、民族乡、镇的上一次人民代表大会主席团应当将开会日期和建议会议议程通知代表。
适用语境与履行义务
-/
def check_d4a1151fe19d_14 : Rule :=
  ⟨"乡、民族乡、镇人民代表大会会议举行十日前", "乡、民族乡、镇的上一次人民代表大会主席团", "", "将开会日期和建议会议议程通知代表", .duty⟩
theorem rule_d4a1151fe19d_14 (e : Evidence) :
    review check_d4a1151fe19d_14 e = outcome check_d4a1151fe19d_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_d4a1151fe19d_14.context = .yes ∧ e.party check_d4a1151fe19d_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d4a1151fe19d_14.action = .yes ∧ qualification check_d4a1151fe19d_14 e = .yes :=
  review_iff check_d4a1151fe19d_14 e
example : tests check_d4a1151fe19d_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f0182106ea352275c
原文节选
第二十三条（节选）　如果需要变动，本人应当向本级人民代表大会提出辞职。
适用语境与履行义务
-/
def check_d4a1151fe19d_23 : Rule :=
  ⟨"如果需要变动", "本人", "", "向本级人民代表大会提出辞职", .duty⟩
theorem rule_d4a1151fe19d_23 (e : Evidence) :
    review check_d4a1151fe19d_23 e = outcome check_d4a1151fe19d_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_d4a1151fe19d_23.context = .yes ∧ e.party check_d4a1151fe19d_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d4a1151fe19d_23.action = .yes ∧ qualification check_d4a1151fe19d_23 e = .yes :=
  review_iff check_d4a1151fe19d_23 e
example : tests check_d4a1151fe19d_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f0182106ea352275c
原文节选
第三十二条（节选）　主席团年度工作计划应当明确开展相关活动的时间和次数，并报县级人民代表大会常务委员会备案。
适用语境与履行义务
-/
def check_d4a1151fe19d_32 : Rule :=
  ⟨"主席团年度工作计划", "主席团年度工作计划", "", "明确开展相关活动的时间和次数，并报县级人民代表大会常务委员会备案", .duty⟩
theorem rule_d4a1151fe19d_32 (e : Evidence) :
    review check_d4a1151fe19d_32 e = outcome check_d4a1151fe19d_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_d4a1151fe19d_32.context = .yes ∧ e.party check_d4a1151fe19d_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d4a1151fe19d_32.action = .yes ∧ qualification check_d4a1151fe19d_32 e = .yes :=
  review_iff check_d4a1151fe19d_32 e
example : tests check_d4a1151fe19d_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f0182106ea352275c
原文节选
第三十三条（节选）　县级人民政府财政部门在代为编制乡、民族乡、镇本级预算草案、本级预算调整方案和本级决算草案时，应当征求乡、民族乡、镇人民代表大会主席团的意见，并对主席团提出的意见及时反馈处理情况。
适用语境与履行义务
-/
def check_d4a1151fe19d_33 : Rule :=
  ⟨"县级人民政府财政部门在代为编制乡、民族乡、镇本级预算草案、本级预算调整方案和本级决算草案时", "县级人民政府财政部门在代为编制乡、民族乡、镇本级预算草案、本级预算调整方案和本级决算草案时", "", "征求乡、民族乡、镇人民代表大会主席团的意见，并对主席团提出的意见及时反馈处理情况", .duty⟩
theorem rule_d4a1151fe19d_33 (e : Evidence) :
    review check_d4a1151fe19d_33 e = outcome check_d4a1151fe19d_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_d4a1151fe19d_33.context = .yes ∧ e.party check_d4a1151fe19d_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d4a1151fe19d_33.action = .yes ∧ qualification check_d4a1151fe19d_33 e = .yes :=
  review_iff check_d4a1151fe19d_33 e
example : tests check_d4a1151fe19d_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f0182106ea352275c
原文节选
第四十一条（节选）　乡、民族乡、镇人民代表大会代表应当宣传法律和政策，宣传上级人民代表大会及其常务委员会和本级人民代表大会的决议、决定，协助本级人民政府推行工作。
适用语境与履行义务
-/
def check_d4a1151fe19d_41 : Rule :=
  ⟨"乡、民族乡、镇人民代表大会代表", "乡、民族乡、镇人民代表大会代表", "", "宣传法律和政策，宣传上级人民代表大会及其常务委员会和本级人民代表大会的决议、决定，协助本级人民政府推行工作", .duty⟩
theorem rule_d4a1151fe19d_41 (e : Evidence) :
    review check_d4a1151fe19d_41 e = outcome check_d4a1151fe19d_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_d4a1151fe19d_41.context = .yes ∧ e.party check_d4a1151fe19d_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d4a1151fe19d_41.action = .yes ∧ qualification check_d4a1151fe19d_41 e = .yes :=
  review_iff check_d4a1151fe19d_41 e
example : tests check_d4a1151fe19d_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f0182106ea352275c
原文节选
第四十二条（节选）　乡、民族乡、镇人民代表大会代表应当与原选区选民和人民群众保持密切联系，走访选民，听取和反映他们的意见和要求，向原选区选民报告履职情况，充分发挥在发展全过程人民民主中的作用。
适用语境与履行义务
-/
def check_d4a1151fe19d_42 : Rule :=
  ⟨"乡、民族乡、镇人民代表大会代表", "乡、民族乡、镇人民代表大会代表", "", "与原选区选民和人民群众保持密切联系，走访选民，听取和反映他们的意见和要求，向原选区选民报告履职情况，充分发挥在发展全过程人民民主中的作用", .duty⟩
theorem rule_d4a1151fe19d_42 (e : Evidence) :
    review check_d4a1151fe19d_42 e = outcome check_d4a1151fe19d_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_d4a1151fe19d_42.context = .yes ∧ e.party check_d4a1151fe19d_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d4a1151fe19d_42.action = .yes ∧ qualification check_d4a1151fe19d_42 e = .yes :=
  review_iff check_d4a1151fe19d_42 e
example : tests check_d4a1151fe19d_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f0182106ea352275c
原文节选
第四十九条（节选）　选民有权依法罢免自己选出的代表。
限定方式与行使权利
-/
def check_d4a1151fe19d_49 : Rule :=
  ⟨"选民", "选民", "依法", "罢免自己选出的代表", .right⟩
theorem rule_d4a1151fe19d_49 (e : Evidence) :
    review check_d4a1151fe19d_49 e = outcome check_d4a1151fe19d_49.mode true ↔ e.sameEvent = true ∧
    e.applies check_d4a1151fe19d_49.context = .yes ∧ e.party check_d4a1151fe19d_49.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d4a1151fe19d_49.action = .yes ∧ qualification check_d4a1151fe19d_49 e = .yes :=
  review_iff check_d4a1151fe19d_49 e
example : tests check_d4a1151fe19d_49 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .unusedRight, .pending] := by rfl

/- 《广西壮族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180bad7482129d3
原文节选
第四条（节选）　自治区、设区的市、县（市、区）、乡镇应当建立并落实乡村振兴工作第一责任人制度。
适用语境与履行义务
-/
def check_0abd633ae6c7_4 : Rule :=
  ⟨"自治区、设区的市、县（市、区）、乡镇", "自治区、设区的市、县（市、区）、乡镇", "", "建立并落实乡村振兴工作第一责任人制度", .duty⟩
theorem rule_0abd633ae6c7_4 (e : Evidence) :
    review check_0abd633ae6c7_4 e = outcome check_0abd633ae6c7_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_0abd633ae6c7_4.context = .yes ∧ e.party check_0abd633ae6c7_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0abd633ae6c7_4.action = .yes ∧ qualification check_0abd633ae6c7_4 e = .yes :=
  review_iff check_0abd633ae6c7_4 e
example : tests check_0abd633ae6c7_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180bad7482129d3
原文节选
第二十条（节选）　县级以上人民政府应当强化项目带动，加强农业产业基地、产业园区、示范区等平台建设，引导项目向基地、园区集中，推进优势特色农业产业集聚集群发展，提高优质农产品供给能力。
适用语境与履行义务
-/
def check_0abd633ae6c7_20 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "强化项目带动，加强农业产业基地、产业园区、示范区等平台建设，引导项目向基地、园区集中，推进优势特色农业产业集聚集群发展，提高优质农产品供给能力", .duty⟩
theorem rule_0abd633ae6c7_20 (e : Evidence) :
    review check_0abd633ae6c7_20 e = outcome check_0abd633ae6c7_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_0abd633ae6c7_20.context = .yes ∧ e.party check_0abd633ae6c7_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0abd633ae6c7_20.action = .yes ∧ qualification check_0abd633ae6c7_20 e = .yes :=
  review_iff check_0abd633ae6c7_20 e
example : tests check_0abd633ae6c7_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180bad7482129d3
原文节选
第七十八条（节选）　依法征收集体土地的，可以在符合规划用地条件下预留被征地面积一定比例的土地，作为被征地集体经济组织建设用地，发展二三产业。
适用语境与选择办理
-/
def check_0abd633ae6c7_78 : Rule :=
  ⟨"依法征收集体土地的", "依法征收集体土地的", "", "在符合规划用地条件下预留被征地面积一定比例的土地，作为被征地集体经济组织建设用地，发展二三产业", .choice⟩
theorem rule_0abd633ae6c7_78 (e : Evidence) :
    review check_0abd633ae6c7_78 e = outcome check_0abd633ae6c7_78.mode true ↔ e.sameEvent = true ∧
    e.applies check_0abd633ae6c7_78.context = .yes ∧ e.party check_0abd633ae6c7_78.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0abd633ae6c7_78.action = .yes ∧ qualification check_0abd633ae6c7_78 e = .yes :=
  review_iff check_0abd633ae6c7_78 e
example : tests check_0abd633ae6c7_78 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区乡村规划建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c13af11f2dcb
原文节选
第三十五条（节选）　地处自然灾害易发地区、高陡边坡下方和环境敏感区的乡村，县级人民政府应当在乡村规划、建设和管理中加强灾害评估和环境影响评价，制定和采取防灾减灾措施，保护人民群众生命财产安全，保护生态和环境资源。
适用语境与履行义务
-/
def check_0506156c8070_35 : Rule :=
  ⟨"地处自然灾害易发地区、高陡边坡下方和环境敏感区的乡村", "县级人民政府", "", "在乡村规划、建设和管理中加强灾害评估和环境影响评价，制定和采取防灾减灾措施，保护人民群众生命财产安全，保护生态和环境资源", .duty⟩
theorem rule_0506156c8070_35 (e : Evidence) :
    review check_0506156c8070_35 e = outcome check_0506156c8070_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_0506156c8070_35.context = .yes ∧ e.party check_0506156c8070_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0506156c8070_35.action = .yes ∧ qualification check_0506156c8070_35 e = .yes :=
  review_iff check_0506156c8070_35 e
example : tests check_0506156c8070_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区乡村规划建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c13af11f2dcb
原文节选
第三十七条（节选）　传统建筑和历史环境要素丰富的村庄，乡（镇）人民政府应当组织编制保护专项规划并组织实施，划定核心保护区和建设控制地带，制定保护措施。
适用语境与履行义务
-/
def check_0506156c8070_37 : Rule :=
  ⟨"传统建筑和历史环境要素丰富的村庄", "乡（镇）人民政府", "", "组织编制保护专项规划并组织实施，划定核心保护区和建设控制地带，制定保护措施", .duty⟩
theorem rule_0506156c8070_37 (e : Evidence) :
    review check_0506156c8070_37 e = outcome check_0506156c8070_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_0506156c8070_37.context = .yes ∧ e.party check_0506156c8070_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0506156c8070_37.action = .yes ∧ qualification check_0506156c8070_37 e = .yes :=
  review_iff check_0506156c8070_37 e
example : tests check_0506156c8070_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区乡村规划建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c13af11f2dcb
原文节选
第四十三条（节选）　县级人民政府城乡规划、建设主管部门和乡（镇）人民政府应当建立和完善违反乡村规划建设管理法律法规行为的举报制度，并向社会公布电子邮箱和统一的举报电话。
适用语境与履行义务
-/
def check_0506156c8070_43 : Rule :=
  ⟨"县级人民政府城乡规划、建设主管部门和乡（镇）人民政府", "县级人民政府城乡规划、建设主管部门和乡（镇）人民政府", "", "建立和完善违反乡村规划建设管理法律法规行为的举报制度，并向社会公布电子邮箱和统一的举报电话", .duty⟩
theorem rule_0506156c8070_43 (e : Evidence) :
    review check_0506156c8070_43 e = outcome check_0506156c8070_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_0506156c8070_43.context = .yes ∧ e.party check_0506156c8070_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0506156c8070_43.action = .yes ∧ qualification check_0506156c8070_43 e = .yes :=
  review_iff check_0506156c8070_43 e
example : tests check_0506156c8070_43 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区乡村规划建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c13af11f2dcb
原文节选
第五十一条（节选）　村民住宅每户建筑面积不得超过四百五十平方米。
适用语境与禁止行为
-/
def check_0506156c8070_51 : Rule :=
  ⟨"村民住宅每户建筑面积", "村民住宅每户建筑面积", "", "超过四百五十平方米", .ban⟩
theorem rule_0506156c8070_51 (e : Evidence) :
    review check_0506156c8070_51 e = outcome check_0506156c8070_51.mode true ↔ e.sameEvent = true ∧
    e.applies check_0506156c8070_51.context = .yes ∧ e.party check_0506156c8070_51.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0506156c8070_51.action = .yes ∧ qualification check_0506156c8070_51 e = .yes :=
  review_iff check_0506156c8070_51 e
example : tests check_0506156c8070_51 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广西壮族自治区乡村规划建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c13af11f2dcb
原文节选
第五十三条（节选）　自治区人民政府建设主管部门应当制定全区不同地域的村民自建低层住宅的建设技术规范。
适用语境与履行义务
-/
def check_0506156c8070_53 : Rule :=
  ⟨"自治区人民政府建设主管部门", "自治区人民政府建设主管部门", "", "制定全区不同地域的村民自建低层住宅的建设技术规范", .duty⟩
theorem rule_0506156c8070_53 (e : Evidence) :
    review check_0506156c8070_53 e = outcome check_0506156c8070_53.mode true ↔ e.sameEvent = true ∧
    e.applies check_0506156c8070_53.context = .yes ∧ e.party check_0506156c8070_53.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0506156c8070_53.action = .yes ∧ qualification check_0506156c8070_53 e = .yes :=
  review_iff check_0506156c8070_53 e
example : tests check_0506156c8070_53 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0a819e24b44
原文节选
第十五条（节选）　市场监督管理部门的行政执法人员在实施监督检查时，应当有两人以上参加，并出示统一核发的行政执法证件，严格按照规定的程序执法。
适用语境与履行义务
-/
def check_b689571f0aea_15 : Rule :=
  ⟨"市场监督管理部门的行政执法人员在实施监督检查时", "市场监督管理部门的行政执法人员在实施监督检查时", "", "有两人以上参加，并出示统一核发的行政执法证件，严格按照规定的程序执法", .duty⟩
theorem rule_b689571f0aea_15 (e : Evidence) :
    review check_b689571f0aea_15 e = outcome check_b689571f0aea_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_b689571f0aea_15.context = .yes ∧ e.party check_b689571f0aea_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b689571f0aea_15.action = .yes ∧ qualification check_b689571f0aea_15 e = .yes :=
  review_iff check_b689571f0aea_15 e
example : tests check_b689571f0aea_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0a819e24b44
原文节选
第十七条（节选）　生产者应当对其生产的产品质量负责。
适用语境与履行义务
-/
def check_b689571f0aea_17 : Rule :=
  ⟨"生产者", "生产者", "", "对其生产的产品质量负责", .duty⟩
theorem rule_b689571f0aea_17 (e : Evidence) :
    review check_b689571f0aea_17 e = outcome check_b689571f0aea_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_b689571f0aea_17.context = .yes ∧ e.party check_b689571f0aea_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b689571f0aea_17.action = .yes ∧ qualification check_b689571f0aea_17 e = .yes :=
  review_iff check_b689571f0aea_17 e
example : tests check_b689571f0aea_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0a819e24b44
原文节选
第十九条（节选）　机械、设备、仪器仪表、家用电子电器，以及结构、性能复杂的耐用消费品，生产者、销售者应当在产品出厂、销售时附有安装、使用、维修和保养的中文使用说明书。
适用语境与履行义务
-/
def check_b689571f0aea_19 : Rule :=
  ⟨"机械、设备、仪器仪表、家用电子电器，以及结构、性能复杂的耐用消费品", "生产者、销售者", "", "在产品出厂、销售时附有安装、使用、维修和保养的中文使用说明书", .duty⟩
theorem rule_b689571f0aea_19 (e : Evidence) :
    review check_b689571f0aea_19 e = outcome check_b689571f0aea_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_b689571f0aea_19.context = .yes ∧ e.party check_b689571f0aea_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b689571f0aea_19.action = .yes ∧ qualification check_b689571f0aea_19 e = .yes :=
  review_iff check_b689571f0aea_19 e
example : tests check_b689571f0aea_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803bb874be56a4
原文节选
第四条（节选）　人力资源市场活动应当遵循合法、公平、自愿、诚信的原则。
适用语境与履行义务
-/
def check_9384ca51bc0b_4 : Rule :=
  ⟨"人力资源市场活动", "人力资源市场活动", "", "遵循合法、公平、自愿、诚信的原则", .duty⟩
theorem rule_9384ca51bc0b_4 (e : Evidence) :
    review check_9384ca51bc0b_4 e = outcome check_9384ca51bc0b_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_9384ca51bc0b_4.context = .yes ∧ e.party check_9384ca51bc0b_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9384ca51bc0b_4.action = .yes ∧ qualification check_9384ca51bc0b_4 e = .yes :=
  review_iff check_9384ca51bc0b_4 e
example : tests check_9384ca51bc0b_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803bb874be56a4
原文节选
第四十一条（节选）　自治区人民政府人力资源社会保障行政部门应当建立健全科学、全面的人力资源服务业统计调查制度，分析、预测市场供求变化，定期发布人力资源服务业行业发展报告，为求职、招聘提供服务，引导行业良性发展。
适用语境与履行义务
-/
def check_9384ca51bc0b_41 : Rule :=
  ⟨"自治区人民政府人力资源社会保障行政部门", "自治区人民政府人力资源社会保障行政部门", "", "建立健全科学、全面的人力资源服务业统计调查制度，分析、预测市场供求变化，定期发布人力资源服务业行业发展报告，为求职、招聘提供服务，引导行业良性发展", .duty⟩
theorem rule_9384ca51bc0b_41 (e : Evidence) :
    review check_9384ca51bc0b_41 e = outcome check_9384ca51bc0b_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_9384ca51bc0b_41.context = .yes ∧ e.party check_9384ca51bc0b_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9384ca51bc0b_41.action = .yes ∧ qualification check_9384ca51bc0b_41 e = .yes :=
  review_iff check_9384ca51bc0b_41 e
example : tests check_9384ca51bc0b_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803bb874be56a4
原文节选
第四十三条（节选）　县级以上人民政府应当建立健全人力资源市场监督管理体系，建立健全以“随机抽取检查对象、随机选派执法人员、抽查事项及查处结果及时向社会公开”为基本手段的监督管理机制，加强事中事后监督管理，营造公平竞争、健康有序的人力资源市场环境。
适用语境与履行义务
-/
def check_9384ca51bc0b_43 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "建立健全人力资源市场监督管理体系，建立健全以“随机抽取检查对象、随机选派执法人员、抽查事项及查处结果及时向社会公开”为基本手段的监督管理机制，加强事中事后监督管理，营造公平竞争、健康有序的人力资源市场环境", .duty⟩
theorem rule_9384ca51bc0b_43 (e : Evidence) :
    review check_9384ca51bc0b_43 e = outcome check_9384ca51bc0b_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_9384ca51bc0b_43.context = .yes ∧ e.party check_9384ca51bc0b_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9384ca51bc0b_43.action = .yes ∧ qualification check_9384ca51bc0b_43 e = .yes :=
  review_iff check_9384ca51bc0b_43 e
example : tests check_9384ca51bc0b_43 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201771a19ffdb2582
原文节选
第八条（节选）　代表应当坚持以人民为中心的发展思想，忠实代表人民的利益和意志，通过专题调研、视察、代表小组活动、进入代表联络站活动和座谈、走访等多种形式，深入实际，深入基层，了解本自治区行政区域内的重要情况和问题，听取原选举单位和人民群众的意见和要求，认真提出建议、批评和意见，做到民有所呼、我有所应，充分发挥代表作为党和国家联系人民群众的桥梁纽带作用。
适用语境与履行义务
-/
def check_0dc394c97bb9_8 : Rule :=
  ⟨"代表", "代表", "", "坚持以人民为中心的发展思想，忠实代表人民的利益和意志，通过专题调研、视察、代表小组活动、进入代表联络站活动和座谈、走访等多种形式，深入实际，深入基层，了解本自治区行政区域内的重要情况和问题，听取原选举单位和人民群众的意见和要求，认真提出建议、批评和意见，做到民有所呼、我有所应，充分发挥代表作为党和国家联系人民群众的桥梁纽带作用", .duty⟩
theorem rule_0dc394c97bb9_8 (e : Evidence) :
    review check_0dc394c97bb9_8 e = outcome check_0dc394c97bb9_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_0dc394c97bb9_8.context = .yes ∧ e.party check_0dc394c97bb9_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0dc394c97bb9_8.action = .yes ∧ qualification check_0dc394c97bb9_8 e = .yes :=
  review_iff check_0dc394c97bb9_8 e
example : tests check_0dc394c97bb9_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201771a19ffdb2582
原文节选
第十条（节选）　代表建议、批评和意见应当坚持实事求是，坚持问题导向，一事一议，明确具体，注重反映实际情况和问题，做到有情况、有分析，提出改进工作、完善政策的具体意见以及解决问题的可行性措施。
适用语境与履行义务
-/
def check_0dc394c97bb9_10 : Rule :=
  ⟨"代表建议、批评和意见", "代表建议、批评和意见", "", "坚持实事求是，坚持问题导向，一事一议，明确具体，注重反映实际情况和问题，做到有情况、有分析，提出改进工作、完善政策的具体意见以及解决问题的可行性措施", .duty⟩
theorem rule_0dc394c97bb9_10 (e : Evidence) :
    review check_0dc394c97bb9_10 e = outcome check_0dc394c97bb9_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_0dc394c97bb9_10.context = .yes ∧ e.party check_0dc394c97bb9_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0dc394c97bb9_10.action = .yes ∧ qualification check_0dc394c97bb9_10 e = .yes :=
  review_iff check_0dc394c97bb9_10 e
example : tests check_0dc394c97bb9_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201771a19ffdb2582
原文节选
第十三条（节选）　代表提出建议、批评和意见应当按照规定的格式书写，并亲笔签名。
适用语境与履行义务
-/
def check_0dc394c97bb9_13 : Rule :=
  ⟨"代表提出建议、批评和意见", "代表提出建议、批评和意见", "", "按照规定的格式书写，并亲笔签名", .duty⟩
theorem rule_0dc394c97bb9_13 (e : Evidence) :
    review check_0dc394c97bb9_13 e = outcome check_0dc394c97bb9_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_0dc394c97bb9_13.context = .yes ∧ e.party check_0dc394c97bb9_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0dc394c97bb9_13.action = .yes ∧ qualification check_0dc394c97bb9_13 e = .yes :=
  review_iff check_0dc394c97bb9_13 e
example : tests check_0dc394c97bb9_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201771a19ffdb2582
原文节选
第十八条（节选）　自治区人民政府办公厅、自治区监察委员会、自治区高级人民法院、自治区人民检察院应当将交办工作具体安排抄送自治区人民代表大会常务委员会办公厅。
适用语境与履行义务
-/
def check_0dc394c97bb9_18 : Rule :=
  ⟨"自治区人民政府办公厅、自治区监察委员会、自治区高级人民法院、自治区人民检察院", "自治区人民政府办公厅、自治区监察委员会、自治区高级人民法院、自治区人民检察院", "", "将交办工作具体安排抄送自治区人民代表大会常务委员会办公厅", .duty⟩
theorem rule_0dc394c97bb9_18 (e : Evidence) :
    review check_0dc394c97bb9_18 e = outcome check_0dc394c97bb9_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_0dc394c97bb9_18.context = .yes ∧ e.party check_0dc394c97bb9_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0dc394c97bb9_18.action = .yes ∧ qualification check_0dc394c97bb9_18 e = .yes :=
  review_iff check_0dc394c97bb9_18 e
example : tests check_0dc394c97bb9_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201771a19ffdb2582
原文节选
第二十七条（节选）　承办单位研究办理代表建议、批评和意见过程中，应当加强与提出该建议、批评和意见代表的联系，通过走访、座谈、共同调研、电话、信函、网络视频等多种形式充分听取代表意见。
适用语境与履行义务
-/
def check_0dc394c97bb9_27 : Rule :=
  ⟨"承办单位研究办理代表建议、批评和意见过程中", "承办单位研究办理代表建议、批评和意见过程中", "", "加强与提出该建议、批评和意见代表的联系，通过走访、座谈、共同调研、电话、信函、网络视频等多种形式充分听取代表意见", .duty⟩
theorem rule_0dc394c97bb9_27 (e : Evidence) :
    review check_0dc394c97bb9_27 e = outcome check_0dc394c97bb9_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_0dc394c97bb9_27.context = .yes ∧ e.party check_0dc394c97bb9_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0dc394c97bb9_27.action = .yes ∧ qualification check_0dc394c97bb9_27 e = .yes :=
  review_iff check_0dc394c97bb9_27 e
example : tests check_0dc394c97bb9_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201771a19ffdb2582
原文节选
第四十四条（节选）　自治区人民代表大会各专门委员会根据分工联系的职责范围，每年可以选择一定数量的代表建议、批评和意见进行督办。
适用语境与选择办理
-/
def check_0dc394c97bb9_44 : Rule :=
  ⟨"自治区人民代表大会各专门委员会根据分工联系的职责范围", "每年", "", "选择一定数量的代表建议、批评和意见进行督办", .choice⟩
theorem rule_0dc394c97bb9_44 (e : Evidence) :
    review check_0dc394c97bb9_44 e = outcome check_0dc394c97bb9_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_0dc394c97bb9_44.context = .yes ∧ e.party check_0dc394c97bb9_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0dc394c97bb9_44.action = .yes ∧ qualification check_0dc394c97bb9_44 e = .yes :=
  review_iff check_0dc394c97bb9_44 e
example : tests check_0dc394c97bb9_44 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区人民代表大会代表视察办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec60e8d5b0d
原文节选
第三条（节选）　代表视察一般在原选举单位行政区域内进行，代表视察时，应当模范地遵纪守法，积极宣传宪法、法律、法规，密切联系群众，听取和反映人民群众的意见和要求，接受人民群众的监督。
适用语境与履行义务
-/
def check_617d30719cef_3 : Rule :=
  ⟨"代表视察一般在原选举单位行政区域内进行，代表视察时", "代表视察一般在原选举单位行政区域内进行，代表视察时", "", "模范地遵纪守法，积极宣传宪法、法律、法规，密切联系群众，听取和反映人民群众的意见和要求，接受人民群众的监督", .duty⟩
theorem rule_617d30719cef_3 (e : Evidence) :
    review check_617d30719cef_3 e = outcome check_617d30719cef_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_617d30719cef_3.context = .yes ∧ e.party check_617d30719cef_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_617d30719cef_3.action = .yes ∧ qualification check_617d30719cef_3 e = .yes :=
  review_iff check_617d30719cef_3 e
example : tests check_617d30719cef_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区人民代表大会代表视察办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec60e8d5b0d
原文节选
第六条（节选）　自治区人民代表大会常务委员会根据工作需要可以组织或者委托设区的市人民代表大会常务委员会组织部分代表进行专题视察。
适用语境与选择办理
-/
def check_617d30719cef_6 : Rule :=
  ⟨"自治区人民代表大会常务委员会根据工作需要", "自治区人民代表大会常务委员会根据工作需要", "", "组织或者委托设区的市人民代表大会常务委员会组织部分代表进行专题视察", .choice⟩
theorem rule_617d30719cef_6 (e : Evidence) :
    review check_617d30719cef_6 e = outcome check_617d30719cef_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_617d30719cef_6.context = .yes ∧ e.party check_617d30719cef_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_617d30719cef_6.action = .yes ∧ qualification check_617d30719cef_6 e = .yes :=
  review_iff check_617d30719cef_6 e
example : tests check_617d30719cef_6 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区人民代表大会代表视察办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec60e8d5b0d
原文节选
第十条（节选）　代表可以持代表证就地进行视察。
适用语境与选择办理
-/
def check_617d30719cef_10 : Rule :=
  ⟨"代表", "代表", "", "持代表证就地进行视察", .choice⟩
theorem rule_617d30719cef_10 (e : Evidence) :
    review check_617d30719cef_10 e = outcome check_617d30719cef_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_617d30719cef_10.context = .yes ∧ e.party check_617d30719cef_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_617d30719cef_10.action = .yes ∧ qualification check_617d30719cef_10 e = .yes :=
  review_iff check_617d30719cef_10 e
example : tests check_617d30719cef_10 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区人民代表大会代表视察办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec60e8d5b0d
原文节选
第十二条（节选）　代表参加自治区人民代表大会常务委员会统一组织的视察活动时，可以提出约见本级或者下级有关国家机关负责人。
适用语境与选择办理
-/
def check_617d30719cef_12 : Rule :=
  ⟨"代表参加自治区人民代表大会常务委员会统一组织的视察活动时", "代表参加自治区人民代表大会常务委员会统一组织的视察活动时", "", "提出约见本级或者下级有关国家机关负责人", .choice⟩
theorem rule_617d30719cef_12 (e : Evidence) :
    review check_617d30719cef_12 e = outcome check_617d30719cef_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_617d30719cef_12.context = .yes ∧ e.party check_617d30719cef_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_617d30719cef_12.action = .yes ∧ qualification check_617d30719cef_12 e = .yes :=
  review_iff check_617d30719cef_12 e
example : tests check_617d30719cef_12 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区人民代表大会代表视察办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec60e8d5b0d
原文节选
第十三条（节选）　自治区各级国家机关和有关单位在接待代表视察时，有关负责人应当如实汇报情况，认真听取代表的建议、批评和意见，回答代表提出的问题。
适用语境与履行义务
-/
def check_617d30719cef_13 : Rule :=
  ⟨"自治区各级国家机关和有关单位在接待代表视察时", "有关负责人", "", "如实汇报情况，认真听取代表的建议、批评和意见，回答代表提出的问题", .duty⟩
theorem rule_617d30719cef_13 (e : Evidence) :
    review check_617d30719cef_13 e = outcome check_617d30719cef_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_617d30719cef_13.context = .yes ∧ e.party check_617d30719cef_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_617d30719cef_13.action = .yes ∧ qualification check_617d30719cef_13 e = .yes :=
  review_iff check_617d30719cef_13 e
example : tests check_617d30719cef_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区人民代表大会代表议案工作规则》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3b17f33b2
原文节选
第三条（节选）　代表为提出议案开展的调查研究等活动，有关机关、组织应当给予支持。
适用语境与履行义务
-/
def check_e269e9779c04_3 : Rule :=
  ⟨"代表为提出议案开展的调查研究等活动", "有关机关、组织", "", "给予支持", .duty⟩
theorem rule_e269e9779c04_3 (e : Evidence) :
    review check_e269e9779c04_3 e = outcome check_e269e9779c04_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_e269e9779c04_3.context = .yes ∧ e.party check_e269e9779c04_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e269e9779c04_3.action = .yes ∧ qualification check_e269e9779c04_3 e = .yes :=
  review_iff check_e269e9779c04_3 e
example : tests check_e269e9779c04_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区人民代表大会代表议案工作规则》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3b17f33b2
原文节选
第八条（节选）　代表议案应当有案由、案据和方案。
适用语境与履行义务
-/
def check_e269e9779c04_8 : Rule :=
  ⟨"代表议案", "代表议案", "", "有案由、案据和方案", .duty⟩
theorem rule_e269e9779c04_8 (e : Evidence) :
    review check_e269e9779c04_8 e = outcome check_e269e9779c04_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_e269e9779c04_8.context = .yes ∧ e.party check_e269e9779c04_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e269e9779c04_8.action = .yes ∧ qualification check_e269e9779c04_8 e = .yes :=
  review_iff check_e269e9779c04_8 e
example : tests check_e269e9779c04_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区人民代表大会代表议案工作规则》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3b17f33b2
原文节选
第九条（节选）　代表议案应当一事一案，使用统一印制的代表议案专用纸。
适用语境与履行义务
-/
def check_e269e9779c04_9 : Rule :=
  ⟨"代表议案", "代表议案", "", "一事一案，使用统一印制的代表议案专用纸", .duty⟩
theorem rule_e269e9779c04_9 (e : Evidence) :
    review check_e269e9779c04_9 e = outcome check_e269e9779c04_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_e269e9779c04_9.context = .yes ∧ e.party check_e269e9779c04_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e269e9779c04_9.action = .yes ∧ qualification check_e269e9779c04_9 e = .yes :=
  review_iff check_e269e9779c04_9 e
example : tests check_e269e9779c04_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区人民代表大会代表议案工作规则》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3b17f33b2
原文节选
第十六条（节选）　经大会主席团审议通过的关于代表议案处理意见的报告，应当印发大会全体代表。
适用语境与履行义务
-/
def check_e269e9779c04_16 : Rule :=
  ⟨"经大会主席团审议通过的关于代表议案处理意见的报告", "经大会主席团审议通过的关于代表议案处理意见的报告", "", "印发大会全体代表", .duty⟩
theorem rule_e269e9779c04_16 (e : Evidence) :
    review check_e269e9779c04_16 e = outcome check_e269e9779c04_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_e269e9779c04_16.context = .yes ∧ e.party check_e269e9779c04_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e269e9779c04_16.action = .yes ∧ qualification check_e269e9779c04_16 e = .yes :=
  review_iff check_e269e9779c04_16 e
example : tests check_e269e9779c04_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区人民代表大会代表议案工作规则》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3b17f33b2
原文节选
第十七条（节选）　自治区人民代表大会可以就代表议案作出决议、决定。
适用语境与选择办理
-/
def check_e269e9779c04_17 : Rule :=
  ⟨"自治区人民代表大会", "自治区人民代表大会", "", "就代表议案作出决议、决定", .choice⟩
theorem rule_e269e9779c04_17 (e : Evidence) :
    review check_e269e9779c04_17 e = outcome check_e269e9779c04_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_e269e9779c04_17.context = .yes ∧ e.party check_e269e9779c04_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e269e9779c04_17.action = .yes ∧ qualification check_e269e9779c04_17 e = .yes :=
  review_iff check_e269e9779c04_17 e
example : tests check_e269e9779c04_17 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区人民代表大会代表议案工作规则》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3b17f33b2
原文节选
第二十五条（节选）　自治区人民代表大会常务委员会举行会议时，应当根据会议议程，邀请部分提案代表列席会议参与审议。
适用语境与履行义务
-/
def check_e269e9779c04_25 : Rule :=
  ⟨"自治区人民代表大会常务委员会举行会议时", "自治区人民代表大会常务委员会举行会议时", "", "根据会议议程，邀请部分提案代表列席会议参与审议", .duty⟩
theorem rule_e269e9779c04_25 (e : Evidence) :
    review check_e269e9779c04_25 e = outcome check_e269e9779c04_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_e269e9779c04_25.context = .yes ∧ e.party check_e269e9779c04_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e269e9779c04_25.action = .yes ∧ qualification check_e269e9779c04_25 e = .yes :=
  review_iff check_e269e9779c04_25 e
example : tests check_e269e9779c04_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181841e13a001842c20c817150c
原文节选
第七条（节选）　常委会可以根据主任会议的提名，通过特定问题调查委员会的主任委员、副主任委员和委员的人选。
适用语境与选择办理
-/
def check_5b669e38535e_7 : Rule :=
  ⟨"常委会", "常委会", "", "根据主任会议的提名，通过特定问题调查委员会的主任委员、副主任委员和委员的人选", .choice⟩
theorem rule_5b669e38535e_7 (e : Evidence) :
    review check_5b669e38535e_7 e = outcome check_5b669e38535e_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_5b669e38535e_7.context = .yes ∧ e.party check_5b669e38535e_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5b669e38535e_7.action = .yes ∧ qualification check_5b669e38535e_7 e = .yes :=
  review_iff check_5b669e38535e_7 e
example : tests check_5b669e38535e_7 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181841e13a001842c20c817150c
原文节选
第九条（节选）　向常委会提出辞职，辞职人员必须递交书面辞职请求。
适用语境与履行义务
-/
def check_5b669e38535e_9 : Rule :=
  ⟨"向常委会提出辞职", "辞职人员", "", "递交书面辞职请求", .duty⟩
theorem rule_5b669e38535e_9 (e : Evidence) :
    review check_5b669e38535e_9 e = outcome check_5b669e38535e_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_5b669e38535e_9.context = .yes ∧ e.party check_5b669e38535e_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5b669e38535e_9.action = .yes ∧ qualification check_5b669e38535e_9 e = .yes :=
  review_iff check_5b669e38535e_9 e
example : tests check_5b669e38535e_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181841e13a001842c20c817150c
原文节选
第十条（节选）　新一届自治区主席、副主席依法选举产生后，自治区主席应当在两个月内提请常委会任命自治区人民政府秘书长、厅长、委员会（办公室）主任。
适用语境与履行义务
-/
def check_5b669e38535e_10 : Rule :=
  ⟨"新一届自治区主席、副主席依法选举产生后", "自治区主席", "", "在两个月内提请常委会任命自治区人民政府秘书长、厅长、委员会（办公室）主任", .duty⟩
theorem rule_5b669e38535e_10 (e : Evidence) :
    review check_5b669e38535e_10 e = outcome check_5b669e38535e_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_5b669e38535e_10.context = .yes ∧ e.party check_5b669e38535e_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5b669e38535e_10.action = .yes ∧ qualification check_5b669e38535e_10 e = .yes :=
  review_iff check_5b669e38535e_10 e
example : tests check_5b669e38535e_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181841e13a001842c20c817150c
原文节选
第十五条（节选）　提请常委会审议的人事任免案，提请人应当书面向常委会提出，并报送相关材料。
适用语境与履行义务
-/
def check_5b669e38535e_15 : Rule :=
  ⟨"提请常委会审议的人事任免案", "提请人", "", "书面向常委会提出，并报送相关材料", .duty⟩
theorem rule_5b669e38535e_15 (e : Evidence) :
    review check_5b669e38535e_15 e = outcome check_5b669e38535e_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_5b669e38535e_15.context = .yes ∧ e.party check_5b669e38535e_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5b669e38535e_15.action = .yes ∧ qualification check_5b669e38535e_15 e = .yes :=
  review_iff check_5b669e38535e_15 e
example : tests check_5b669e38535e_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181841e13a001842c20c817150c
原文节选
第十七条（节选）　人事任免案的相关材料应当印发常委会组成人员。
适用语境与履行义务
-/
def check_5b669e38535e_17 : Rule :=
  ⟨"人事任免案的相关材料", "人事任免案的相关材料", "", "印发常委会组成人员", .duty⟩
theorem rule_5b669e38535e_17 (e : Evidence) :
    review check_5b669e38535e_17 e = outcome check_5b669e38535e_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_5b669e38535e_17.context = .yes ∧ e.party check_5b669e38535e_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5b669e38535e_17.action = .yes ∧ qualification check_5b669e38535e_17 e = .yes :=
  review_iff check_5b669e38535e_17 e
example : tests check_5b669e38535e_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181841e13a001842c20c817150c
原文节选
第十八条（节选）　常委会审议人事任免案时，有关机关应当派负责人员到会听取意见并回答询问。
适用语境与履行义务
-/
def check_5b669e38535e_18 : Rule :=
  ⟨"常委会审议人事任免案时", "有关机关", "", "派负责人员到会听取意见并回答询问", .duty⟩
theorem rule_5b669e38535e_18 (e : Evidence) :
    review check_5b669e38535e_18 e = outcome check_5b669e38535e_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_5b669e38535e_18.context = .yes ∧ e.party check_5b669e38535e_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5b669e38535e_18.action = .yes ∧ qualification check_5b669e38535e_18 e = .yes :=
  review_iff check_5b669e38535e_18 e
example : tests check_5b669e38535e_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181841e13a001842c20c817150c
原文节选
第二十条（节选）　常委会对本自治区国家机关工作人员进行决定任免、任免、批准任免、撤职、接受或者批准辞职、推选或者决定代理人选，采用逐人表决的方式进行，根据情况也可以合并表决。
适用语境与选择办理
-/
def check_5b669e38535e_20 : Rule :=
  ⟨"常委会对本自治区国家机关工作人员进行决定任免、任免、批准任免、撤职、接受或者批准辞职、推选或者决定代理人选，采用逐人表决的方式进行", "根据情况也", "", "合并表决", .choice⟩
theorem rule_5b669e38535e_20 (e : Evidence) :
    review check_5b669e38535e_20 e = outcome check_5b669e38535e_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_5b669e38535e_20.context = .yes ∧ e.party check_5b669e38535e_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5b669e38535e_20.action = .yes ∧ qualification check_5b669e38535e_20 e = .yes :=
  review_iff check_5b669e38535e_20 e
example : tests check_5b669e38535e_20 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区人民代表大会常务委员会联系自治区人民代表大会代表办法》
https://flk.npc.gov.cn/detail?id=ff808181841e0f0401842c1d003b14fb
原文节选
第三条（节选）　常委会应当采取多种方式同代表保持密切联系，加强代表履职学习培训，提高代表履职能力，扩大代表对常委会各项工作的参与，发挥代表密切联系人民群众的桥梁和纽带作用。
适用语境与履行义务
-/
def check_254c8ffc1a27_3 : Rule :=
  ⟨"常委会", "常委会", "", "采取多种方式同代表保持密切联系，加强代表履职学习培训，提高代表履职能力，扩大代表对常委会各项工作的参与，发挥代表密切联系人民群众的桥梁和纽带作用", .duty⟩
theorem rule_254c8ffc1a27_3 (e : Evidence) :
    review check_254c8ffc1a27_3 e = outcome check_254c8ffc1a27_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_254c8ffc1a27_3.context = .yes ∧ e.party check_254c8ffc1a27_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_254c8ffc1a27_3.action = .yes ∧ qualification check_254c8ffc1a27_3 e = .yes :=
  review_iff check_254c8ffc1a27_3 e
example : tests check_254c8ffc1a27_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区人民代表大会常务委员会联系自治区人民代表大会代表办法》
https://flk.npc.gov.cn/detail?id=ff808181841e0f0401842c1d003b14fb
原文节选
第六条（节选）　常委会举行会议时，应当结合常委会会议议程，邀请以下代表列席，并在会前将会议议题以及相关材料发给列席会议的代表。
适用语境与履行义务
-/
def check_254c8ffc1a27_6 : Rule :=
  ⟨"常委会举行会议时", "常委会举行会议时", "", "结合常委会会议议程，邀请以下代表列席，并在会前将会议议题以及相关材料发给列席会议的代表", .duty⟩
theorem rule_254c8ffc1a27_6 (e : Evidence) :
    review check_254c8ffc1a27_6 e = outcome check_254c8ffc1a27_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_254c8ffc1a27_6.context = .yes ∧ e.party check_254c8ffc1a27_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_254c8ffc1a27_6.action = .yes ∧ qualification check_254c8ffc1a27_6 e = .yes :=
  review_iff check_254c8ffc1a27_6 e
example : tests check_254c8ffc1a27_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区人民代表大会常务委员会联系自治区人民代表大会代表办法》
https://flk.npc.gov.cn/detail?id=ff808181841e0f0401842c1d003b14fb
原文节选
第八条（节选）　常委会听取和审议专项工作报告，组织执法检查、视察、专题调研等活动时，应当邀请相关领域或者具有相关专业知识代表参加。
适用语境与履行义务
-/
def check_254c8ffc1a27_8 : Rule :=
  ⟨"常委会听取和审议专项工作报告，组织执法检查、视察、专题调研等活动时", "常委会听取和审议专项工作报告，组织执法检查、视察、专题调研等活动时", "", "邀请相关领域或者具有相关专业知识代表参加", .duty⟩
theorem rule_254c8ffc1a27_8 (e : Evidence) :
    review check_254c8ffc1a27_8 e = outcome check_254c8ffc1a27_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_254c8ffc1a27_8.context = .yes ∧ e.party check_254c8ffc1a27_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_254c8ffc1a27_8.action = .yes ∧ qualification check_254c8ffc1a27_8 e = .yes :=
  review_iff check_254c8ffc1a27_8 e
example : tests check_254c8ffc1a27_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区人民代表大会常务委员会联系自治区人民代表大会代表办法》
https://flk.npc.gov.cn/detail?id=ff808181841e0f0401842c1d003b14fb
原文节选
第九条（节选）　常委会应当每年组织或者委托设区的市人大常委会组织代表进行集中视察和专题调研活动。
适用语境与履行义务
-/
def check_254c8ffc1a27_9 : Rule :=
  ⟨"常委会", "常委会", "", "每年组织或者委托设区的市人大常委会组织代表进行集中视察和专题调研活动", .duty⟩
theorem rule_254c8ffc1a27_9 (e : Evidence) :
    review check_254c8ffc1a27_9 e = outcome check_254c8ffc1a27_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_254c8ffc1a27_9.context = .yes ∧ e.party check_254c8ffc1a27_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_254c8ffc1a27_9.action = .yes ∧ qualification check_254c8ffc1a27_9 e = .yes :=
  review_iff check_254c8ffc1a27_9 e
example : tests check_254c8ffc1a27_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c28e0730014
原文节选
第十五条（节选）　常委会分组会议对议案或者决议草案、决定草案、有关报告进行审议时，常委会办事机构应当通知提案人、报告机关和有关部门派有关负责人到会，听取意见，回答询问。
适用语境与履行义务
-/
def check_20a0ab9dc7a3_15 : Rule :=
  ⟨"常委会分组会议对议案或者决议草案、决定草案、有关报告进行审议时", "常委会办事机构", "", "通知提案人、报告机关和有关部门派有关负责人到会，听取意见，回答询问", .duty⟩
theorem rule_20a0ab9dc7a3_15 (e : Evidence) :
    review check_20a0ab9dc7a3_15 e = outcome check_20a0ab9dc7a3_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_20a0ab9dc7a3_15.context = .yes ∧ e.party check_20a0ab9dc7a3_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_20a0ab9dc7a3_15.action = .yes ∧ qualification check_20a0ab9dc7a3_15 e = .yes :=
  review_iff check_20a0ab9dc7a3_15 e
example : tests check_20a0ab9dc7a3_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c28e0730014
原文节选
第十九条（节选）　常委会举行会议时，可以邀请新闻媒体采访、报道会议情况。
适用语境与选择办理
-/
def check_20a0ab9dc7a3_19 : Rule :=
  ⟨"常委会举行会议时", "常委会举行会议时", "", "邀请新闻媒体采访、报道会议情况", .choice⟩
theorem rule_20a0ab9dc7a3_19 (e : Evidence) :
    review check_20a0ab9dc7a3_19 e = outcome check_20a0ab9dc7a3_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_20a0ab9dc7a3_19.context = .yes ∧ e.party check_20a0ab9dc7a3_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_20a0ab9dc7a3_19.action = .yes ∧ qualification check_20a0ab9dc7a3_19 e = .yes :=
  review_iff check_20a0ab9dc7a3_19 e
example : tests check_20a0ab9dc7a3_19 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c28e0730014
原文节选
第二十七条（节选）　财政经济委员会初步审查时，有关专门委员会可以开展专项审查，提出专项审查意见，送财政经济委员会研究处理。
适用语境与选择办理
-/
def check_20a0ab9dc7a3_27 : Rule :=
  ⟨"财政经济委员会初步审查时", "有关专门委员会", "", "开展专项审查，提出专项审查意见，送财政经济委员会研究处理", .choice⟩
theorem rule_20a0ab9dc7a3_27 (e : Evidence) :
    review check_20a0ab9dc7a3_27 e = outcome check_20a0ab9dc7a3_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_20a0ab9dc7a3_27.context = .yes ∧ e.party check_20a0ab9dc7a3_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_20a0ab9dc7a3_27.action = .yes ∧ qualification check_20a0ab9dc7a3_27 e = .yes :=
  review_iff check_20a0ab9dc7a3_27 e
example : tests check_20a0ab9dc7a3_27 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c28e0730014
原文节选
第三十一条（节选）　常委会会议审议自治区人民代表大会主席团交付审议的议案时，可以邀请提议案的代表列席会议，提出意见。
适用语境与选择办理
-/
def check_20a0ab9dc7a3_31 : Rule :=
  ⟨"常委会会议审议自治区人民代表大会主席团交付审议的议案时", "常委会会议审议自治区人民代表大会主席团交付审议的议案时", "", "邀请提议案的代表列席会议，提出意见", .choice⟩
theorem rule_20a0ab9dc7a3_31 (e : Evidence) :
    review check_20a0ab9dc7a3_31 e = outcome check_20a0ab9dc7a3_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_20a0ab9dc7a3_31.context = .yes ∧ e.party check_20a0ab9dc7a3_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_20a0ab9dc7a3_31.action = .yes ∧ qualification check_20a0ab9dc7a3_31 e = .yes :=
  review_iff check_20a0ab9dc7a3_31 e
example : tests check_20a0ab9dc7a3_31 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c28e0730014
原文节选
第三十二条（节选）　常委会认为必要时，可以组织关于特定问题的调查委员会，并且根据调查委员会的报告，作出相应的决议、决定。
适用语境与选择办理
-/
def check_20a0ab9dc7a3_32 : Rule :=
  ⟨"常委会认为必要时", "常委会认为必要时", "", "组织关于特定问题的调查委员会，并且根据调查委员会的报告，作出相应的决议、决定", .choice⟩
theorem rule_20a0ab9dc7a3_32 (e : Evidence) :
    review check_20a0ab9dc7a3_32 e = outcome check_20a0ab9dc7a3_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_20a0ab9dc7a3_32.context = .yes ∧ e.party check_20a0ab9dc7a3_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_20a0ab9dc7a3_32.action = .yes ∧ qualification check_20a0ab9dc7a3_32 e = .yes :=
  review_iff check_20a0ab9dc7a3_32 e
example : tests check_20a0ab9dc7a3_32 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c28e0730014
原文节选
第四十一条（节选）　常委会会议审议议案和有关报告时，自治区人民政府、自治区监察委员会、自治区高级人民法院、自治区人民检察院和有关部门应当派有关负责人到会，听取意见，回答询问。
适用语境与履行义务
-/
def check_20a0ab9dc7a3_41 : Rule :=
  ⟨"常委会会议审议议案和有关报告时", "自治区人民政府、自治区监察委员会、自治区高级人民法院、自治区人民检察院和有关部门", "", "派有关负责人到会，听取意见，回答询问", .duty⟩
theorem rule_20a0ab9dc7a3_41 (e : Evidence) :
    review check_20a0ab9dc7a3_41 e = outcome check_20a0ab9dc7a3_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_20a0ab9dc7a3_41.context = .yes ∧ e.party check_20a0ab9dc7a3_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_20a0ab9dc7a3_41.action = .yes ∧ qualification check_20a0ab9dc7a3_41 e = .yes :=
  review_iff check_20a0ab9dc7a3_41 e
example : tests check_20a0ab9dc7a3_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c28e0730014
原文节选
第四十五条（节选）　在常委会会议期间，常委会组成人员五人以上联名，可以向常委会书面提出对自治区人民政府及其部门、自治区监察委员会、自治区高级人民法院、自治区人民检察院的质询案。
适用语境与选择办理
-/
def check_20a0ab9dc7a3_45 : Rule :=
  ⟨"在常委会会议期间，常委会组成人员五人以上联名", "在常委会会议期间，常委会组成人员五人以上联名", "", "向常委会书面提出对自治区人民政府及其部门、自治区监察委员会、自治区高级人民法院、自治区人民检察院的质询案", .choice⟩
theorem rule_20a0ab9dc7a3_45 (e : Evidence) :
    review check_20a0ab9dc7a3_45 e = outcome check_20a0ab9dc7a3_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_20a0ab9dc7a3_45.context = .yes ∧ e.party check_20a0ab9dc7a3_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_20a0ab9dc7a3_45.action = .yes ∧ qualification check_20a0ab9dc7a3_45 e = .yes :=
  review_iff check_20a0ab9dc7a3_45 e
example : tests check_20a0ab9dc7a3_45 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c28e0730014
原文节选
第四十六条（节选）　专门委员会审议质询案时，提质询案的常委会组成人员可以列席会议，发表意见。
适用语境与选择办理
-/
def check_20a0ab9dc7a3_46 : Rule :=
  ⟨"专门委员会审议质询案时", "提质询案的常委会组成人员", "", "列席会议，发表意见", .choice⟩
theorem rule_20a0ab9dc7a3_46 (e : Evidence) :
    review check_20a0ab9dc7a3_46 e = outcome check_20a0ab9dc7a3_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_20a0ab9dc7a3_46.context = .yes ∧ e.party check_20a0ab9dc7a3_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_20a0ab9dc7a3_46.action = .yes ∧ qualification check_20a0ab9dc7a3_46 e = .yes :=
  review_iff check_20a0ab9dc7a3_46 e
example : tests check_20a0ab9dc7a3_46 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c28e0730014
原文节选
第五十一条（节选）　出席会议的常委会组成人员应当参加表决。
适用语境与履行义务
-/
def check_20a0ab9dc7a3_51 : Rule :=
  ⟨"出席会议的常委会组成人员", "出席会议的常委会组成人员", "", "参加表决", .duty⟩
theorem rule_20a0ab9dc7a3_51 (e : Evidence) :
    review check_20a0ab9dc7a3_51 e = outcome check_20a0ab9dc7a3_51.mode true ↔ e.sameEvent = true ∧
    e.applies check_20a0ab9dc7a3_51.context = .yes ∧ e.party check_20a0ab9dc7a3_51.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_20a0ab9dc7a3_51.action = .yes ∧ qualification check_20a0ab9dc7a3_51 e = .yes :=
  review_iff check_20a0ab9dc7a3_51 e
example : tests check_20a0ab9dc7a3_51 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c28e0730014
原文节选
第五十二条（节选）　常委会组成人员应当按表决器。
适用语境与履行义务
-/
def check_20a0ab9dc7a3_52 : Rule :=
  ⟨"常委会组成人员", "常委会组成人员", "", "按表决器", .duty⟩
theorem rule_20a0ab9dc7a3_52 (e : Evidence) :
    review check_20a0ab9dc7a3_52 e = outcome check_20a0ab9dc7a3_52.mode true ↔ e.sameEvent = true ∧
    e.applies check_20a0ab9dc7a3_52.context = .yes ∧ e.party check_20a0ab9dc7a3_52.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_20a0ab9dc7a3_52.action = .yes ∧ qualification check_20a0ab9dc7a3_52 e = .yes :=
  review_iff check_20a0ab9dc7a3_52 e
example : tests check_20a0ab9dc7a3_52 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d3e2678f47b8
原文节选
第五条（节选）　工资集体协商应当遵循合法、公平、平等、诚信的原则，兼顾企业和职工双方合法利益，保障职工工资水平与企业劳动生产率、经济效益以及当地经济社会发展水平相适应。
适用语境与履行义务
-/
def check_666f3d3ea3ae_5 : Rule :=
  ⟨"工资集体协商", "工资集体协商", "", "遵循合法、公平、平等、诚信的原则，兼顾企业和职工双方合法利益，保障职工工资水平与企业劳动生产率、经济效益以及当地经济社会发展水平相适应", .duty⟩
theorem rule_666f3d3ea3ae_5 (e : Evidence) :
    review check_666f3d3ea3ae_5 e = outcome check_666f3d3ea3ae_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_666f3d3ea3ae_5.context = .yes ∧ e.party check_666f3d3ea3ae_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_666f3d3ea3ae_5.action = .yes ∧ qualification check_666f3d3ea3ae_5 e = .yes :=
  review_iff check_666f3d3ea3ae_5 e
example : tests check_666f3d3ea3ae_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d3e2678f47b8
原文节选
第十一条（节选）　协商双方可以从熟悉劳动工资、经济、法律、财务等工作的人员中聘任工资集体协商指导员，为职工方或者企业方提供咨询服务。
适用语境与选择办理
-/
def check_666f3d3ea3ae_11 : Rule :=
  ⟨"协商双方", "协商双方", "", "从熟悉劳动工资、经济、法律、财务等工作的人员中聘任工资集体协商指导员，为职工方或者企业方提供咨询服务", .choice⟩
theorem rule_666f3d3ea3ae_11 (e : Evidence) :
    review check_666f3d3ea3ae_11 e = outcome check_666f3d3ea3ae_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_666f3d3ea3ae_11.context = .yes ∧ e.party check_666f3d3ea3ae_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_666f3d3ea3ae_11.action = .yes ∧ qualification check_666f3d3ea3ae_11 e = .yes :=
  review_iff check_666f3d3ea3ae_11 e
example : tests check_666f3d3ea3ae_11 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d3e2678f47b8
原文节选
第十三条（节选）　协商代表产生后，应当于三日内在本企业公布。
适用语境与履行义务
-/
def check_666f3d3ea3ae_13 : Rule :=
  ⟨"协商代表产生后", "协商代表产生后", "", "于三日内在本企业公布", .duty⟩
theorem rule_666f3d3ea3ae_13 (e : Evidence) :
    review check_666f3d3ea3ae_13 e = outcome check_666f3d3ea3ae_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_666f3d3ea3ae_13.context = .yes ∧ e.party check_666f3d3ea3ae_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_666f3d3ea3ae_13.action = .yes ∧ qualification check_666f3d3ea3ae_13 e = .yes :=
  review_iff check_666f3d3ea3ae_13 e
example : tests check_666f3d3ea3ae_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d3e2678f47b8
原文节选
第二十六条（节选）　在工资集体协商首次会议召开五日前，协商双方应当向对方提供协商方案以及与协商方案相关的情况和资料。
适用语境与履行义务
-/
def check_666f3d3ea3ae_26 : Rule :=
  ⟨"在工资集体协商首次会议召开五日前", "协商双方", "", "向对方提供协商方案以及与协商方案相关的情况和资料", .duty⟩
theorem rule_666f3d3ea3ae_26 (e : Evidence) :
    review check_666f3d3ea3ae_26 e = outcome check_666f3d3ea3ae_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_666f3d3ea3ae_26.context = .yes ∧ e.party check_666f3d3ea3ae_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_666f3d3ea3ae_26.action = .yes ∧ qualification check_666f3d3ea3ae_26 e = .yes :=
  review_iff check_666f3d3ea3ae_26 e
example : tests check_666f3d3ea3ae_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d3e2678f47b8
原文节选
第四十二条（节选）　行业性、区域性工资集体协商内容应当包括本行业或者本区域的企业最低工资标准、工资调整幅度、劳动定额、工资支付办法、工资支付时间等相关事项。
适用语境与履行义务
-/
def check_666f3d3ea3ae_42 : Rule :=
  ⟨"行业性、区域性工资集体协商内容", "行业性、区域性工资集体协商内容", "", "包括本行业或者本区域的企业最低工资标准、工资调整幅度、劳动定额、工资支付办法、工资支付时间等相关事项", .duty⟩
theorem rule_666f3d3ea3ae_42 (e : Evidence) :
    review check_666f3d3ea3ae_42 e = outcome check_666f3d3ea3ae_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_666f3d3ea3ae_42.context = .yes ∧ e.party check_666f3d3ea3ae_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_666f3d3ea3ae_42.action = .yes ∧ qualification check_666f3d3ea3ae_42 e = .yes :=
  review_iff check_666f3d3ea3ae_42 e
example : tests check_666f3d3ea3ae_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d3e2678f47b8
原文节选
第四十五条（节选）　经协商一致依法订立的行业性、区域性工资集体合同，应当向本行业、本区域内企业和职工公布，对本行业、本区域的企业和职工具有约束力。
适用语境与履行义务
-/
def check_666f3d3ea3ae_45 : Rule :=
  ⟨"经协商一致依法订立的行业性、区域性工资集体合同", "经协商一致依法订立的行业性、区域性工资集体合同", "", "向本行业、本区域内企业和职工公布，对本行业、本区域的企业和职工具有约束力", .duty⟩
theorem rule_666f3d3ea3ae_45 (e : Evidence) :
    review check_666f3d3ea3ae_45 e = outcome check_666f3d3ea3ae_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_666f3d3ea3ae_45.context = .yes ∧ e.party check_666f3d3ea3ae_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_666f3d3ea3ae_45.action = .yes ∧ qualification check_666f3d3ea3ae_45 e = .yes :=
  review_iff check_666f3d3ea3ae_45 e
example : tests check_666f3d3ea3ae_45 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3b71c33b7
原文节选
第七条（节选）　职工依法参与民主管理受法律保护，任何组织和个人不得压制、阻挠和打击报复。
适用语境与禁止行为
-/
def check_b25e711425e5_7 : Rule :=
  ⟨"职工依法参与民主管理受法律保护", "任何组织和个人", "", "压制、阻挠和打击报复", .ban⟩
theorem rule_b25e711425e5_7 (e : Evidence) :
    review check_b25e711425e5_7 e = outcome check_b25e711425e5_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_b25e711425e5_7.context = .yes ∧ e.party check_b25e711425e5_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b25e711425e5_7.action = .yes ∧ qualification check_b25e711425e5_7 e = .yes :=
  review_iff check_b25e711425e5_7 e
example : tests check_b25e711425e5_7 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广西壮族自治区企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3b71c33b7
原文节选
第九条（节选）　企业应当依法建立职工（代表）大会制度。
限定方式与履行义务
-/
def check_b25e711425e5_9 : Rule :=
  ⟨"企业", "企业", "依法", "建立职工（代表）大会制度", .duty⟩
theorem rule_b25e711425e5_9 (e : Evidence) :
    review check_b25e711425e5_9 e = outcome check_b25e711425e5_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_b25e711425e5_9.context = .yes ∧ e.party check_b25e711425e5_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b25e711425e5_9.action = .yes ∧ qualification check_b25e711425e5_9 e = .yes :=
  review_iff check_b25e711425e5_9 e
example : tests check_b25e711425e5_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《广西壮族自治区企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3b71c33b7
原文节选
第十一条（节选）　企业所属的分公司、分厂以及其他分支机构,应当通过职工（代表）大会或者其它形式实行民主管理。
适用语境与履行义务
-/
def check_b25e711425e5_11 : Rule :=
  ⟨"企业所属的分公司、分厂以及其他分支机构,", "企业所属的分公司、分厂以及其他分支机构,", "", "通过职工（代表）大会或者其它形式实行民主管理", .duty⟩
theorem rule_b25e711425e5_11 (e : Evidence) :
    review check_b25e711425e5_11 e = outcome check_b25e711425e5_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_b25e711425e5_11.context = .yes ∧ e.party check_b25e711425e5_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b25e711425e5_11.action = .yes ∧ qualification check_b25e711425e5_11 e = .yes :=
  review_iff check_b25e711425e5_11 e
example : tests check_b25e711425e5_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3b71c33b7
原文节选
第三十一条（节选）　选举或者对涉及职工切身利益的重大事项进行表决时，应当采取无记名投票的方式进行。
适用语境与履行义务
-/
def check_b25e711425e5_31 : Rule :=
  ⟨"选举或者对涉及职工切身利益的重大事项进行表决时", "选举或者对涉及职工切身利益的重大事项进行表决时", "", "采取无记名投票的方式进行", .duty⟩
theorem rule_b25e711425e5_31 (e : Evidence) :
    review check_b25e711425e5_31 e = outcome check_b25e711425e5_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_b25e711425e5_31.context = .yes ∧ e.party check_b25e711425e5_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b25e711425e5_31.action = .yes ∧ qualification check_b25e711425e5_31 e = .yes :=
  review_iff check_b25e711425e5_31 e
example : tests check_b25e711425e5_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3b71c33b7
原文节选
第三十五条（节选）　企业应当为职工（代表）大会召开会议、开展活动提供必要的工作条件和经费保障。
适用语境与履行义务
-/
def check_b25e711425e5_35 : Rule :=
  ⟨"企业", "企业", "", "为职工（代表）大会召开会议、开展活动提供必要的工作条件和经费保障", .duty⟩
theorem rule_b25e711425e5_35 (e : Evidence) :
    review check_b25e711425e5_35 e = outcome check_b25e711425e5_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_b25e711425e5_35.context = .yes ∧ e.party check_b25e711425e5_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b25e711425e5_35.action = .yes ∧ qualification check_b25e711425e5_35 e = .yes :=
  review_iff check_b25e711425e5_35 e
example : tests check_b25e711425e5_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3b71c33b7
原文节选
第三十六条（节选）　企业应当建立和实行企业事务公开制度。
适用语境与履行义务
-/
def check_b25e711425e5_36 : Rule :=
  ⟨"企业", "企业", "", "建立和实行企业事务公开制度", .duty⟩
theorem rule_b25e711425e5_36 (e : Evidence) :
    review check_b25e711425e5_36 e = outcome check_b25e711425e5_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_b25e711425e5_36.context = .yes ∧ e.party check_b25e711425e5_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b25e711425e5_36.action = .yes ∧ qualification check_b25e711425e5_36 e = .yes :=
  review_iff check_b25e711425e5_36 e
example : tests check_b25e711425e5_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3b71c33b7
原文节选
第三十七条（节选）　企业实行企业事务公开应当遵守法律、法规的规定，保证公开的真实性和完整性，坚持实事求是、及时准确、注重实效、有利于企业发展的原则。
适用语境与履行义务
-/
def check_b25e711425e5_37 : Rule :=
  ⟨"企业实行企业事务公开", "企业实行企业事务公开", "", "遵守法律、法规的规定，保证公开的真实性和完整性，坚持实事求是、及时准确、注重实效、有利于企业发展的原则", .duty⟩
theorem rule_b25e711425e5_37 (e : Evidence) :
    review check_b25e711425e5_37 e = outcome check_b25e711425e5_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_b25e711425e5_37.context = .yes ∧ e.party check_b25e711425e5_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b25e711425e5_37.action = .yes ∧ qualification check_b25e711425e5_37 e = .yes :=
  review_iff check_b25e711425e5_37 e
example : tests check_b25e711425e5_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3b71c33b7
原文节选
第四十三条（节选）　设立监事会的公司，应当建立健全职工监事制度。
适用语境与履行义务
-/
def check_b25e711425e5_43 : Rule :=
  ⟨"设立监事会的公司", "设立监事会的公司", "", "建立健全职工监事制度", .duty⟩
theorem rule_b25e711425e5_43 (e : Evidence) :
    review check_b25e711425e5_43 e = outcome check_b25e711425e5_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_b25e711425e5_43.context = .yes ∧ e.party check_b25e711425e5_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b25e711425e5_43.action = .yes ∧ qualification check_b25e711425e5_43 e = .yes :=
  review_iff check_b25e711425e5_43 e
example : tests check_b25e711425e5_43 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
