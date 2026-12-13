import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《湖南省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128188817593e
原文节选
第三条（节选）　工资集体协商应当遵循合法、公开、平等、诚实信用的原则，兼顾职工利益和企业发展的需要，保障职工实际工资水平与企业劳动生产率、经济效益相适应。
适用语境与履行义务
-/
def check_89b834292f78_3 : Rule :=
  ⟨"工资集体协商", "工资集体协商", "", "遵循合法、公开、平等、诚实信用的原则，兼顾职工利益和企业发展的需要，保障职工实际工资水平与企业劳动生产率、经济效益相适应", .duty⟩
theorem rule_89b834292f78_3 (e : Evidence) :
    review check_89b834292f78_3 e = outcome check_89b834292f78_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_89b834292f78_3.context = .yes ∧ e.party check_89b834292f78_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_89b834292f78_3.action = .yes ∧ qualification check_89b834292f78_3 e = .yes :=
  review_iff check_89b834292f78_3 e
example : tests check_89b834292f78_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128188817593e
原文节选
第六条（节选）　工商业联合会、企业联合会、行业协会、商会等企业代表组织，应当引导、支持和帮助企业开展工资集体协商。
适用语境与履行义务
-/
def check_89b834292f78_6 : Rule :=
  ⟨"工商业联合会、企业联合会、行业协会、商会等企业代表组织", "工商业联合会、企业联合会、行业协会、商会等企业代表组织", "", "引导、支持和帮助企业开展工资集体协商", .duty⟩
theorem rule_89b834292f78_6 (e : Evidence) :
    review check_89b834292f78_6 e = outcome check_89b834292f78_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_89b834292f78_6.context = .yes ∧ e.party check_89b834292f78_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_89b834292f78_6.action = .yes ∧ qualification check_89b834292f78_6 e = .yes :=
  review_iff check_89b834292f78_6 e
example : tests check_89b834292f78_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128188817593e
原文节选
第七条（节选）　职工方和企业方协商代表人数应当对等，每方人数为三人至九人。
适用语境与履行义务
-/
def check_89b834292f78_7 : Rule :=
  ⟨"职工方和企业方协商代表人数", "职工方和企业方协商代表人数", "", "对等，每方人数为三人至九人", .duty⟩
theorem rule_89b834292f78_7 (e : Evidence) :
    review check_89b834292f78_7 e = outcome check_89b834292f78_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_89b834292f78_7.context = .yes ∧ e.party check_89b834292f78_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_89b834292f78_7.action = .yes ∧ qualification check_89b834292f78_7 e = .yes :=
  review_iff check_89b834292f78_7 e
example : tests check_89b834292f78_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128188817593e
原文节选
第九条（节选）　职工方协商代表中一线岗位职工的代表比例不得低于百分之五十。
适用语境与禁止行为
-/
def check_89b834292f78_9 : Rule :=
  ⟨"职工方协商代表中一线岗位职工的代表比例", "职工方协商代表中一线岗位职工的代表比例", "", "低于百分之五十", .ban⟩
theorem rule_89b834292f78_9 (e : Evidence) :
    review check_89b834292f78_9 e = outcome check_89b834292f78_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_89b834292f78_9.context = .yes ∧ e.party check_89b834292f78_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_89b834292f78_9.action = .yes ∧ qualification check_89b834292f78_9 e = .yes :=
  review_iff check_89b834292f78_9 e
example : tests check_89b834292f78_9 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《湖南省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128188817593e
原文节选
第十三条（节选）　协商代表产生后，应当于五个工作日内在本企业公布。
适用语境与履行义务
-/
def check_89b834292f78_13 : Rule :=
  ⟨"协商代表产生后", "协商代表产生后", "", "于五个工作日内在本企业公布", .duty⟩
theorem rule_89b834292f78_13 (e : Evidence) :
    review check_89b834292f78_13 e = outcome check_89b834292f78_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_89b834292f78_13.context = .yes ∧ e.party check_89b834292f78_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_89b834292f78_13.action = .yes ∧ qualification check_89b834292f78_13 e = .yes :=
  review_iff check_89b834292f78_13 e
example : tests check_89b834292f78_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128188817593e
原文节选
第十四条（节选）　协商双方不得随意更换本方的协商代表。
适用语境与禁止行为
-/
def check_89b834292f78_14 : Rule :=
  ⟨"协商双方", "协商双方", "", "随意更换本方的协商代表", .ban⟩
