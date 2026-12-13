import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《宜昌市城区滨江风貌管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a5324058827f8
原文节选
第四十四条（节选）　本市行政区域内长江干流流经的县级人民政府，可以参照本条例制定相关措施，加强对滨江风貌的管理。
可选行为记录
-/
def check_6fdaed2cfb66_44 : Rule :=
  ⟨"本市行政区域内长江干流流经的县级人民政府，", "参照本条例制定相关措施，加强对滨江风貌的管理", .ordinary⟩
theorem rule_6fdaed2cfb66_44 (e : Evidence) :
    (review check_6fdaed2cfb66_44 e = success check_6fdaed2cfb66_44.mode ↔
      e.scope check_6fdaed2cfb66_44.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_6fdaed2cfb66_44 e = .yes ∧ e.actionRecord check_6fdaed2cfb66_44.action = .yes) ∧
    (review check_6fdaed2cfb66_44 e = .unused ↔
      e.scope check_6fdaed2cfb66_44.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_6fdaed2cfb66_44 e, unused_iff check_6fdaed2cfb66_44 e⟩
example : tests check_6fdaed2cfb66_44 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
