import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《达州市传统村落保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019406303f82210f
原文节选
第三十五条（节选）　传统村落所在地村民委员会主要承担以下工作：（一）组织制定村规民约，宣传、指导、督促村民按照传统村落保护的要求，合理使用传统建筑；（二）收集、保护已经坍塌、散落的传统建筑构件，对有损毁危险的传统建筑、不可移动文物及时登记并向乡（镇）人民政府报告；（三）对违反传统村落保护与利用规划的行为进行劝阻和制止，并及时向乡（镇）人民政府报告。
连续编号分项核对·列举事项的分项归属
-/
def check_d2db3588535e_35 : Rule :=
  ⟨"传统村落所在地村民委员会主要承担以下工作：", .candidate, ["组织制定村规民约，宣传、指导、督促村民按照传统村落保护的要求，合理使用传统建筑", "收集、保护已经坍塌、散落的传统建筑构件，对有损毁危险的传统建筑、不可移动文物及时登记并向乡（镇）人民政府报告", "对违反传统村落保护与利用规划的行为进行劝阻和制止，并及时向乡（镇）人民政府报告"]⟩
theorem rule_d2db3588535e_35 (e : Evidence) :
    confirmed check_d2db3588535e_35 e = true ↔ e.sameCase = true ∧ e.common check_d2db3588535e_35.head = .yes ∧
      (∃ s ∈ check_d2db3588535e_35.items, matched check_d2db3588535e_35 e s = true) ∧
      (requiresAll check_d2db3588535e_35.mode = true → ∀ s ∈ check_d2db3588535e_35.items, accounted check_d2db3588535e_35 e s = true) :=
  confirmed_iff check_d2db3588535e_35 e
set_option maxRecDepth 4096 in
example : tests check_d2db3588535e_35 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《达州市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a153ac902d3ae7
原文节选
第三条（节选）　本条例所称违法建设，是指违反国土空间规划有关法律、法规规定建设的行为和建（构）筑物，包括下列情形：（一）未取得建设工程规划许可证或者未按照建设工程规划许可的内容进行建设的；（二）未取得乡村建设规划许可证或者未按照乡村建设规划许可的内容进行建设的；（三）未经批准进行临时建设或者未按照批准内容进行临时建设的；（四）临时建（构）筑物超过批准期限不拆除的；（五）其他违反国土空间规划有关法律、法规规定的。
连续编号分项核对·列举事项的分项归属
-/
def check_6ac9d1651f08_3 : Rule :=
  ⟨"本条例所称违法建设，是指违反国土空间规划有关法律、法规规定建设的行为和建（构）筑物，包括下列情形：", .candidate, ["未取得建设工程规划许可证或者未按照建设工程规划许可的内容进行建设的", "未取得乡村建设规划许可证或者未按照乡村建设规划许可的内容进行建设的", "未经批准进行临时建设或者未按照批准内容进行临时建设的", "临时建（构）筑物超过批准期限不拆除的", "其他违反国土空间规划有关法律、法规规定的"]⟩
theorem rule_6ac9d1651f08_3 (e : Evidence) :
    confirmed check_6ac9d1651f08_3 e = true ↔ e.sameCase = true ∧ e.common check_6ac9d1651f08_3.head = .yes ∧
      (∃ s ∈ check_6ac9d1651f08_3.items, matched check_6ac9d1651f08_3 e s = true) ∧
      (requiresAll check_6ac9d1651f08_3.mode = true → ∀ s ∈ check_6ac9d1651f08_3.items, accounted check_6ac9d1651f08_3 e s = true) :=
  confirmed_iff check_6ac9d1651f08_3 e
set_option maxRecDepth 4096 in
example : tests check_6ac9d1651f08_3 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
