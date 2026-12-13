import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《吉林省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ade61b526246
原文节选
第二十四条（节选）　（二）不得强占、损坏公共设施和侵占公私财物；
同一事项的主体范围与禁止行为
-/
def check_2a25dc7ad2b1_24 : Rule :=
  ⟨"（二）", "依原条核实的行为主体或事项", "", "强占、损坏公共设施和侵占公私财物", .ban⟩
theorem rule_2a25dc7ad2b1_24 (e : Evidence) :
    review check_2a25dc7ad2b1_24 e = outcome check_2a25dc7ad2b1_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_2a25dc7ad2b1_24.context = .yes ∧ e.party check_2a25dc7ad2b1_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2a25dc7ad2b1_24.action = .yes ∧ qualification check_2a25dc7ad2b1_24 e = .yes :=
  review_iff check_2a25dc7ad2b1_24 e
example : tests check_2a25dc7ad2b1_24 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《吉林省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019665c0d9467107
原文节选
第四十六条（节选）　（四）能源、通信主管部门应当做好电力、通信应急保障工作，保证气象灾害应急处置期间的电力、通信畅通，组织有关单位抢修被破坏的电力、通信等公共设施；
同一事项的主体范围与履行义务
-/
def check_fa80754e2ce7_46 : Rule :=
  ⟨"依原条确定的共同前提与适用范围", "（四）能源、通信主管部门", "", "做好电力、通信应急保障工作，保证气象灾害应急处置期间的电力、通信畅通，组织有关单位抢修被破坏的电力、通信等公共设施", .duty⟩
theorem rule_fa80754e2ce7_46 (e : Evidence) :
    review check_fa80754e2ce7_46 e = outcome check_fa80754e2ce7_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_fa80754e2ce7_46.context = .yes ∧ e.party check_fa80754e2ce7_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fa80754e2ce7_46.action = .yes ∧ qualification check_fa80754e2ce7_46 e = .yes :=
  review_iff check_fa80754e2ce7_46 e
example : tests check_fa80754e2ce7_46 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eabe1ed2412c
原文节选
第十九条（节选）　城市人民政府征收的城市基础设施配套费中的消防设施建设费，应当全部用于公共消防设施建设和维护。
同一事项的主体范围与履行义务
-/
def check_25a3e998ed82_19 : Rule :=
  ⟨"城市人民政府征收的城市基础设施配套费中的消防设施建设费", "依原条核实的行为主体或事项", "", "全部用于公共消防设施建设和维护", .duty⟩
theorem rule_25a3e998ed82_19 (e : Evidence) :
    review check_25a3e998ed82_19 e = outcome check_25a3e998ed82_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_25a3e998ed82_19.context = .yes ∧ e.party check_25a3e998ed82_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_25a3e998ed82_19.action = .yes ∧ qualification check_25a3e998ed82_19 e = .yes :=
  review_iff check_25a3e998ed82_19 e
example : tests check_25a3e998ed82_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eabe1ed2412c
原文节选
第二十三条（节选）　同一建筑物由两个以上单位管理或者使用的，各单位应当书面明确各方的消防安全责任并确定责任人，对共用的疏散通道、安全出口、建筑消防设施和消防车通道进行统一管理。
同一事项的主体范围与履行义务
-/
def check_25a3e998ed82_23 : Rule :=
  ⟨"同一建筑物由两个以上单位管理或者使用的", "各单位", "书面", "明确各方的消防安全责任并确定责任人，对共用的疏散通道、安全出口、建筑消防设施和消防车通道进行统一管理", .duty⟩
theorem rule_25a3e998ed82_23 (e : Evidence) :
    review check_25a3e998ed82_23 e = outcome check_25a3e998ed82_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_25a3e998ed82_23.context = .yes ∧ e.party check_25a3e998ed82_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_25a3e998ed82_23.action = .yes ∧ qualification check_25a3e998ed82_23 e = .yes :=
  review_iff check_25a3e998ed82_23 e
example : tests check_25a3e998ed82_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《吉林省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eabe1ed2412c
原文节选
第二十九条（节选）　消防设施检测、消防安全监测等消防技术服务机构应当依法获得相应的资质；
同一事项的主体范围与履行义务
-/
def check_25a3e998ed82_29 : Rule :=
  ⟨"依原条确定的共同前提与适用范围", "消防设施检测、消防安全监测等消防技术服务机构", "依法", "获得相应的资质", .duty⟩
theorem rule_25a3e998ed82_29 (e : Evidence) :
    review check_25a3e998ed82_29 e = outcome check_25a3e998ed82_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_25a3e998ed82_29.context = .yes ∧ e.party check_25a3e998ed82_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_25a3e998ed82_29.action = .yes ∧ qualification check_25a3e998ed82_29 e = .yes :=
  review_iff check_25a3e998ed82_29 e
