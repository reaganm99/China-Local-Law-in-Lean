import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《博尔塔拉蒙古自治州人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f3aa973782e91
原文节选
第十三条（节选）　常务委员会举行会议时，下列人员列席会议：（一）自治州人民政府州长或者一位副州长，自治州监察委员会主任或者一位副主任，自治州中级人民法院院长，自治州人民检察院检察长；自治州人民政府有关部门负责人；（二）不是常务委员会组成人员的与议题有关的专门委员会组成人员，常务委员会副秘书长、办事机构和工作机构负责人；（三）根据需要邀请的全国人民代表大会代表、自治区人民代表大会代表、自治州人民代表大会代表，乡镇人大主席；（四）主任会议决定的其他有关人员。
连续编号分项核对·列举事项的分项归属
-/
def check_f49b044c4245_13 : Rule :=
  ⟨"常务委员会举行会议时，下列人员列席会议：", .candidate, ["自治州人民政府州长或者一位副州长，自治州监察委员会主任或者一位副主任，自治州中级人民法院院长，自治州人民检察院检察长；自治州人民政府有关部门负责人", "不是常务委员会组成人员的与议题有关的专门委员会组成人员，常务委员会副秘书长、办事机构和工作机构负责人", "根据需要邀请的全国人民代表大会代表、自治区人民代表大会代表、自治州人民代表大会代表，乡镇人大主席", "主任会议决定的其他有关人员"]⟩
theorem rule_f49b044c4245_13 (e : Evidence) :
    confirmed check_f49b044c4245_13 e = true ↔ e.sameCase = true ∧ e.common check_f49b044c4245_13.head = .yes ∧
      (∃ s ∈ check_f49b044c4245_13.items, matched check_f49b044c4245_13 e s = true) ∧
      (requiresAll check_f49b044c4245_13.mode = true → ∀ s ∈ check_f49b044c4245_13.items, accounted check_f49b044c4245_13 e s = true) :=
  confirmed_iff check_f49b044c4245_13 e
set_option maxRecDepth 4096 in
example : tests check_f49b044c4245_13 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
