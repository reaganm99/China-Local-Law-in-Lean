import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《永州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0610d560905c4
原文节选
第四条（节选）　生活垃圾的具体分类标准，可以根据经济社会发展水平、生活垃圾特性和处置利用需要予以调整。
可选行为记录
-/
def check_e5618af11904_4 : Rule :=
  ⟨"生活垃圾的具体分类标准，", "根据经济社会发展水平、生活垃圾特性和处置利用需要予以调整", .ordinary⟩
theorem rule_e5618af11904_4 (e : Evidence) :
    (review check_e5618af11904_4 e = success check_e5618af11904_4.mode ↔
      e.scope check_e5618af11904_4.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_e5618af11904_4 e = .yes ∧ e.actionRecord check_e5618af11904_4.action = .yes) ∧
    (review check_e5618af11904_4 e = .unused ↔
      e.scope check_e5618af11904_4.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_e5618af11904_4 e, unused_iff check_e5618af11904_4 e⟩
example : tests check_e5618af11904_4 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