example : tests check_25a3e998ed82_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《吉林省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eabe1ed2412c
原文节选
第五十四条（节选）　公安机关消防机构、公安派出所在消防监督检查中发现城乡消防安全布局、公共消防设施不符合消防安全要求，或者发现本地区存在影响公共安全的重大火灾隐患的，应当由公安机关书面报告本级人民政府。
同一事项的主体范围与履行义务
-/
def check_25a3e998ed82_54 : Rule :=
  ⟨"公安机关消防机构、公安派出所在消防监督检查中发现城乡消防安全布局、公共消防设施不符合消防安全要求，或者发现本地区存在影响公共安全的重大火灾隐患的", "依原条核实的行为主体或事项", "", "由公安机关书面报告本级人民政府", .duty⟩
theorem rule_25a3e998ed82_54 (e : Evidence) :
    review check_25a3e998ed82_54 e = outcome check_25a3e998ed82_54.mode true ↔ e.sameEvent = true ∧
    e.applies check_25a3e998ed82_54.context = .yes ∧ e.party check_25a3e998ed82_54.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_25a3e998ed82_54.action = .yes ∧ qualification check_25a3e998ed82_54 e = .yes :=
  review_iff check_25a3e998ed82_54 e
example : tests check_25a3e998ed82_54 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e305292204
原文节选
第十条（节选）　（五）日供水量一千吨以上（或者供水人口在一万人以上）的集中式供水单位应当配备水质检测人员和水质检测仪器设备；
同一事项的主体范围与履行义务
-/
def check_b95ea75c776f_10 : Rule :=
  ⟨"依原条确定的共同前提与适用范围", "（五）日供水量一千吨以上（或者供水人口在一万人以上）的集中式供水单位", "", "配备水质检测人员和水质检测仪器设备", .duty⟩
theorem rule_b95ea75c776f_10 (e : Evidence) :
    review check_b95ea75c776f_10 e = outcome check_b95ea75c776f_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_b95ea75c776f_10.context = .yes ∧ e.party check_b95ea75c776f_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b95ea75c776f_10.action = .yes ∧ qualification check_b95ea75c776f_10 e = .yes :=
  review_iff check_b95ea75c776f_10 e
example : tests check_b95ea75c776f_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a228017ac6a7bf830d3d
原文节选
第二十一条（节选）　在铁路线路安全保护区的邻近区域内采用彩钢瓦、铁皮、塑料薄膜等轻质材料搭建板房、彩钢棚、塑料大棚或者悬挂广告牌（匾）等，其所有权人、管理人或者使用权人应当加强管理，采取必要的安全防护措施，防止因掉落、脱落影响铁路运输安全。
同一事项的主体范围与履行义务
-/
def check_72b5d14dd88c_21 : Rule :=
  ⟨"在铁路线路安全保护区的邻近区域内采用彩钢瓦、铁皮、塑料薄膜等轻质材料搭建板房、彩钢棚、塑料大棚或者悬挂广告牌（匾）等", "其所有权人、管理人或者使用权人", "", "加强管理，采取必要的安全防护措施，防止因掉落、脱落影响铁路运输安全", .duty⟩
theorem rule_72b5d14dd88c_21 (e : Evidence) :
    review check_72b5d14dd88c_21 e = outcome check_72b5d14dd88c_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_72b5d14dd88c_21.context = .yes ∧ e.party check_72b5d14dd88c_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_72b5d14dd88c_21.action = .yes ∧ qualification check_72b5d14dd88c_21 e = .yes :=
  review_iff check_72b5d14dd88c_21 e
example : tests check_72b5d14dd88c_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省陆生野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a20791f51e6
原文节选
第十六条（节选）　（三）履行饲养、管护、救治义务，不得虐待陆生野生动物；
同一事项的主体范围与禁止行为
-/
def check_47e0ed5558c2_16 : Rule :=
  ⟨"（三）履行饲养、管护、救治义务", "依原条核实的行为主体或事项", "", "虐待陆生野生动物", .ban⟩
theorem rule_47e0ed5558c2_16 (e : Evidence) :
    review check_47e0ed5558c2_16 e = outcome check_47e0ed5558c2_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_47e0ed5558c2_16.context = .yes ∧ e.party check_47e0ed5558c2_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_47e0ed5558c2_16.action = .yes ∧ qualification check_47e0ed5558c2_16 e = .yes :=
  review_iff check_47e0ed5558c2_16 e
example : tests check_47e0ed5558c2_16 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《吉林省高句丽王城、王陵及贵族墓葬保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3757312a7
原文节选
第十五条（节选）　（二）不得擅自搭建各种建筑物、构筑物；
同一事项的主体范围与禁止行为
-/
def check_37f9f0266aea_15 : Rule :=
  ⟨"（二）", "依原条核实的行为主体或事项", "擅自", "搭建各种建筑物、构筑物", .ban⟩
theorem rule_37f9f0266aea_15 (e : Evidence) :
    review check_37f9f0266aea_15 e = outcome check_37f9f0266aea_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_37f9f0266aea_15.context = .yes ∧ e.party check_37f9f0266aea_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_37f9f0266aea_15.action = .yes ∧ qualification check_37f9f0266aea_15 e = .yes :=
  review_iff check_37f9f0266aea_15 e
example : tests check_37f9f0266aea_15 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .noSuchAct, .pending] := by rfl

end LocalLaw.Supplement
