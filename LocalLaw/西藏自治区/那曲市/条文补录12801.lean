import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《那曲市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b77fec9531db
原文节选
第四条（节选）　市、县（区）精神文明建设工作机构，统筹推进本行政区域内的文明行为促进工作，建立文明行为促进工作联席会议制度，研究拟定文明行为促进工作各项措施，指导协调、督促检查和评估考核等工作：（一）组织开展文明城市、文明单位、文明村镇、文明家庭、文明校园等群众性精神文明创建活动；（二）建立健全文明行为促进工作机制，建立文明行为表扬、奖励、扶助制度，加强对不文明行为的监督，及时发现、纠正和制止不文明行为；（三）定期开展文明行为情况社会调查，做好民意征集和测评等工作，并及时向社会公布测评结果；（四）组织开展精神文明建设的其他工作。
列举事项的分项归属
-/
def check_ab5c970de08e_4 : Rule :=
  ⟨"市、县（区）精神文明建设工作机构，统筹推进本行政区域内的文明行为促进工作，建立文明行为促进工作联席会议制度，研究拟定文明行为促进工作各项措施，指导协调、督促检查和评估考核等工作：", .candidate, ["组织开展文明城市、文明单位、文明村镇、文明家庭、文明校园等群众性精神文明创建活动", "建立健全文明行为促进工作机制，建立文明行为表扬、奖励、扶助制度，加强对不文明行为的监督，及时发现、纠正和制止不文明行为", "定期开展文明行为情况社会调查，做好民意征集和测评等工作，并及时向社会公布测评结果", "组织开展精神文明建设的其他工作"]⟩
theorem rule_ab5c970de08e_4 (e : Evidence) :
    confirmed check_ab5c970de08e_4 e = true ↔ e.sameCase = true ∧ e.common check_ab5c970de08e_4.head = .yes ∧
      (∃ s ∈ check_ab5c970de08e_4.items, matched check_ab5c970de08e_4 e s = true) ∧
      (requiresAll check_ab5c970de08e_4.mode = true → ∀ s ∈ check_ab5c970de08e_4.items, accounted check_ab5c970de08e_4 e s = true) :=
  confirmed_iff check_ab5c970de08e_4 e
set_option maxRecDepth 4096 in
example : tests check_ab5c970de08e_4 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
