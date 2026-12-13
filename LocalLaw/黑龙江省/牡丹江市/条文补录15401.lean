import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《牡丹江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a143908c4511f4
原文节选
第十七条（节选）　在客运出租汽车经营服务方面，持续治理下列不文明行为：（一）未保持车容整洁；（二）拒载、议价、途中甩客、故意绕道行驶；（三）未经乘客同意搭载其他乘客；（四）不按照规定使用计价器、违规收费；（五）在飞机场、火车站、汽车客运站等客流集散地载客时不排队、不服从调度、违反规定在非指定区域揽客。
连续编号分项核对·列举事项的分项归属
-/
def check_dddb7f1c173c_17 : Rule :=
  ⟨"在客运出租汽车经营服务方面，持续治理下列不文明行为：", .candidate, ["未保持车容整洁", "拒载、议价、途中甩客、故意绕道行驶", "未经乘客同意搭载其他乘客", "不按照规定使用计价器、违规收费", "在飞机场、火车站、汽车客运站等客流集散地载客时不排队、不服从调度、违反规定在非指定区域揽客"]⟩
theorem rule_dddb7f1c173c_17 (e : Evidence) :
    confirmed check_dddb7f1c173c_17 e = true ↔ e.sameCase = true ∧ e.common check_dddb7f1c173c_17.head = .yes ∧
      (∃ s ∈ check_dddb7f1c173c_17.items, matched check_dddb7f1c173c_17 e s = true) ∧
      (requiresAll check_dddb7f1c173c_17.mode = true → ∀ s ∈ check_dddb7f1c173c_17.items, accounted check_dddb7f1c173c_17 e s = true) :=
  confirmed_iff check_dddb7f1c173c_17 e
set_option maxRecDepth 4096 in
example : tests check_dddb7f1c173c_17 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
