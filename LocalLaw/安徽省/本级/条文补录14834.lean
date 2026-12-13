import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《九华山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0117d746a74
原文节选
第二十六条（节选）　管委会应当根据保护环境和恢复生态的需要，对重要景区、景点实行定期封闭轮休。
适用语境与履行义务
-/
def check_e398a73395eb_26 : Rule :=
  ⟨"管委会", "管委会", "", "根据保护环境和恢复生态的需要，对重要景区、景点实行定期封闭轮休", .duty⟩
theorem rule_e398a73395eb_26 (e : Evidence) :
    review check_e398a73395eb_26 e = outcome check_e398a73395eb_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_e398a73395eb_26.context = .yes ∧ e.party check_e398a73395eb_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e398a73395eb_26.action = .yes ∧ qualification check_e398a73395eb_26 e = .yes :=
  review_iff check_e398a73395eb_26 e
example : tests check_e398a73395eb_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省促进战略性新兴产业集聚发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b4dab6e48
原文节选
第五十六条（节选）　对涉嫌违法的企业和人员财产处置，应当区分个人财产和企业法人财产、违法所得和合法财产、涉案人员个人财产和家庭成员财产，依法保护企业家的财产权。
适用语境与履行义务
-/
def check_7e7f5cd456b2_56 : Rule :=
  ⟨"对涉嫌违法的企业和人员财产处置", "对涉嫌违法的企业和人员财产处置", "", "区分个人财产和企业法人财产、违法所得和合法财产、涉案人员个人财产和家庭成员财产，依法保护企业家的财产权", .duty⟩
theorem rule_7e7f5cd456b2_56 (e : Evidence) :
    review check_7e7f5cd456b2_56 e = outcome check_7e7f5cd456b2_56.mode true ↔ e.sameEvent = true ∧
    e.applies check_7e7f5cd456b2_56.context = .yes ∧ e.party check_7e7f5cd456b2_56.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7e7f5cd456b2_56.action = .yes ∧ qualification check_7e7f5cd456b2_56 e = .yes :=
  review_iff check_7e7f5cd456b2_56 e
example : tests check_7e7f5cd456b2_56 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d018074535ec60c76
原文节选
第十二条（节选）　开采地下水应当遵循总量控制、优化配置的原则，并符合地下水开发利用规划和年度开采计划中确定的可采总量、井点总体布局、取水层位的要求，防止水体污染、水源枯竭以及地质灾害的发生。
适用语境与履行义务
-/
def check_d947b7882b46_12 : Rule :=
  ⟨"开采地下水", "开采地下水", "", "遵循总量控制、优化配置的原则，并符合地下水开发利用规划和年度开采计划中确定的可采总量、井点总体布局、取水层位的要求，防止水体污染、水源枯竭以及地质灾害的发生", .duty⟩
theorem rule_d947b7882b46_12 (e : Evidence) :
    review check_d947b7882b46_12 e = outcome check_d947b7882b46_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_d947b7882b46_12.context = .yes ∧ e.party check_d947b7882b46_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d947b7882b46_12.action = .yes ∧ qualification check_d947b7882b46_12 e = .yes :=
  review_iff check_d947b7882b46_12 e
example : tests check_d947b7882b46_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d018074535ec60c76
原文节选
第二十条（节选）　在地下水超采区内，县级以上人民政府应当严格控制开采地下水，并规划建设替代水源，采取科学措施，增加地下水的有效补给。
适用语境与履行义务
-/
def check_d947b7882b46_20 : Rule :=
  ⟨"在地下水超采区内", "县级以上人民政府", "", "严格控制开采地下水，并规划建设替代水源，采取科学措施，增加地下水的有效补给", .duty⟩
theorem rule_d947b7882b46_20 (e : Evidence) :
    review check_d947b7882b46_20 e = outcome check_d947b7882b46_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_d947b7882b46_20.context = .yes ∧ e.party check_d947b7882b46_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d947b7882b46_20.action = .yes ∧ qualification check_d947b7882b46_20 e = .yes :=
  review_iff check_d947b7882b46_20 e
example : tests check_d947b7882b46_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283dd2367d4d
原文节选
第二十三条（节选）　公共停车场（库）应当在便利位置设置供残疾人机动轮椅车停放的泊位。
适用语境与履行义务
-/
def check_aef7a980b8d3_23 : Rule :=
  ⟨"公共停车场（库）", "公共停车场（库）", "", "在便利位置设置供残疾人机动轮椅车停放的泊位", .duty⟩
theorem rule_aef7a980b8d3_23 (e : Evidence) :
    review check_aef7a980b8d3_23 e = outcome check_aef7a980b8d3_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_aef7a980b8d3_23.context = .yes ∧ e.party check_aef7a980b8d3_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aef7a980b8d3_23.action = .yes ∧ qualification check_aef7a980b8d3_23 e = .yes :=
  review_iff check_aef7a980b8d3_23 e
example : tests check_aef7a980b8d3_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b301d7a9e
原文节选
第十八条（节选）　对在技术市场管理和技术交易工作中作出突出贡献的单位和个人，政府或者主管部门应当给予表彰奖励。
适用语境与履行义务
-/
def check_ddacd40fa304_18 : Rule :=
  ⟨"对在技术市场管理和技术交易工作中作出突出贡献的单位和个人", "政府或者主管部门", "", "给予表彰奖励", .duty⟩
theorem rule_ddacd40fa304_18 (e : Evidence) :
    review check_ddacd40fa304_18 e = outcome check_ddacd40fa304_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_ddacd40fa304_18.context = .yes ∧ e.party check_ddacd40fa304_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ddacd40fa304_18.action = .yes ∧ qualification check_ddacd40fa304_18 e = .yes :=
  review_iff check_ddacd40fa304_18 e
example : tests check_ddacd40fa304_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
