import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《甘肃省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533c73cf31c10
原文节选
第六十三条（节选）　矿山、建筑施工、金属冶炼、城市轨道交通运营单位和危险物品的生产、经营、储存、运输单位，以及宾馆、商场、娱乐场所、旅游景区等人员密集场所经营单位，应当建立应急救援组织。
同一主体整组行为的履行义务
-/
def check_2c9bd9d35166_63 : Rule :=
  ⟨"矿山、建筑施工、金属冶炼、城市轨道交通运营单位和危险物品的生产、经营、储存、运输单位", "以及宾馆、商场、娱乐场所、旅游景区等人员密集场所经营单位", "", "建立应急救援组织", .duty⟩
theorem rule_2c9bd9d35166_63 (e : Evidence) :
    review check_2c9bd9d35166_63 e = outcome check_2c9bd9d35166_63.mode true ↔ e.sameEvent = true ∧
    e.applies check_2c9bd9d35166_63.context = .yes ∧ e.party check_2c9bd9d35166_63.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2c9bd9d35166_63.action = .yes ∧ qualification check_2c9bd9d35166_63 e = .yes :=
  review_iff check_2c9bd9d35166_63 e
example : tests check_2c9bd9d35166_63 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de024c961076b
原文节选
第五十五条（节选）　未成年人的父母或者其他监护人应当提高网络素养，规范自身使用网络的行为，教育、引导、监督未成年人正确使用网络，合理安排未成年人使用网络的时间，有效预防未成年人沉迷网络；
同一主体整组行为的履行义务
-/
def check_48f5db816f89_55 : Rule :=
  ⟨"本条适用范围与共同条件", "未成年人的父母或者其他监护人", "", "提高网络素养，规范自身使用网络的行为，教育、引导、监督未成年人正确使用网络，合理安排未成年人使用网络的时间，有效预防未成年人沉迷网络", .duty⟩
theorem rule_48f5db816f89_55 (e : Evidence) :
    review check_48f5db816f89_55 e = outcome check_48f5db816f89_55.mode true ↔ e.sameEvent = true ∧
    e.applies check_48f5db816f89_55.context = .yes ∧ e.party check_48f5db816f89_55.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_48f5db816f89_55.action = .yes ∧ qualification check_48f5db816f89_55 e = .yes :=
  review_iff check_48f5db816f89_55 e
example : tests check_48f5db816f89_55 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b69d08e285d0e
原文节选
第三十八条（节选）　机关、团体、企业事业单位以及其他组织，应当加强内部安全保卫组织建设，依法建立健全内部安全保卫制度，加强安全防范设施建设，加强重要部位安全保卫，组织开展法治宣传教育和安全教育，及时处置安全隐患。
同一主体整组行为的履行义务
-/
def check_977271dc10d2_38 : Rule :=
  ⟨"本条适用范围与共同条件", "机关、团体、企业事业单位以及其他组织", "", "加强内部安全保卫组织建设，依法建立健全内部安全保卫制度，加强安全防范设施建设，加强重要部位安全保卫，组织开展法治宣传教育和安全教育，及时处置安全隐患", .duty⟩
theorem rule_977271dc10d2_38 (e : Evidence) :
    review check_977271dc10d2_38 e = outcome check_977271dc10d2_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_977271dc10d2_38.context = .yes ∧ e.party check_977271dc10d2_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_977271dc10d2_38.action = .yes ∧ qualification check_977271dc10d2_38 e = .yes :=
  review_iff check_977271dc10d2_38 e
