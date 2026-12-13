import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《怀化市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bfdc4c2d0566
原文节选
第六条（节选）　传统村落所在地村民委员会应当做好下列工作:（一）宣传传统村落保护的相关法律法规和保护知识，参与编制、实施传统村落保护发展规划;（二）依法组织村民会议或者村民代表会议将保护事项纳入村规民约，指导、督促村民按照保护要求合理使用传统建筑;（三）收集、保护已经坍塌、散落的传统建筑构件，对有损毁危险的传统建筑进行登记，并及时向乡（镇）人民政府报告;（四）成立志愿保护队伍，加强日常保护和消防安全巡查，对违反传统村落保护规定的行为进行劝阻、制止，并及时向乡（镇）人民政府报告；（五）组织、指导村民在传统村落内开展民俗文化和经营活动；（六）法律法规规定的其他工作。
连续编号分项核对·逐项要求的履行记录
-/
def check_d9d0476b263e_6 : Rule :=
  ⟨"传统村落所在地村民委员会应当做好下列工作:", .duty, ["宣传传统村落保护的相关法律法规和保护知识，参与编制、实施传统村落保护发展规划", "依法组织村民会议或者村民代表会议将保护事项纳入村规民约，指导、督促村民按照保护要求合理使用传统建筑", "收集、保护已经坍塌、散落的传统建筑构件，对有损毁危险的传统建筑进行登记，并及时向乡（镇）人民政府报告", "成立志愿保护队伍，加强日常保护和消防安全巡查，对违反传统村落保护规定的行为进行劝阻、制止，并及时向乡（镇）人民政府报告", "组织、指导村民在传统村落内开展民俗文化和经营活动", "法律法规规定的其他工作"]⟩
theorem rule_d9d0476b263e_6 (e : Evidence) :
    confirmed check_d9d0476b263e_6 e = true ↔ e.sameCase = true ∧ e.common check_d9d0476b263e_6.head = .yes ∧
      (∃ s ∈ check_d9d0476b263e_6.items, matched check_d9d0476b263e_6 e s = true) ∧
      (requiresAll check_d9d0476b263e_6.mode = true → ∀ s ∈ check_d9d0476b263e_6.items, accounted check_d9d0476b263e_6 e s = true) :=
  confirmed_iff check_d9d0476b263e_6 e
set_option maxRecDepth 4096 in
example : tests check_d9d0476b263e_6 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

end LocalLaw.Supplement
