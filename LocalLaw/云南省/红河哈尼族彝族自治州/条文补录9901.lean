import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《红河哈尼族彝族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965af428887d5b
原文节选
第十六条（节选）　拟定的法规草案稿，起草部门、单位或者提案人可以通过书面或者媒体征求意见、召开座谈会和论证会、开展调查研究等方式，听取有关专家、基层群众及其他各方面的意见和建议。
可选行为记录
-/
def check_9610556b394a_16 : Rule :=
  ⟨"拟定的法规草案稿，起草部门、单位或者提案人", "通过书面或者媒体征求意见、召开座谈会和论证会、开展调查研究等方式，听取有关专家、基层群众及其他各方面的意见和建议", .ordinary⟩
theorem rule_9610556b394a_16 (e : Evidence) :
    (review check_9610556b394a_16 e = success check_9610556b394a_16.mode ↔
      e.scope check_9610556b394a_16.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_9610556b394a_16 e = .yes ∧ e.actionRecord check_9610556b394a_16.action = .yes) ∧
    (review check_9610556b394a_16 e = .unused ↔
      e.scope check_9610556b394a_16.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_9610556b394a_16 e, unused_iff check_9610556b394a_16 e⟩
example : tests check_9610556b394a_16 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
