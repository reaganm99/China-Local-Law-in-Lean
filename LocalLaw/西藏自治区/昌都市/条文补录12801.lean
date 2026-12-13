import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《昌都市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c84f56b4741d3
原文节选
第四条（节选）　市、县（区）精神文明建设指导委员会工作机构，负责本行政区域内文明行为促进工作的指导协调、督促检查和评估考核等具体工作：（一）组织开展文明城市、文明单位、文明村镇、文明家庭、文明校园等群众性精神文明创建活动。（二）建立健全文明行为促进工作机制，建立文明行为表扬、奖励、扶助制度，对生活困难的文明行为先进模范予以帮扶，并加强对不文明行为的监督，及时发现、纠正和制止不文明行为。（三）建立市、县（区）文明指数测评体系，定期开展文明行为情况社会调查，做好民意征集和测评等工作，并及时向社会公布测评结果。（四）精神文明建设指导委员会交办的其他工作。
列举事项的分项归属
-/
def check_e4ea37d0610d_4 : Rule :=
  ⟨"市、县（区）精神文明建设指导委员会工作机构，负责本行政区域内文明行为促进工作的指导协调、督促检查和评估考核等具体工作：", .candidate, ["组织开展文明城市、文明单位、文明村镇、文明家庭、文明校园等群众性精神文明创建活动", "建立健全文明行为促进工作机制，建立文明行为表扬、奖励、扶助制度，对生活困难的文明行为先进模范予以帮扶，并加强对不文明行为的监督，及时发现、纠正和制止不文明行为", "建立市、县（区）文明指数测评体系，定期开展文明行为情况社会调查，做好民意征集和测评等工作，并及时向社会公布测评结果", "精神文明建设指导委员会交办的其他工作"]⟩
theorem rule_e4ea37d0610d_4 (e : Evidence) :
    confirmed check_e4ea37d0610d_4 e = true ↔ e.sameCase = true ∧ e.common check_e4ea37d0610d_4.head = .yes ∧
      (∃ s ∈ check_e4ea37d0610d_4.items, matched check_e4ea37d0610d_4 e s = true) ∧
      (requiresAll check_e4ea37d0610d_4.mode = true → ∀ s ∈ check_e4ea37d0610d_4.items, accounted check_e4ea37d0610d_4 e s = true) :=
  confirmed_iff check_e4ea37d0610d_4 e
set_option maxRecDepth 4096 in
example : tests check_e4ea37d0610d_4 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《昌都市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7b80d6701d9
原文节选
第二十四条（节选）　市、县（区）人民政府水行政主管部门及其工作人员履行本条例规定的监督管理职责时，有权采取下列措施：（一）要求被检查单位提供有关文件、证照、资料；（二）进入被检查单位的生产场所进行调查；（三）要求被检查单位或者个人就执行本条例的有关问题作出说明；（四）责令被检查单位停止违反本条例的行为，履行法定义务。
列举事项的分项归属
-/
def check_0bb8b763f17f_24 : Rule :=
  ⟨"市、县（区）人民政府水行政主管部门及其工作人员履行本条例规定的监督管理职责时，有权采取下列措施：", .candidate, ["要求被检查单位提供有关文件、证照、资料", "进入被检查单位的生产场所进行调查", "要求被检查单位或者个人就执行本条例的有关问题作出说明", "责令被检查单位停止违反本条例的行为，履行法定义务"]⟩
theorem rule_0bb8b763f17f_24 (e : Evidence) :
    confirmed check_0bb8b763f17f_24 e = true ↔ e.sameCase = true ∧ e.common check_0bb8b763f17f_24.head = .yes ∧
      (∃ s ∈ check_0bb8b763f17f_24.items, matched check_0bb8b763f17f_24 e s = true) ∧
      (requiresAll check_0bb8b763f17f_24.mode = true → ∀ s ∈ check_0bb8b763f17f_24.items, accounted check_0bb8b763f17f_24 e s = true) :=
  confirmed_iff check_0bb8b763f17f_24 e
set_option maxRecDepth 4096 in
example : tests check_0bb8b763f17f_24 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
