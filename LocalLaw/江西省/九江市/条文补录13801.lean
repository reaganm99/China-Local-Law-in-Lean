import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《九江市水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01909b7113bd3db3
原文节选
第五条（节选）　市、县（市、区）人民政府（管委会）应当加大投入，加强对山塘等小型农村水利工程和灌区末级渠系工程的整治，保障其安全正常运行。
适用语境与履行义务
-/
def check_100dfc0d8cc8_5 : Rule :=
  ⟨"市、县（市、区）人民政府（管委会）", "市、县（市、区）人民政府（管委会）", "", "加大投入，加强对山塘等小型农村水利工程和灌区末级渠系工程的整治，保障其安全正常运行", .duty⟩
theorem rule_100dfc0d8cc8_5 (e : Evidence) :
    review check_100dfc0d8cc8_5 e = outcome check_100dfc0d8cc8_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_100dfc0d8cc8_5.context = .yes ∧ e.party check_100dfc0d8cc8_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_100dfc0d8cc8_5.action = .yes ∧ qualification check_100dfc0d8cc8_5 e = .yes :=
  review_iff check_100dfc0d8cc8_5 e
example : tests check_100dfc0d8cc8_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《九江市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a903d265f94
原文节选
第二十九条（节选）　物业费的确定和调整应当由建设单位或者业主大会与物业服务人参考物业服务标准、服务规范及其信用评价情况，根据服务内容和水平、人力成本、物价成本等因素在物业服务合同中约定。
适用语境与履行义务
-/
def check_5bcb7bb5ae93_29 : Rule :=
  ⟨"物业费的确定和调整", "物业费的确定和调整", "", "由建设单位或者业主大会与物业服务人参考物业服务标准、服务规范及其信用评价情况，根据服务内容和水平、人力成本、物价成本等因素在物业服务合同中约定", .duty⟩
theorem rule_5bcb7bb5ae93_29 (e : Evidence) :
    review check_5bcb7bb5ae93_29 e = outcome check_5bcb7bb5ae93_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_5bcb7bb5ae93_29.context = .yes ∧ e.party check_5bcb7bb5ae93_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5bcb7bb5ae93_29.action = .yes ∧ qualification check_5bcb7bb5ae93_29 e = .yes :=
  review_iff check_5bcb7bb5ae93_29 e
example : tests check_5bcb7bb5ae93_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