example : tests check_977271dc10d2_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省生物多样性保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7b2533809ad
原文节选
第十九条（节选）　县级以上人民政府及其有关部门应当综合考虑区域特点，制定珍贵、濒危物种的迁地保护方案，优化建设动植物园、野生动物收容救护中心、种质资源库等各类抢救性迁地保护设施，科学构建珍稀濒危动植物、旗舰物种和指示物种的迁地保护种群群落，做好迁地保护种群的档案建设与监测管理，推进特殊物种人工繁育和野化放归工作。
同一主体整组行为的履行义务
-/
def check_85c5596222b0_19 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上人民政府及其有关部门", "", "综合考虑区域特点，制定珍贵、濒危物种的迁地保护方案，优化建设动植物园、野生动物收容救护中心、种质资源库等各类抢救性迁地保护设施，科学构建珍稀濒危动植物、旗舰物种和指示物种的迁地保护种群群落，做好迁地保护种群的档案建设与监测管理，推进特殊物种人工繁育和野化放归工作", .duty⟩
theorem rule_85c5596222b0_19 (e : Evidence) :
    review check_85c5596222b0_19 e = outcome check_85c5596222b0_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_85c5596222b0_19.context = .yes ∧ e.party check_85c5596222b0_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_85c5596222b0_19.action = .yes ∧ qualification check_85c5596222b0_19 e = .yes :=
  review_iff check_85c5596222b0_19 e
example : tests check_85c5596222b0_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省禁止非医学需要鉴定胎儿性别和选择性别终止妊娠规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280febd35052
原文节选
第十条（节选）　凡购置、使用超声诊断仪和染色体检测等设备的机构，应当在一个月内将设备类型、数量、使用场地、操作人员名单报所在地县级人民政府卫生行政部门或者人口和计划生育行政部门备案。
同一主体整组行为的履行义务
-/
def check_53e39423bf9b_10 : Rule :=
  ⟨"本条适用范围与共同条件", "凡购置、使用超声诊断仪和染色体检测等设备的机构", "", "在一个月内将设备类型、数量、使用场地、操作人员名单报所在地县级人民政府卫生行政部门或者人口和计划生育行政部门备案", .duty⟩
theorem rule_53e39423bf9b_10 (e : Evidence) :
    review check_53e39423bf9b_10 e = outcome check_53e39423bf9b_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_53e39423bf9b_10.context = .yes ∧ e.party check_53e39423bf9b_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_53e39423bf9b_10.action = .yes ∧ qualification check_53e39423bf9b_10 e = .yes :=
  review_iff check_53e39423bf9b_10 e
example : tests check_53e39423bf9b_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de01b462d0684
原文节选
第九条（节选）　各级人民政府和有关部门应当建立奖励和保密制度，对举报人予以保护，对举报有功人员以及在禁毒工作中有突出贡献的单位和个人，给予表彰和奖励。
同一主体整组行为的履行义务
-/
def check_1856cfe5cbc9_9 : Rule :=
  ⟨"本条适用范围与共同条件", "各级人民政府和有关部门", "", "建立奖励和保密制度，对举报人予以保护，对举报有功人员以及在禁毒工作中有突出贡献的单位和个人，给予表彰和奖励", .duty⟩
theorem rule_1856cfe5cbc9_9 (e : Evidence) :
    review check_1856cfe5cbc9_9 e = outcome check_1856cfe5cbc9_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_1856cfe5cbc9_9.context = .yes ∧ e.party check_1856cfe5cbc9_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1856cfe5cbc9_9.action = .yes ∧ qualification check_1856cfe5cbc9_9 e = .yes :=
  review_iff check_1856cfe5cbc9_9 e
example : tests check_1856cfe5cbc9_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de01b462d0684
原文节选
第二十九条（节选）　公安机关应当对吸毒人员进行登记并依法实行动态管控；
同一主体整组行为的履行义务
-/
def check_1856cfe5cbc9_29 : Rule :=
  ⟨"本条适用范围与共同条件", "公安机关", "", "对吸毒人员进行登记并依法实行动态管控", .duty⟩
theorem rule_1856cfe5cbc9_29 (e : Evidence) :
    review check_1856cfe5cbc9_29 e = outcome check_1856cfe5cbc9_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_1856cfe5cbc9_29.context = .yes ∧ e.party check_1856cfe5cbc9_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1856cfe5cbc9_29.action = .yes ∧ qualification check_1856cfe5cbc9_29 e = .yes :=
  review_iff check_1856cfe5cbc9_29 e
example : tests check_1856cfe5cbc9_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
