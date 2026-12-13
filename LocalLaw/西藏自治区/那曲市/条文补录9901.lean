import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《那曲市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c50201900a798a8210f3
原文节选
第二十四条（节选）　市人民政府也可以委托有关部门负责人向常务委员会报告。
可选委托记录
-/
def check_a5cd4a92aa86_24 : Rule :=
  ⟨"市人民政府也", "委托有关部门负责人向常务委员会报告", .delegate⟩
theorem rule_a5cd4a92aa86_24 (e : Evidence) :
    (review check_a5cd4a92aa86_24 e = success check_a5cd4a92aa86_24.mode ↔
      e.scope check_a5cd4a92aa86_24.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_a5cd4a92aa86_24 e = .yes ∧ e.actionRecord check_a5cd4a92aa86_24.action = .yes) ∧
    (review check_a5cd4a92aa86_24 e = .unused ↔
      e.scope check_a5cd4a92aa86_24.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_a5cd4a92aa86_24 e, unused_iff check_a5cd4a92aa86_24 e⟩
example : tests check_a5cd4a92aa86_24 =
    [.delegated, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .delegated, .wrongRoute, .delegated, .pending] := by rfl

/- 《那曲市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c50201900a798a8210f3
原文节选
第三十九条（节选）　常务委员会表决任免案，一般逐人表决，也可以分项合并表决。
可选行为记录
-/
def check_a5cd4a92aa86_39 : Rule :=
  ⟨"常务委员会表决任免案，一般逐人表决，也", "分项合并表决", .ordinary⟩
theorem rule_a5cd4a92aa86_39 (e : Evidence) :
    (review check_a5cd4a92aa86_39 e = success check_a5cd4a92aa86_39.mode ↔
      e.scope check_a5cd4a92aa86_39.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_a5cd4a92aa86_39 e = .yes ∧ e.actionRecord check_a5cd4a92aa86_39.action = .yes) ∧
    (review check_a5cd4a92aa86_39 e = .unused ↔
      e.scope check_a5cd4a92aa86_39.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_a5cd4a92aa86_39 e, unused_iff check_a5cd4a92aa86_39 e⟩
example : tests check_a5cd4a92aa86_39 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
