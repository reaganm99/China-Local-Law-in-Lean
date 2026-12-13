import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《白山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172dfac878c1577
原文节选
第二十五条（节选）　公安机关开展下列监督管理工作：（一）巡查监督养犬行为；（二）受理投诉举报；（三）制止和处罚违反本条例规定的养犬行为；（四）处理犬只扰民、伤人案件；（五）捕捉或者委托专业组织捕捉应当没收的犬只及流浪犬、无主犬等，并送至犬只收容场所。
连续编号分项核对·列举事项的分项归属
-/
def check_95e45d76a4ab_25 : Rule :=
  ⟨"公安机关开展下列监督管理工作：", .candidate, ["巡查监督养犬行为", "受理投诉举报", "制止和处罚违反本条例规定的养犬行为", "处理犬只扰民、伤人案件", "捕捉或者委托专业组织捕捉应当没收的犬只及流浪犬、无主犬等，并送至犬只收容场所"]⟩
theorem rule_95e45d76a4ab_25 (e : Evidence) :
    confirmed check_95e45d76a4ab_25 e = true ↔ e.sameCase = true ∧ e.common check_95e45d76a4ab_25.head = .yes ∧
      (∃ s ∈ check_95e45d76a4ab_25.items, matched check_95e45d76a4ab_25 e s = true) ∧
      (requiresAll check_95e45d76a4ab_25.mode = true → ∀ s ∈ check_95e45d76a4ab_25.items, accounted check_95e45d76a4ab_25 e s = true) :=
  confirmed_iff check_95e45d76a4ab_25 e
set_option maxRecDepth 4096 in
example : tests check_95e45d76a4ab_25 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《白山市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bbe53af3a18
原文节选
第十二条（节选）　市、县（市、区）人民政府应当加强下列与农村人居环境治理有关的基础设施建设：（一）生活饮用水、供电、排水、生活污水处理设施；（二）公共厕所和生活垃圾、建筑垃圾处理设施；（三）道路、桥涵、绿地、绿化设施；（四）秸秆、农膜、粪污、农药、化肥包装物、病死畜禽等处理设施；（五）集贸市场、文化广场、公共停车场（位）设施；（六）其他农村人居环境治理基础设施。
连续编号分项核对·列举事项的分项归属
-/
def check_1b4b68a579c9_12 : Rule :=
  ⟨"市、县（市、区）人民政府应当加强下列与农村人居环境治理有关的基础设施建设：", .candidate, ["生活饮用水、供电、排水、生活污水处理设施", "公共厕所和生活垃圾、建筑垃圾处理设施", "道路、桥涵、绿地、绿化设施", "秸秆、农膜、粪污、农药、化肥包装物、病死畜禽等处理设施", "集贸市场、文化广场、公共停车场（位）设施", "其他农村人居环境治理基础设施"]⟩
theorem rule_1b4b68a579c9_12 (e : Evidence) :
    confirmed check_1b4b68a579c9_12 e = true ↔ e.sameCase = true ∧ e.common check_1b4b68a579c9_12.head = .yes ∧
      (∃ s ∈ check_1b4b68a579c9_12.items, matched check_1b4b68a579c9_12 e s = true) ∧
      (requiresAll check_1b4b68a579c9_12.mode = true → ∀ s ∈ check_1b4b68a579c9_12.items, accounted check_1b4b68a579c9_12 e s = true) :=
  confirmed_iff check_1b4b68a579c9_12 e
set_option maxRecDepth 4096 in
example : tests check_1b4b68a579c9_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
