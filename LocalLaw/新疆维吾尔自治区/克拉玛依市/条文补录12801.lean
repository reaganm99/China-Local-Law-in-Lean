import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《克拉玛依市区人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8dbff2c5fe6
原文节选
第四条（节选）　人大街道工委组织本辖区内人大代表做好区人大常委会交办的下列工作：（一）听取街道办事处和区其他国家机关派驻街道工作机构的专项工作报告；（二）听取街道办事处预算编制和预算执行情况的工作报告；（三）对法律、法规在本辖区内的实施情况进行执法检查；（四）对街道办事处和区其他国家机关派驻街道工作机构的工作进行评议；（五）承担本辖区内区人大代表的选举、罢免、补选等有关工作；（六）其他交办的工作。
列举事项的分项归属
-/
def check_896356ca6346_4 : Rule :=
  ⟨"人大街道工委组织本辖区内人大代表做好区人大常委会交办的下列工作：", .candidate, ["听取街道办事处和区其他国家机关派驻街道工作机构的专项工作报告", "听取街道办事处预算编制和预算执行情况的工作报告", "对法律、法规在本辖区内的实施情况进行执法检查", "对街道办事处和区其他国家机关派驻街道工作机构的工作进行评议", "承担本辖区内区人大代表的选举、罢免、补选等有关工作", "其他交办的工作"]⟩
theorem rule_896356ca6346_4 (e : Evidence) :
    confirmed check_896356ca6346_4 e = true ↔ e.sameCase = true ∧ e.common check_896356ca6346_4.head = .yes ∧
      (∃ s ∈ check_896356ca6346_4.items, matched check_896356ca6346_4 e s = true) ∧
      (requiresAll check_896356ca6346_4.mode = true → ∀ s ∈ check_896356ca6346_4.items, accounted check_896356ca6346_4 e s = true) :=
  confirmed_iff check_896356ca6346_4 e
set_option maxRecDepth 4096 in
example : tests check_896356ca6346_4 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
