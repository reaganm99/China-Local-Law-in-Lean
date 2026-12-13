import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《柳州市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172cc4e2c000bee
原文节选
第七条（节选）　传统村落所在地村（居）民委员会做好以下工作:（一）参与传统村落保护发展规划的编制与实施，做好传统村落保护和宣传工作；（二）依法组织村（居）民会议或者村民代表会议将传统村落保护事项纳入村规民约，引导村（居）民按照传统村落保护相关规定，合理使用传统建筑；（三）对有损毁危险的传统建筑、重点保护传统建筑和不符合传统村落整体风貌的建筑进行登记，并及时向乡（镇）人民政府报告；（四）收集、保护已经坍塌、散落的传统建筑的构件，并及时向乡（镇）人民政府报告；（五）协助落实消防安全、白蚁防治、地质灾害防治责任；（六）组织村（居）民按照传统习俗开展各种文化活动，传承、传播非物质文化遗产；（七）对违反传统村落保护相关规定的行为进行劝阻，并及时向乡（镇）人民政府报告。
连续编号分项核对·列举事项的分项归属
-/
def check_26db3c0682d0_7 : Rule :=
  ⟨"传统村落所在地村（居）民委员会做好以下工作:", .candidate, ["参与传统村落保护发展规划的编制与实施，做好传统村落保护和宣传工作", "依法组织村（居）民会议或者村民代表会议将传统村落保护事项纳入村规民约，引导村（居）民按照传统村落保护相关规定，合理使用传统建筑", "对有损毁危险的传统建筑、重点保护传统建筑和不符合传统村落整体风貌的建筑进行登记，并及时向乡（镇）人民政府报告", "收集、保护已经坍塌、散落的传统建筑的构件，并及时向乡（镇）人民政府报告", "协助落实消防安全、白蚁防治、地质灾害防治责任", "组织村（居）民按照传统习俗开展各种文化活动，传承、传播非物质文化遗产", "对违反传统村落保护相关规定的行为进行劝阻，并及时向乡（镇）人民政府报告"]⟩
theorem rule_26db3c0682d0_7 (e : Evidence) :
    confirmed check_26db3c0682d0_7 e = true ↔ e.sameCase = true ∧ e.common check_26db3c0682d0_7.head = .yes ∧
      (∃ s ∈ check_26db3c0682d0_7.items, matched check_26db3c0682d0_7 e s = true) ∧
      (requiresAll check_26db3c0682d0_7.mode = true → ∀ s ∈ check_26db3c0682d0_7.items, accounted check_26db3c0682d0_7 e s = true) :=
  confirmed_iff check_26db3c0682d0_7 e
set_option maxRecDepth 4096 in
example : tests check_26db3c0682d0_7 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