theorem rule_89b834292f78_14 (e : Evidence) :
    review check_89b834292f78_14 e = outcome check_89b834292f78_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_89b834292f78_14.context = .yes ∧ e.party check_89b834292f78_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_89b834292f78_14.action = .yes ∧ qualification check_89b834292f78_14 e = .yes :=
  review_iff check_89b834292f78_14 e
example : tests check_89b834292f78_14 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《湖南省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128188817593e
原文节选
第二十六条（节选）　工资集体协商要约和答复均应当采用书面形式，明确协商的时间、地点、内容、本方协商代表名单等，并对本方主张作出说明。
适用语境与履行义务
-/
def check_89b834292f78_26 : Rule :=
  ⟨"工资集体协商要约和答复均", "工资集体协商要约和答复均", "", "采用书面形式，明确协商的时间、地点、内容、本方协商代表名单等，并对本方主张作出说明", .duty⟩
theorem rule_89b834292f78_26 (e : Evidence) :
    review check_89b834292f78_26 e = outcome check_89b834292f78_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_89b834292f78_26.context = .yes ∧ e.party check_89b834292f78_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_89b834292f78_26.action = .yes ∧ qualification check_89b834292f78_26 e = .yes :=
  review_iff check_89b834292f78_26 e
example : tests check_89b834292f78_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128188817593e
原文节选
第三十五条（节选）　生效的工资集体协议应当及时向企业全体职工公布。
限定方式与履行义务
-/
def check_89b834292f78_35 : Rule :=
  ⟨"生效的工资集体协议", "生效的工资集体协议", "及时", "向企业全体职工公布", .duty⟩
theorem rule_89b834292f78_35 (e : Evidence) :
    review check_89b834292f78_35 e = outcome check_89b834292f78_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_89b834292f78_35.context = .yes ∧ e.party check_89b834292f78_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_89b834292f78_35.action = .yes ∧ qualification check_89b834292f78_35 e = .yes :=
  review_iff check_89b834292f78_35 e
example : tests check_89b834292f78_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《湖南省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128188817593e
原文节选
第四十一条（节选）　县级以下区域内的行业工会组织以及县（市、区）、乡镇（街道）、社区、工业园区等的工会组织，可以与本行业、本区域的企业代表组织进行工资集体协商，签订行业性、区域性工资集体协议。
适用语境与选择办理
-/
def check_89b834292f78_41 : Rule :=
  ⟨"县级以下区域内的行业工会组织以及县（市、区）、乡镇（街道）、社区、工业园区等的工会组织", "县级以下区域内的行业工会组织以及县（市、区）、乡镇（街道）、社区、工业园区等的工会组织", "", "与本行业、本区域的企业代表组织进行工资集体协商，签订行业性、区域性工资集体协议", .choice⟩
theorem rule_89b834292f78_41 (e : Evidence) :
    review check_89b834292f78_41 e = outcome check_89b834292f78_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_89b834292f78_41.context = .yes ∧ e.party check_89b834292f78_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_89b834292f78_41.action = .yes ∧ qualification check_89b834292f78_41 e = .yes :=
  review_iff check_89b834292f78_41 e
example : tests check_89b834292f78_41 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《湖南省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128188817593e
原文节选
第四十二条（节选）　行业性、区域性工资集体协商内容应当包括本行业或者本区域的最低工资标准，工资调整幅度，劳动定额，工资支付形式、办法、时间等相关事项。
适用语境与履行义务
-/
def check_89b834292f78_42 : Rule :=
  ⟨"行业性、区域性工资集体协商内容", "行业性、区域性工资集体协商内容", "", "包括本行业或者本区域的最低工资标准，工资调整幅度，劳动定额，工资支付形式、办法、时间等相关事项", .duty⟩
theorem rule_89b834292f78_42 (e : Evidence) :
    review check_89b834292f78_42 e = outcome check_89b834292f78_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_89b834292f78_42.context = .yes ∧ e.party check_89b834292f78_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_89b834292f78_42.action = .yes ∧ qualification check_89b834292f78_42 e = .yes :=
  review_iff check_89b834292f78_42 e
example : tests check_89b834292f78_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128188817593e
原文节选
第四十四条（节选）　企业认可协议应当通过本企业职工代表大会或者职工大会。
适用语境与履行义务
-/
def check_89b834292f78_44 : Rule :=
  ⟨"企业认可协议", "企业认可协议", "", "通过本企业职工代表大会或者职工大会", .duty⟩
