import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《贵港市扬尘污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b683d03a42a2d
原文节选
第二十条（节选）　露天停车场的经营者或者管理者可以依法对场地进行硬化或者透水铺装，采取洒水、冲洗等防尘措施，保持停车场整洁，防止扬尘污染。
可选行为记录
-/
def check_796a87682c36_20 : Rule :=
  ⟨"露天停车场的经营者或者管理者", "依法对场地进行硬化或者透水铺装，采取洒水、冲洗等防尘措施，保持停车场整洁，防止扬尘污染", .ordinary⟩
theorem rule_796a87682c36_20 (e : Evidence) :
    (review check_796a87682c36_20 e = success check_796a87682c36_20.mode ↔
      e.scope check_796a87682c36_20.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_796a87682c36_20 e = .yes ∧ e.actionRecord check_796a87682c36_20.action = .yes) ∧
    (review check_796a87682c36_20 e = .unused ↔
      e.scope check_796a87682c36_20.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_796a87682c36_20 e, unused_iff check_796a87682c36_20 e⟩
example : tests check_796a87682c36_20 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《贵港市文明行为促进规定》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f5cdbf9e044e7
原文节选
第十条（节选）　每年七月为本市文明行为促进月，可以结合荷文化系列活动，利用道德讲堂、荷城大舞台群众汇演、百孝之子评选等展现贵港文化特色的载体，集中开展文明行为宣传、实践活动。
可选行为记录
-/
def check_5defb0597a9a_10 : Rule :=
  ⟨"每年七月为本市文明行为促进月，", "结合荷文化系列活动，利用道德讲堂、荷城大舞台群众汇演、百孝之子评选等展现贵港文化特色的载体，集中开展文明行为宣传、实践活动", .ordinary⟩
theorem rule_5defb0597a9a_10 (e : Evidence) :
    (review check_5defb0597a9a_10 e = success check_5defb0597a9a_10.mode ↔
      e.scope check_5defb0597a9a_10.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_5defb0597a9a_10 e = .yes ∧ e.actionRecord check_5defb0597a9a_10.action = .yes) ∧
    (review check_5defb0597a9a_10 e = .unused ↔
      e.scope check_5defb0597a9a_10.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_5defb0597a9a_10 e, unused_iff check_5defb0597a9a_10 e⟩
example : tests check_5defb0597a9a_10 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
