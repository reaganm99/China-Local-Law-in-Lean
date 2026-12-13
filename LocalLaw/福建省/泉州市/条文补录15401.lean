import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《泉州市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a05f397317441
原文节选
第十五条（节选）　任何组织和个人不得实施以下行为：（一）超越权限查询、使用社会信用信息；（二）窃取、篡改、虚构、隐匿或者违规删除社会信用信息；（三）泄露未经授权公开的社会信用信息；（四）违反规定获取或者出售社会信用信息；（五）法律、法规禁止的其他行为。
连续编号分项核对·列举禁令的行为命中
-/
def check_c3f7e276aea0_15 : Rule :=
  ⟨"任何组织和个人不得实施以下行为：", .prohibited, ["超越权限查询、使用社会信用信息", "窃取、篡改、虚构、隐匿或者违规删除社会信用信息", "泄露未经授权公开的社会信用信息", "违反规定获取或者出售社会信用信息", "法律、法规禁止的其他行为"]⟩
theorem rule_c3f7e276aea0_15 (e : Evidence) :
    confirmed check_c3f7e276aea0_15 e = true ↔ e.sameCase = true ∧ e.common check_c3f7e276aea0_15.head = .yes ∧
      (∃ s ∈ check_c3f7e276aea0_15.items, matched check_c3f7e276aea0_15 e s = true) ∧
      (requiresAll check_c3f7e276aea0_15.mode = true → ∀ s ∈ check_c3f7e276aea0_15.items, accounted check_c3f7e276aea0_15 e s = true) :=
  confirmed_iff check_c3f7e276aea0_15 e
set_option maxRecDepth 4096 in
example : tests check_c3f7e276aea0_15 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
