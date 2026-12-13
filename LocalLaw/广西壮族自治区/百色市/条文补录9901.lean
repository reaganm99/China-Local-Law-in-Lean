import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《百色市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018552d5dbc3525a
原文节选
第三十五条（节选）　本条例适用范围以外的其他建制镇种植和养护树木花草等绿化的规划、建设、保护和管理，可以参照本条例执行。
可选行为记录
-/
def check_b254d3e25eaa_35 : Rule :=
  ⟨"本条例适用范围以外的其他建制镇种植和养护树木花草等绿化的规划、建设、保护和管理，", "参照本条例执行", .ordinary⟩
theorem rule_b254d3e25eaa_35 (e : Evidence) :
    (review check_b254d3e25eaa_35 e = success check_b254d3e25eaa_35.mode ↔
      e.scope check_b254d3e25eaa_35.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_b254d3e25eaa_35 e = .yes ∧ e.actionRecord check_b254d3e25eaa_35.action = .yes) ∧
    (review check_b254d3e25eaa_35 e = .unused ↔
      e.scope check_b254d3e25eaa_35.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_b254d3e25eaa_35 e, unused_iff check_b254d3e25eaa_35 e⟩
example : tests check_b254d3e25eaa_35 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《百色市旧石器时代遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a8ab2c4017a8e4fb0180419
原文节选
第十七条（节选）　根据核定公布为市级、县级文物保护单位的旧石器时代遗址保护的实际需要，经自治区人民政府批准，核定公布该文物保护单位的人民政府的文物行政主管部门会同城乡规划部门，可以在旧石器时代遗址保护范围的周围划出一定的建设控制地带，并予以公布。
可选行为记录
-/
def check_751e73347d25_17 : Rule :=
  ⟨"根据核定公布为市级、县级文物保护单位的旧石器时代遗址保护的实际需要，经自治区人民政府批准，核定公布该文物保护单位的人民政府的文物行政主管部门会同城乡规划部门，", "在旧石器时代遗址保护范围的周围划出一定的建设控制地带，并予以公布", .ordinary⟩
theorem rule_751e73347d25_17 (e : Evidence) :
    (review check_751e73347d25_17 e = success check_751e73347d25_17.mode ↔
      e.scope check_751e73347d25_17.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_751e73347d25_17 e = .yes ∧ e.actionRecord check_751e73347d25_17.action = .yes) ∧
    (review check_751e73347d25_17 e = .unused ↔
      e.scope check_751e73347d25_17.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_751e73347d25_17 e, unused_iff check_751e73347d25_17 e⟩
example : tests check_751e73347d25_17 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
