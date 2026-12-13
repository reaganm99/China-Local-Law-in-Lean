import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《商丘市人大代表联络站工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f623fb53f5b89
原文节选
第十七条（节选）　乡镇人大主席团、人大街道工委可以依托人大代表联络站，围绕人民群众普遍关注的民生热点、社会难点等组织人大代表开展视察、调研、工作评议、专题询问、执法检查、普法宣传等活动。
可选行为记录
-/
def check_b7bcab7ca50f_17 : Rule :=
  ⟨"乡镇人大主席团、人大街道工委", "依托人大代表联络站，围绕人民群众普遍关注的民生热点、社会难点等组织人大代表开展视察、调研、工作评议、专题询问、执法检查、普法宣传等活动", .ordinary⟩
theorem rule_b7bcab7ca50f_17 (e : Evidence) :
    (review check_b7bcab7ca50f_17 e = success check_b7bcab7ca50f_17.mode ↔
      e.scope check_b7bcab7ca50f_17.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_b7bcab7ca50f_17 e = .yes ∧ e.actionRecord check_b7bcab7ca50f_17.action = .yes) ∧
    (review check_b7bcab7ca50f_17 e = .unused ↔
      e.scope check_b7bcab7ca50f_17.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_b7bcab7ca50f_17 e, unused_iff check_b7bcab7ca50f_17 e⟩
example : tests check_b7bcab7ca50f_17 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
