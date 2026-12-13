import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《固原市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f6d288108bc
原文节选
第七条（节选）　环境卫生责任区的责任标准是：（一）保持环境卫生责任区整洁，无乱设摊、乱搭建、乱张贴、乱涂写、乱刻画、乱吊挂、乱堆放等行为；（二）环境卫生责任区无暴露垃圾、粪便、污水，无污迹、杂草，无渣土、积雪；（三）保持环境卫生设施整洁、完好。
列举事项的分项归属
-/
def check_e7fe43f9acce_7 : Rule :=
  ⟨"环境卫生责任区的责任标准是：", .candidate, ["保持环境卫生责任区整洁，无乱设摊、乱搭建、乱张贴、乱涂写、乱刻画、乱吊挂、乱堆放等行为", "环境卫生责任区无暴露垃圾、粪便、污水，无污迹、杂草，无渣土、积雪", "保持环境卫生设施整洁、完好"]⟩
theorem rule_e7fe43f9acce_7 (e : Evidence) :
    confirmed check_e7fe43f9acce_7 e = true ↔ e.sameCase = true ∧ e.common check_e7fe43f9acce_7.head = .yes ∧
      (∃ s ∈ check_e7fe43f9acce_7.items, matched check_e7fe43f9acce_7 e s = true) ∧
      (requiresAll check_e7fe43f9acce_7.mode = true → ∀ s ∈ check_e7fe43f9acce_7.items, accounted check_e7fe43f9acce_7 e s = true) :=
  confirmed_iff check_e7fe43f9acce_7 e
set_option maxRecDepth 4096 in
example : tests check_e7fe43f9acce_7 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
