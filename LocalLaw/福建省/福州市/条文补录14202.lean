import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《福州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bca3d44752c4
原文节选
第五条（节选）　市人民代表大会会议举行前，常务委员会负责准备下列事项：（一）提出会议议程草案；（二）提出主席团和秘书长名单草案；（三）决定列席会议人员方案；（四）根据需要，提出市人民代表大会计划和预算审查委员会、议案审查委员会等专门委员会成员名单草案；（五）根据需要，听取和审议常务委员会代表资格审查委员会关于市人民代表大会代表资格的审查报告；（六）听取会议安排意见的报告；（七）审议常务委员会工作报告稿；（八）审议上一次市人民代表大会会议主席团交付常务委员会或者专门委员会审议的代表提出的议案办理情况的报告；（九）审议上一次市人民代表大会会议代表建议、批评和意见办理情况的报告；（十）其他事项。
列举事项的分项归属
-/
def check_89354d4785b3_5 : Rule :=
  ⟨"市人民代表大会会议举行前，常务委员会负责准备下列事项：", .candidate, ["提出会议议程草案", "提出主席团和秘书长名单草案", "决定列席会议人员方案", "根据需要，提出市人民代表大会计划和预算审查委员会、议案审查委员会等专门委员会成员名单草案", "根据需要，听取和审议常务委员会代表资格审查委员会关于市人民代表大会代表资格的审查报告", "听取会议安排意见的报告", "审议常务委员会工作报告稿", "审议上一次市人民代表大会会议主席团交付常务委员会或者专门委员会审议的代表提出的议案办理情况的报告", "审议上一次市人民代表大会会议代表建议、批评和意见办理情况的报告", "其他事项"]⟩
theorem rule_89354d4785b3_5 (e : Evidence) :
    confirmed check_89354d4785b3_5 e = true ↔ e.sameCase = true ∧ e.common check_89354d4785b3_5.head = .yes ∧
      (∃ s ∈ check_89354d4785b3_5.items, matched check_89354d4785b3_5 e s = true) ∧
      (requiresAll check_89354d4785b3_5.mode = true → ∀ s ∈ check_89354d4785b3_5.items, accounted check_89354d4785b3_5 e s = true) :=
  confirmed_iff check_89354d4785b3_5 e
set_option maxRecDepth 4096 in
example : tests check_89354d4785b3_5 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
