import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《马鞍山市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a2c183d4d2e
原文节选
第三条（节选）　生活垃圾的分类标准，可以根据经济社会发展水平、生活垃圾特性和处理利用需要逐步细化，并及时向社会公布。
可选行为记录
-/
def check_4bf8addc7eae_3 : Rule :=
  ⟨"生活垃圾的分类标准，", "根据经济社会发展水平、生活垃圾特性和处理利用需要逐步细化，并及时向社会公布", .ordinary⟩
theorem rule_4bf8addc7eae_3 (e : Evidence) :
    (review check_4bf8addc7eae_3 e = success check_4bf8addc7eae_3.mode ↔
      e.scope check_4bf8addc7eae_3.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_4bf8addc7eae_3 e = .yes ∧ e.actionRecord check_4bf8addc7eae_3.action = .yes) ∧
    (review check_4bf8addc7eae_3 e = .unused ↔
      e.scope check_4bf8addc7eae_3.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_4bf8addc7eae_3 e, unused_iff check_4bf8addc7eae_3 e⟩
example : tests check_4bf8addc7eae_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
