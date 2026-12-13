import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《（已记录）蚌埠市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201773d8019ea4771
原文节选
第二十三条（节选）　利用住宅小区电梯张贴、播放商业广告的收入，经业主共同决定，可以优先用于电梯的维护保养、修理、改造等。
可选行为记录
-/
def check_ec22b26bd359_23 : Rule :=
  ⟨"利用住宅小区电梯张贴、播放商业广告的收入，经业主共同决定，", "优先用于电梯的维护保养、修理、改造等", .ordinary⟩
theorem rule_ec22b26bd359_23 (e : Evidence) :
    (review check_ec22b26bd359_23 e = success check_ec22b26bd359_23.mode ↔
      e.scope check_ec22b26bd359_23.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_ec22b26bd359_23 e = .yes ∧ e.actionRecord check_ec22b26bd359_23.action = .yes) ∧
    (review check_ec22b26bd359_23 e = .unused ↔
      e.scope check_ec22b26bd359_23.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_ec22b26bd359_23 e, unused_iff check_ec22b26bd359_23 e⟩
example : tests check_ec22b26bd359_23 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