theorem rule_89b834292f78_44 (e : Evidence) :
    review check_89b834292f78_44 e = outcome check_89b834292f78_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_89b834292f78_44.context = .yes ∧ e.party check_89b834292f78_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_89b834292f78_44.action = .yes ∧ qualification check_89b834292f78_44 e = .yes :=
  review_iff check_89b834292f78_44 e
example : tests check_89b834292f78_44 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省商品修理、更换、退货责任规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286977502812
原文节选
第十七条（节选）　经营者履行大件商品修理、更换、退货责任，应当同时承担消费者支出的运输等合理费用。
适用语境与履行义务
-/
def check_4ca434741c2d_17 : Rule :=
  ⟨"经营者履行大件商品修理、更换、退货责任", "经营者履行大件商品修理、更换、退货责任", "", "同时承担消费者支出的运输等合理费用", .duty⟩
theorem rule_4ca434741c2d_17 (e : Evidence) :
    review check_4ca434741c2d_17 e = outcome check_4ca434741c2d_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_4ca434741c2d_17.context = .yes ∧ e.party check_4ca434741c2d_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4ca434741c2d_17.action = .yes ∧ qualification check_4ca434741c2d_17 e = .yes :=
  review_iff check_4ca434741c2d_17 e
example : tests check_4ca434741c2d_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省实施《中华人民共和国旅游法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b682ae4a4471
原文节选
第十九条（节选）　从事旅游营运的客运车辆、船舶经营者应当具备相应的资质。
适用语境与履行义务
-/
def check_bfc04408d493_19 : Rule :=
  ⟨"从事旅游营运的客运车辆、船舶经营者", "从事旅游营运的客运车辆、船舶经营者", "", "具备相应的资质", .duty⟩
theorem rule_bfc04408d493_19 (e : Evidence) :
    review check_bfc04408d493_19 e = outcome check_bfc04408d493_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_bfc04408d493_19.context = .yes ∧ e.party check_bfc04408d493_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bfc04408d493_19.action = .yes ∧ qualification check_bfc04408d493_19 e = .yes :=
  review_iff check_bfc04408d493_19 e
example : tests check_bfc04408d493_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875ee6c33d0
原文节选
第八条（节选）　新一届村民委员会产生后，应当在十五日内组织召开村民小组会议推选村民小组长。
适用语境与履行义务
-/
def check_6e5d76538edc_8 : Rule :=
  ⟨"新一届村民委员会产生后", "新一届村民委员会产生后", "", "在十五日内组织召开村民小组会议推选村民小组长", .duty⟩
theorem rule_6e5d76538edc_8 (e : Evidence) :
    review check_6e5d76538edc_8 e = outcome check_6e5d76538edc_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_6e5d76538edc_8.context = .yes ∧ e.party check_6e5d76538edc_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6e5d76538edc_8.action = .yes ∧ qualification check_6e5d76538edc_8 e = .yes :=
  review_iff check_6e5d76538edc_8 e
example : tests check_6e5d76538edc_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128172c3457c4
原文节选
第四条（节选）　志愿服务应当遵循自愿、无偿、平等、诚信、合法的原则。
适用语境与履行义务
-/
def check_5f2c037b88ce_4 : Rule :=
  ⟨"志愿服务", "志愿服务", "", "遵循自愿、无偿、平等、诚信、合法的原则", .duty⟩
theorem rule_5f2c037b88ce_4 (e : Evidence) :
    review check_5f2c037b88ce_4 e = outcome check_5f2c037b88ce_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_5f2c037b88ce_4.context = .yes ∧ e.party check_5f2c037b88ce_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5f2c037b88ce_4.action = .yes ∧ qualification check_5f2c037b88ce_4 e = .yes :=
  review_iff check_5f2c037b88ce_4 e
example : tests check_5f2c037b88ce_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128172c3457c4
原文节选
第十二条（节选）　志愿服务活动组织者应当对志愿者的服务内容、服务时间、服务质量等进行如实记录，必要时无偿提供志愿服务的相关证明。
适用语境与履行义务
-/
def check_5f2c037b88ce_12 : Rule :=
  ⟨"志愿服务活动组织者", "志愿服务活动组织者", "", "对志愿者的服务内容、服务时间、服务质量等进行如实记录，必要时无偿提供志愿服务的相关证明", .duty⟩
