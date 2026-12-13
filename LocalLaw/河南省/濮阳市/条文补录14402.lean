import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《濮阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e36c3ba4eca
原文节选
第十九条（节选）　倡导健康文明、绿色环保生活方式：（一）低碳生活，节约水、电、气、暖等公共资源；（二）绿色出行，优先选择步行、骑行或者乘坐公共交通工具；（三）移风易俗，文明节俭办理婚丧祭贺等事宜；（四）倡导全民阅读，建设书香社会；（五）尊重劳动，热爱劳动，弘扬艰苦朴素、勤俭节约的优良传统。
列举事项的分项归属
-/
def check_1c24497c05ff_19 : Rule :=
  ⟨"倡导健康文明、绿色环保生活方式：", .candidate, ["低碳生活，节约水、电、气、暖等公共资源", "绿色出行，优先选择步行、骑行或者乘坐公共交通工具", "移风易俗，文明节俭办理婚丧祭贺等事宜", "倡导全民阅读，建设书香社会", "尊重劳动，热爱劳动，弘扬艰苦朴素、勤俭节约的优良传统"]⟩
theorem rule_1c24497c05ff_19 (e : Evidence) :
    confirmed check_1c24497c05ff_19 e = true ↔ e.sameCase = true ∧ e.common check_1c24497c05ff_19.head = .yes ∧
      (∃ s ∈ check_1c24497c05ff_19.items, matched check_1c24497c05ff_19 e s = true) ∧
      (requiresAll check_1c24497c05ff_19.mode = true → ∀ s ∈ check_1c24497c05ff_19.items, accounted check_1c24497c05ff_19 e s = true) :=
  confirmed_iff check_1c24497c05ff_19 e
set_option maxRecDepth 4096 in
example : tests check_1c24497c05ff_19 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
