import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《张家口市地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc2466ea50b6f
原文节选
第二十一条（节选）　建设垃圾填埋场、矿山开采区等可能造成地下水污染的场地、设施，应当同时建设防渗等工程。
适用语境与履行义务
-/
def check_cbef9b900c60_21 : Rule :=
  ⟨"建设垃圾填埋场、矿山开采区等可能造成地下水污染的场地、设施", "建设垃圾填埋场、矿山开采区等可能造成地下水污染的场地、设施", "", "同时建设防渗等工程", .duty⟩
theorem rule_cbef9b900c60_21 (e : Evidence) :
    review check_cbef9b900c60_21 e = outcome check_cbef9b900c60_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_cbef9b900c60_21.context = .yes ∧ e.party check_cbef9b900c60_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cbef9b900c60_21.action = .yes ∧ qualification check_cbef9b900c60_21 e = .yes :=
  review_iff check_cbef9b900c60_21 e
example : tests check_cbef9b900c60_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《张家口市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a049a998d60d4
原文节选
第三条（节选）　安全生产工作应当以人为本，树牢安全发展理念，坚持安全第一、预防为主、综合治理的方针，坚持统筹发展和安全，从源头上防范化解重大安全风险。
适用语境与履行义务
-/
def check_6bddf5aebdfd_3 : Rule :=
  ⟨"安全生产工作", "安全生产工作", "", "以人为本，树牢安全发展理念，坚持安全第一、预防为主、综合治理的方针，坚持统筹发展和安全，从源头上防范化解重大安全风险", .duty⟩
theorem rule_6bddf5aebdfd_3 (e : Evidence) :
    review check_6bddf5aebdfd_3 e = outcome check_6bddf5aebdfd_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_6bddf5aebdfd_3.context = .yes ∧ e.party check_6bddf5aebdfd_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6bddf5aebdfd_3.action = .yes ∧ qualification check_6bddf5aebdfd_3 e = .yes :=
  review_iff check_6bddf5aebdfd_3 e
example : tests check_6bddf5aebdfd_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《张家口市烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746b6ca0a40ba3
原文节选
第六条（节选）　居民、村民和业主应当遵守公约。
适用语境与履行义务
-/
def check_cadff61806c5_6 : Rule :=
  ⟨"居民、村民和业主", "居民、村民和业主", "", "遵守公约", .duty⟩
theorem rule_cadff61806c5_6 (e : Evidence) :
    review check_cadff61806c5_6 e = outcome check_cadff61806c5_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_cadff61806c5_6.context = .yes ∧ e.party check_cadff61806c5_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cadff61806c5_6.action = .yes ∧ qualification check_cadff61806c5_6 e = .yes :=
  review_iff check_cadff61806c5_6 e
example : tests check_cadff61806c5_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