theorem rule_5f2c037b88ce_12 (e : Evidence) :
    review check_5f2c037b88ce_12 e = outcome check_5f2c037b88ce_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_5f2c037b88ce_12.context = .yes ∧ e.party check_5f2c037b88ce_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5f2c037b88ce_12.action = .yes ∧ qualification check_5f2c037b88ce_12 e = .yes :=
  review_iff check_5f2c037b88ce_12 e
example : tests check_5f2c037b88ce_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128172c3457c4
原文节选
第十三条（节选）　志愿者应当具备与其所从事的志愿服务活动相适应的民事行为能力。
适用语境与履行义务
-/
def check_5f2c037b88ce_13 : Rule :=
  ⟨"志愿者", "志愿者", "", "具备与其所从事的志愿服务活动相适应的民事行为能力", .duty⟩
theorem rule_5f2c037b88ce_13 (e : Evidence) :
    review check_5f2c037b88ce_13 e = outcome check_5f2c037b88ce_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_5f2c037b88ce_13.context = .yes ∧ e.party check_5f2c037b88ce_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5f2c037b88ce_13.action = .yes ∧ qualification check_5f2c037b88ce_13 e = .yes :=
  review_iff check_5f2c037b88ce_13 e
example : tests check_5f2c037b88ce_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128172c3457c4
原文节选
第十八条（节选）　开展志愿服务活动，应当从实际出发，量力而行，注重实效。
适用语境与履行义务
-/
def check_5f2c037b88ce_18 : Rule :=
  ⟨"开展志愿服务活动", "开展志愿服务活动", "", "从实际出发，量力而行，注重实效", .duty⟩
theorem rule_5f2c037b88ce_18 (e : Evidence) :
    review check_5f2c037b88ce_18 e = outcome check_5f2c037b88ce_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_5f2c037b88ce_18.context = .yes ∧ e.party check_5f2c037b88ce_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5f2c037b88ce_18.action = .yes ∧ qualification check_5f2c037b88ce_18 e = .yes :=
  review_iff check_5f2c037b88ce_18 e
example : tests check_5f2c037b88ce_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128172c3457c4
原文节选
第二十二条（节选）　志愿服务活动组织者和志愿者不得向志愿服务对象收取或者变相收取报酬。
适用语境与禁止行为
-/
def check_5f2c037b88ce_22 : Rule :=
  ⟨"志愿服务活动组织者和志愿者", "志愿服务活动组织者和志愿者", "", "向志愿服务对象收取或者变相收取报酬", .ban⟩
theorem rule_5f2c037b88ce_22 (e : Evidence) :
    review check_5f2c037b88ce_22 e = outcome check_5f2c037b88ce_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_5f2c037b88ce_22.context = .yes ∧ e.party check_5f2c037b88ce_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5f2c037b88ce_22.action = .yes ∧ qualification check_5f2c037b88ce_22 e = .yes :=
  review_iff check_5f2c037b88ce_22 e
example : tests check_5f2c037b88ce_22 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《湖南省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128172c3457c4
原文节选
第二十四条（节选）　国家机关、人民团体、企业事业单位、基层群众性自治组织和其他社会组织，应当鼓励本单位、本系统、本社区（村）的志愿者开展志愿服务活动，并提供必要的支持。
适用语境与履行义务
-/
def check_5f2c037b88ce_24 : Rule :=
  ⟨"国家机关、人民团体、企业事业单位、基层群众性自治组织和其他社会组织", "国家机关、人民团体、企业事业单位、基层群众性自治组织和其他社会组织", "", "鼓励本单位、本系统、本社区（村）的志愿者开展志愿服务活动，并提供必要的支持", .duty⟩
theorem rule_5f2c037b88ce_24 (e : Evidence) :
    review check_5f2c037b88ce_24 e = outcome check_5f2c037b88ce_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_5f2c037b88ce_24.context = .yes ∧ e.party check_5f2c037b88ce_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5f2c037b88ce_24.action = .yes ∧ qualification check_5f2c037b88ce_24 e = .yes :=
  review_iff check_5f2c037b88ce_24 e
