import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《厦门市人民代表大会代表建议、批评和意见办理办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfd4d1650350
原文节选
第七条（节选）　代表建议、批评和意见在提出、交办、承办和答复过程中，涉及国家秘密、工作秘密、商业秘密和个人隐私的，代表和相关单位应当严格遵守有关法律和规定，做好保密工作。
同一主体整组行为的履行义务
-/
def check_f8b6c7fc22d6_7 : Rule :=
  ⟨"代表建议、批评和意见在提出、交办、承办和答复过程中，涉及国家秘密、工作秘密、商业秘密和个人隐私的", "代表和相关单位", "", "严格遵守有关法律和规定，做好保密工作", .duty⟩
theorem rule_f8b6c7fc22d6_7 (e : Evidence) :
    review check_f8b6c7fc22d6_7 e = outcome check_f8b6c7fc22d6_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_f8b6c7fc22d6_7.context = .yes ∧ e.party check_f8b6c7fc22d6_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f8b6c7fc22d6_7.action = .yes ∧ qualification check_f8b6c7fc22d6_7 e = .yes :=
  review_iff check_f8b6c7fc22d6_7 e
example : tests check_f8b6c7fc22d6_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《厦门市海洋生态环境保护规定》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18540f8a02eb1
原文节选
第二十六条（节选）　船舶发生事故，造成或者可能造成海洋环境重大污染的，海事管理机构有权采取清除、打捞或者拖航等应急处置措施，避免或者减少污染损害；
同一主体整组行为的行使权利
-/
def check_e3ad5a99602b_26 : Rule :=
  ⟨"船舶发生事故，造成或者可能造成海洋环境重大污染的", "海事管理机构", "", "采取清除、打捞或者拖航等应急处置措施，避免或者减少污染损害", .right⟩
theorem rule_e3ad5a99602b_26 (e : Evidence) :
    review check_e3ad5a99602b_26 e = outcome check_e3ad5a99602b_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_e3ad5a99602b_26.context = .yes ∧ e.party check_e3ad5a99602b_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e3ad5a99602b_26.action = .yes ∧ qualification check_e3ad5a99602b_26 e = .yes :=
  review_iff check_e3ad5a99602b_26 e
example : tests check_e3ad5a99602b_26 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
