import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《保山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196577967d36895
原文节选
第二十七条（节选）　常务委员会审议地方性法规案时，根据需要，可以召开联组会议对地方性法规案中的重要问题进行审议。
可选行为记录
-/
def check_6ff3f224b483_27 : Rule :=
  ⟨"常务委员会审议地方性法规案时，根据需要，", "召开联组会议对地方性法规案中的重要问题进行审议", .ordinary⟩
theorem rule_6ff3f224b483_27 (e : Evidence) :
    (review check_6ff3f224b483_27 e = success check_6ff3f224b483_27.mode ↔
      e.scope check_6ff3f224b483_27.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_6ff3f224b483_27 e = .yes ∧ e.actionRecord check_6ff3f224b483_27.action = .yes) ∧
    (review check_6ff3f224b483_27 e = .unused ↔
      e.scope check_6ff3f224b483_27.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_6ff3f224b483_27 e, unused_iff check_6ff3f224b483_27 e⟩
example : tests check_6ff3f224b483_27 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《保山市昌宁田园城市保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128309f7a7429
原文节选
第十四条（节选）　二级保护区、三级保护区可以按照保护优先、科学规划的原则，建设一类和二类工业项目、生态特色旅游项目、综合产业协作项目、特色农业加工项目、基础设施项目。
可选行为记录
-/
def check_d7ca7bd1ef78_14 : Rule :=
  ⟨"二级保护区、三级保护区", "按照保护优先、科学规划的原则，建设一类和二类工业项目、生态特色旅游项目、综合产业协作项目、特色农业加工项目、基础设施项目", .ordinary⟩
theorem rule_d7ca7bd1ef78_14 (e : Evidence) :
    (review check_d7ca7bd1ef78_14 e = success check_d7ca7bd1ef78_14.mode ↔
      e.scope check_d7ca7bd1ef78_14.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_d7ca7bd1ef78_14 e = .yes ∧ e.actionRecord check_d7ca7bd1ef78_14.action = .yes) ∧
    (review check_d7ca7bd1ef78_14 e = .unused ↔
      e.scope check_d7ca7bd1ef78_14.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_d7ca7bd1ef78_14 e, unused_iff check_d7ca7bd1ef78_14 e⟩
example : tests check_d7ca7bd1ef78_14 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
