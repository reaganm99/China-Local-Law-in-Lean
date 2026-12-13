import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《张家界市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018900ee46fb2014
原文节选
第十五条（节选）　已批准用地范围内原规划的停车泊位不足的，在保证安全和绿化的前提下，业主单位取得自然资源和规划、城市管理等部门批准可以对空置地、绿地等进行合理改造，建设林荫停车位或者机械式停车设施。
可选行为记录
-/
def check_ccf69c6c2aaf_15 : Rule :=
  ⟨"已批准用地范围内原规划的停车泊位不足的，在保证安全和绿化的前提下，业主单位取得自然资源和规划、城市管理等部门批准", "对空置地、绿地等进行合理改造，建设林荫停车位或者机械式停车设施", .ordinary⟩
theorem rule_ccf69c6c2aaf_15 (e : Evidence) :
    (review check_ccf69c6c2aaf_15 e = success check_ccf69c6c2aaf_15.mode ↔
      e.scope check_ccf69c6c2aaf_15.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_ccf69c6c2aaf_15 e = .yes ∧ e.actionRecord check_ccf69c6c2aaf_15.action = .yes) ∧
    (review check_ccf69c6c2aaf_15 e = .unused ↔
      e.scope check_ccf69c6c2aaf_15.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_ccf69c6c2aaf_15 e, unused_iff check_ccf69c6c2aaf_15 e⟩
example : tests check_ccf69c6c2aaf_15 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
