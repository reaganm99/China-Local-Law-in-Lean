import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《河池市秸秆露天焚烧管理和综合利用规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b2af42934ebd
原文节选
第十八条（节选）　市、县（区）人民政府应当根据本地秸秆综合利用产业化发展的需要，将下列事项纳入政策支持范围：（一）建设秸秆收贮中心、点（站）；（二）秸秆收割、打捆、运输等作业；（三）购置秸秆综合利用设备；（四）研究、开发和推广秸秆综合利用新技术、新工艺和新设备；（五）其他需要政策支持的。
列举事项的分项归属
-/
def check_fff945b99c09_18 : Rule :=
  ⟨"市、县（区）人民政府应当根据本地秸秆综合利用产业化发展的需要，将下列事项纳入政策支持范围：", .candidate, ["建设秸秆收贮中心、点（站）", "秸秆收割、打捆、运输等作业", "购置秸秆综合利用设备", "研究、开发和推广秸秆综合利用新技术、新工艺和新设备", "其他需要政策支持的"]⟩
theorem rule_fff945b99c09_18 (e : Evidence) :
    confirmed check_fff945b99c09_18 e = true ↔ e.sameCase = true ∧ e.common check_fff945b99c09_18.head = .yes ∧
      (∃ s ∈ check_fff945b99c09_18.items, matched check_fff945b99c09_18 e s = true) ∧
      (requiresAll check_fff945b99c09_18.mode = true → ∀ s ∈ check_fff945b99c09_18.items, accounted check_fff945b99c09_18 e s = true) :=
  confirmed_iff check_fff945b99c09_18 e
set_option maxRecDepth 4096 in
example : tests check_fff945b99c09_18 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
