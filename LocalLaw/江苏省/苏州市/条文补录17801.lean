import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《苏州市中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca9e950b17
原文节选
第十条（节选）　学校教职员应当遵守法律、法规和职业道德、工作纪律，认真履行工作职责，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_a34320c337fa_10 : Rule :=
  ⟨"学校教职员", "本分句依上下文确定的适用主体", "", "遵守法律、法规和职业道德、工作纪律，认真履行工作职责", .duty⟩
theorem rule_a34320c337fa_10 (e : Evidence) :
    review check_a34320c337fa_10 e = outcome check_a34320c337fa_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_a34320c337fa_10.context = .yes ∧ e.party check_a34320c337fa_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a34320c337fa_10.action = .yes ∧ qualification check_a34320c337fa_10 e = .yes :=
  review_iff check_a34320c337fa_10 e
example : tests check_a34320c337fa_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《苏州市公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a69fd79e4
原文节选
第三十六条（节选）　高速公路路政管理机构发现违反本条第一款、第二款规定的行为，应当予以制止。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_730129860432_36 : Rule :=
  ⟨"高速公路路政管理机构发现违反本条第一款、第二款规定的行为，", "本分句依上下文确定的适用主体", "", "予以制止", .duty⟩
theorem rule_730129860432_36 (e : Evidence) :
    review check_730129860432_36 e = outcome check_730129860432_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_730129860432_36.context = .yes ∧ e.party check_730129860432_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_730129860432_36.action = .yes ∧ qualification check_730129860432_36 e = .yes :=
  review_iff check_730129860432_36 e
example : tests check_730129860432_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《苏州市献血条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a54ef814060
原文节选
第十八条（节选）　公民可以参加所在单位组织的献血活动，
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_c99da1dd989b_18 : Rule :=
  ⟨"本条适用范围与共同条件", "公民", "", "参加所在单位组织的献血活动", .choice⟩
theorem rule_c99da1dd989b_18 (e : Evidence) :
    review check_c99da1dd989b_18 e = outcome check_c99da1dd989b_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_c99da1dd989b_18.context = .yes ∧ e.party check_c99da1dd989b_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c99da1dd989b_18.action = .yes ∧ qualification check_c99da1dd989b_18 e = .yes :=
  review_iff check_c99da1dd989b_18 e
example : tests check_c99da1dd989b_18 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《苏州市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f1861af20604
原文节选
第四十一条（节选）　当事人对道路交通事故损害赔偿不能达成一致意见的，可以请求公安机关交通管理部门调解，
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_8c99fac24514_41 : Rule :=
  ⟨"当事人对道路交通事故损害赔偿不能达成一致意见的，", "本分句依上下文确定的适用主体", "", "请求公安机关交通管理部门调解", .choice⟩
theorem rule_8c99fac24514_41 (e : Evidence) :
    review check_8c99fac24514_41 e = outcome check_8c99fac24514_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_8c99fac24514_41.context = .yes ∧ e.party check_8c99fac24514_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8c99fac24514_41.action = .yes ∧ qualification check_8c99fac24514_41 e = .yes :=
  review_iff check_8c99fac24514_41 e
example : tests check_8c99fac24514_41 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
