import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《洛阳市矿产资源管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd7dde1c47
原文节选
第二十六条（节选）　市人民政府依据有关法律、法规规定或国民经济发展和维护矿业秩序的需要，对少数重要矿产品的经营，可以实行许可证制度。
可选行为记录
-/
def check_5a6081d19124_26 : Rule :=
  ⟨"市人民政府依据有关法律、法规规定或国民经济发展和维护矿业秩序的需要，对少数重要矿产品的经营，", "实行许可证制度", .ordinary⟩
theorem rule_5a6081d19124_26 (e : Evidence) :
    (review check_5a6081d19124_26 e = success check_5a6081d19124_26.mode ↔
      e.scope check_5a6081d19124_26.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_5a6081d19124_26 e = .yes ∧ e.actionRecord check_5a6081d19124_26.action = .yes) ∧
    (review check_5a6081d19124_26 e = .unused ↔
      e.scope check_5a6081d19124_26.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_5a6081d19124_26 e, unused_iff check_5a6081d19124_26 e⟩
example : tests check_5a6081d19124_26 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《洛阳市矿产资源管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd7dde1c47
原文节选
第二十七条（节选）　探矿权人在完成规定的最低勘查投入后，经依法批准，可以将探矿权以出售、作价出资等方式转让。
可选行为记录
-/
def check_5a6081d19124_27 : Rule :=
  ⟨"探矿权人在完成规定的最低勘查投入后，经依法批准，", "将探矿权以出售、作价出资等方式转让", .ordinary⟩
theorem rule_5a6081d19124_27 (e : Evidence) :
    (review check_5a6081d19124_27 e = success check_5a6081d19124_27.mode ↔
      e.scope check_5a6081d19124_27.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_5a6081d19124_27 e = .yes ∧ e.actionRecord check_5a6081d19124_27.action = .yes) ∧
    (review check_5a6081d19124_27 e = .unused ↔
      e.scope check_5a6081d19124_27.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_5a6081d19124_27 e, unused_iff check_5a6081d19124_27 e⟩
example : tests check_5a6081d19124_27 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
