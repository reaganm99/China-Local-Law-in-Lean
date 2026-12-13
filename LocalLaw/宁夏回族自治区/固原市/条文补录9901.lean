import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《固原市北朝隋唐墓地保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167975f005e1ddb
原文节选
第二十五条（节选）　在保证固原北朝隋唐墓地文物安全和符合固原北朝隋唐墓地文物保护总体规划要求的前提下，可以依托固原北朝隋唐墓地建立考古遗址公园、文化旅游项目等，形成具有保护、收藏、科研、参观、宣传、教育等功能的公共空间。
可选行为记录
-/
def check_0562b9d3673a_25 : Rule :=
  ⟨"在保证固原北朝隋唐墓地文物安全和符合固原北朝隋唐墓地文物保护总体规划要求的前提下，", "依托固原北朝隋唐墓地建立考古遗址公园、文化旅游项目等，形成具有保护、收藏、科研、参观、宣传、教育等功能的公共空间", .ordinary⟩
theorem rule_0562b9d3673a_25 (e : Evidence) :
    (review check_0562b9d3673a_25 e = success check_0562b9d3673a_25.mode ↔
      e.scope check_0562b9d3673a_25.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_0562b9d3673a_25 e = .yes ∧ e.actionRecord check_0562b9d3673a_25.action = .yes) ∧
    (review check_0562b9d3673a_25 e = .unused ↔
      e.scope check_0562b9d3673a_25.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_0562b9d3673a_25 e, unused_iff check_0562b9d3673a_25 e⟩
example : tests check_0562b9d3673a_25 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
