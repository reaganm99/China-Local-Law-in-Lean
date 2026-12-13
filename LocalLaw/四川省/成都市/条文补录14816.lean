import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《成都市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197bfdbefbb2aa5
原文节选
第二十六条（节选）　农村小型集中供水设施和分散供水设施，可以通过专业化公司管理与村级管水员相结合等方式，提升运行管理和技术服务能力。
可选行为记录
-/
def check_2b41c3236617_26 : Rule :=
  ⟨"农村小型集中供水设施和分散供水设施，", "通过专业化公司管理与村级管水员相结合等方式，提升运行管理和技术服务能力", .ordinary⟩
theorem rule_2b41c3236617_26 (e : Evidence) :
    (review check_2b41c3236617_26 e = success check_2b41c3236617_26.mode ↔
      e.scope check_2b41c3236617_26.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_2b41c3236617_26 e = .yes ∧ e.actionRecord check_2b41c3236617_26.action = .yes) ∧
    (review check_2b41c3236617_26 e = .unused ↔
      e.scope check_2b41c3236617_26.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_2b41c3236617_26 e, unused_iff check_2b41c3236617_26 e⟩
example : tests check_2b41c3236617_26 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《成都市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570fd8d04d62
原文节选
第三条（节选）　生活垃圾的具体分类标准，可以根据经济社会发展水平、生活垃圾特性和处理利用需要予以调整。
可选行为记录
-/
def check_2a90d6335968_3 : Rule :=
  ⟨"生活垃圾的具体分类标准，", "根据经济社会发展水平、生活垃圾特性和处理利用需要予以调整", .ordinary⟩
theorem rule_2a90d6335968_3 (e : Evidence) :
    (review check_2a90d6335968_3 e = success check_2a90d6335968_3.mode ↔
      e.scope check_2a90d6335968_3.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_2a90d6335968_3 e = .yes ∧ e.actionRecord check_2a90d6335968_3.action = .yes) ∧
    (review check_2a90d6335968_3 e = .unused ↔
      e.scope check_2a90d6335968_3.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_2a90d6335968_3 e, unused_iff check_2a90d6335968_3 e⟩
example : tests check_2a90d6335968_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
