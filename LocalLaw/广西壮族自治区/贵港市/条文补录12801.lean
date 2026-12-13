import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《贵港市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f530e8f510b0f
原文节选
第二条（节选）　本条例适用于本市下列区域内户外广告和招牌的设置及其监督管理活动：（一）市辖区的建成区；（二）县（市）人民政府所在地城区；（三）乡（镇）人民政府、街道办事处所在地建成区；（四）工业园区、西江教育园区等其他实行城市化管理的区域，具体范围由市、县（市）人民政府划定并公布。
列举事项的分项归属
-/
def check_25818a237a10_2 : Rule :=
  ⟨"本条例适用于本市下列区域内户外广告和招牌的设置及其监督管理活动：", .candidate, ["市辖区的建成区", "县（市）人民政府所在地城区", "乡（镇）人民政府、街道办事处所在地建成区", "工业园区、西江教育园区等其他实行城市化管理的区域，具体范围由市、县（市）人民政府划定并公布"]⟩
theorem rule_25818a237a10_2 (e : Evidence) :
    confirmed check_25818a237a10_2 e = true ↔ e.sameCase = true ∧ e.common check_25818a237a10_2.head = .yes ∧
      (∃ s ∈ check_25818a237a10_2.items, matched check_25818a237a10_2 e s = true) ∧
      (requiresAll check_25818a237a10_2.mode = true → ∀ s ∈ check_25818a237a10_2.items, accounted check_25818a237a10_2 e s = true) :=
  confirmed_iff check_25818a237a10_2 e
set_option maxRecDepth 4096 in
example : tests check_25818a237a10_2 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
