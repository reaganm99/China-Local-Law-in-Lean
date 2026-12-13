import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《黄南藏族自治州传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191b570d9b15712
原文节选
第六条（节选）　传统村落所在地村民委员会依法开展下列工作：（一）按照法律、法规和传统村落保护的要求，做好传统村落保护宣传工作，增强村民传统村落保护意识；（二）组织村民依法将传统村落保护事项纳入村规民约，督促村民依法保护文物、非物质文化遗产，合理使用传统建筑；（三）对违反传统村落保护规定的行为进行劝阻，并向乡（镇）人民政府或者县（市）人民政府有关部门报告；（四）发现文物、传统建筑有损毁危险的，及时登记并向乡（镇）人民政府或者县（市）人民政府有关部门报告；（五）确定消防安全管理人，组织村民开展消防安全巡查，做好消防安全工作；（六）协助有关部门、乡（镇）人民政府开展传统村落相关资料收集整理、调查统计和管理工作；（七）做好传统村落保护发展的其他工作。
连续编号分项核对·列举事项的分项归属
-/
def check_7bc50d582a7c_6 : Rule :=
  ⟨"传统村落所在地村民委员会依法开展下列工作：", .candidate, ["按照法律、法规和传统村落保护的要求，做好传统村落保护宣传工作，增强村民传统村落保护意识", "组织村民依法将传统村落保护事项纳入村规民约，督促村民依法保护文物、非物质文化遗产，合理使用传统建筑", "对违反传统村落保护规定的行为进行劝阻，并向乡（镇）人民政府或者县（市）人民政府有关部门报告", "发现文物、传统建筑有损毁危险的，及时登记并向乡（镇）人民政府或者县（市）人民政府有关部门报告", "确定消防安全管理人，组织村民开展消防安全巡查，做好消防安全工作", "协助有关部门、乡（镇）人民政府开展传统村落相关资料收集整理、调查统计和管理工作", "做好传统村落保护发展的其他工作"]⟩
theorem rule_7bc50d582a7c_6 (e : Evidence) :
    confirmed check_7bc50d582a7c_6 e = true ↔ e.sameCase = true ∧ e.common check_7bc50d582a7c_6.head = .yes ∧
      (∃ s ∈ check_7bc50d582a7c_6.items, matched check_7bc50d582a7c_6 e s = true) ∧
      (requiresAll check_7bc50d582a7c_6.mode = true → ∀ s ∈ check_7bc50d582a7c_6.items, accounted check_7bc50d582a7c_6 e s = true) :=
  confirmed_iff check_7bc50d582a7c_6 e
set_option maxRecDepth 4096 in
example : tests check_7bc50d582a7c_6 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