example : tests check_5f2c037b88ce_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128172c3457c4
原文节选
第二十六条（节选）　广播、电视、报刊、网站等新闻媒体应当开展志愿服务公益性宣传，倡导全社会支持和鼓励志愿服务活动，关爱志愿者。
适用语境与履行义务
-/
def check_5f2c037b88ce_26 : Rule :=
  ⟨"广播、电视、报刊、网站等新闻媒体", "广播、电视、报刊、网站等新闻媒体", "", "开展志愿服务公益性宣传，倡导全社会支持和鼓励志愿服务活动，关爱志愿者", .duty⟩
theorem rule_5f2c037b88ce_26 (e : Evidence) :
    review check_5f2c037b88ce_26 e = outcome check_5f2c037b88ce_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_5f2c037b88ce_26.context = .yes ∧ e.party check_5f2c037b88ce_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5f2c037b88ce_26.action = .yes ∧ qualification check_5f2c037b88ce_26 e = .yes :=
  review_iff check_5f2c037b88ce_26 e
example : tests check_5f2c037b88ce_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128172c3457c4
原文节选
第三十条（节选）　志愿服务活动组织者应当鼓励引导志愿者为自身购买保险。
适用语境与履行义务
-/
def check_5f2c037b88ce_30 : Rule :=
  ⟨"志愿服务活动组织者", "志愿服务活动组织者", "", "鼓励引导志愿者为自身购买保险", .duty⟩
theorem rule_5f2c037b88ce_30 (e : Evidence) :
    review check_5f2c037b88ce_30 e = outcome check_5f2c037b88ce_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_5f2c037b88ce_30.context = .yes ∧ e.party check_5f2c037b88ce_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5f2c037b88ce_30.action = .yes ∧ qualification check_5f2c037b88ce_30 e = .yes :=
  review_iff check_5f2c037b88ce_30 e
example : tests check_5f2c037b88ce_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128172c3457c4
原文节选
第三十一条（节选）　大型社会公益活动的举办者应当根据实际情况，为志愿者提供开展志愿服务所必需的专项服务培训和必要的物质、安全保障和保险。
适用语境与履行义务
-/
def check_5f2c037b88ce_31 : Rule :=
  ⟨"大型社会公益活动的举办者", "大型社会公益活动的举办者", "", "根据实际情况，为志愿者提供开展志愿服务所必需的专项服务培训和必要的物质、安全保障和保险", .duty⟩
theorem rule_5f2c037b88ce_31 (e : Evidence) :
    review check_5f2c037b88ce_31 e = outcome check_5f2c037b88ce_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_5f2c037b88ce_31.context = .yes ∧ e.party check_5f2c037b88ce_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5f2c037b88ce_31.action = .yes ∧ qualification check_5f2c037b88ce_31 e = .yes :=
  review_iff check_5f2c037b88ce_31 e
example : tests check_5f2c037b88ce_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281876cb592c
原文节选
第十条（节选）　人民法院依法指定辩护的案件，法律援助机构应当依法指派律师提供法律援助。
限定方式与履行义务
-/
def check_750fb3fb3356_10 : Rule :=
  ⟨"人民法院依法指定辩护的案件", "法律援助机构", "依法", "指派律师提供法律援助", .duty⟩
theorem rule_750fb3fb3356_10 (e : Evidence) :
    review check_750fb3fb3356_10 e = outcome check_750fb3fb3356_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_750fb3fb3356_10.context = .yes ∧ e.party check_750fb3fb3356_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_750fb3fb3356_10.action = .yes ∧ qualification check_750fb3fb3356_10 e = .yes :=
  review_iff check_750fb3fb3356_10 e
example : tests check_750fb3fb3356_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《湖南省高新技术发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e7f514ee4
原文节选
第十五条（节选）　国有科研机构、高等院校的科技人员可以按照国家和省的有关规定，兼职创办高新技术企业或者兼职从事高新技术研究开发与成果转化活动。
适用语境与选择办理
-/
def check_416b856e0530_15 : Rule :=
  ⟨"国有科研机构、高等院校的科技人员", "国有科研机构、高等院校的科技人员", "", "按照国家和省的有关规定，兼职创办高新技术企业或者兼职从事高新技术研究开发与成果转化活动", .choice⟩
theorem rule_416b856e0530_15 (e : Evidence) :
    review check_416b856e0530_15 e = outcome check_416b856e0530_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_416b856e0530_15.context = .yes ∧ e.party check_416b856e0530_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_416b856e0530_15.action = .yes ∧ qualification check_416b856e0530_15 e = .yes :=
  review_iff check_416b856e0530_15 e
example : tests check_416b856e0530_15 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
