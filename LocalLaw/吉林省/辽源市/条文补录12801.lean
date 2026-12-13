import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《辽源市杨木水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175fdac5b5518
原文节选
第十五条（节选）　县、区以及保护区、准保护区所在镇人民政府负责保护区、准保护区内的下列工作：（一）按照规定的标准规划厕所的设置，并对其进行监督管理；（二）收集、转运、无害化处理生活垃圾、污水；（三）对垃圾临时堆放场所采用技术措施，防止降雨和渗漏造成地下水污染。
列举事项的分项归属
-/
def check_84ac870ae1df_15 : Rule :=
  ⟨"县、区以及保护区、准保护区所在镇人民政府负责保护区、准保护区内的下列工作：", .candidate, ["按照规定的标准规划厕所的设置，并对其进行监督管理", "收集、转运、无害化处理生活垃圾、污水", "对垃圾临时堆放场所采用技术措施，防止降雨和渗漏造成地下水污染"]⟩
theorem rule_84ac870ae1df_15 (e : Evidence) :
    confirmed check_84ac870ae1df_15 e = true ↔ e.sameCase = true ∧ e.common check_84ac870ae1df_15.head = .yes ∧
      (∃ s ∈ check_84ac870ae1df_15.items, matched check_84ac870ae1df_15 e s = true) ∧
      (requiresAll check_84ac870ae1df_15.mode = true → ∀ s ∈ check_84ac870ae1df_15.items, accounted check_84ac870ae1df_15 e s = true) :=
  confirmed_iff check_84ac870ae1df_15 e
set_option maxRecDepth 4096 in
example : tests check_84ac870ae1df_15 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
