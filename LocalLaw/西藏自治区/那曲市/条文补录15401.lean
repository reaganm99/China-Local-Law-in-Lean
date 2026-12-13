import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《那曲市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f16b5303713d8
原文节选
第五十四条（节选）　市人民代表大会专门委员会、常务委员会工作机构开展立法调研，通过下列方式发挥各级人民代表大会代表的作用：（一）就地方性法规草案或者草案修改稿征求意见；（二）邀请有关领域、行业代表参与立法调研，听取意见；（三）组织有关代表听取人民群众意见；（四）其他方式。
连续编号分项核对·列举事项的分项归属
-/
def check_ad4a4313dbf9_54 : Rule :=
  ⟨"市人民代表大会专门委员会、常务委员会工作机构开展立法调研，通过下列方式发挥各级人民代表大会代表的作用：", .candidate, ["就地方性法规草案或者草案修改稿征求意见", "邀请有关领域、行业代表参与立法调研，听取意见", "组织有关代表听取人民群众意见", "其他方式"]⟩
theorem rule_ad4a4313dbf9_54 (e : Evidence) :
    confirmed check_ad4a4313dbf9_54 e = true ↔ e.sameCase = true ∧ e.common check_ad4a4313dbf9_54.head = .yes ∧
      (∃ s ∈ check_ad4a4313dbf9_54.items, matched check_ad4a4313dbf9_54 e s = true) ∧
      (requiresAll check_ad4a4313dbf9_54.mode = true → ∀ s ∈ check_ad4a4313dbf9_54.items, accounted check_ad4a4313dbf9_54 e s = true) :=
  confirmed_iff check_ad4a4313dbf9_54 e
set_option maxRecDepth 4096 in
example : tests check_ad4a4313dbf9_54 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
