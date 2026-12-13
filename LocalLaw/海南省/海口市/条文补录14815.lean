import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《海口市城市供水排水节约用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682d02e37706bb
原文节选
第六十四条（节选）　在城市用水总需求超过供水能力的情况下，为确保城市居民生活用水，经市人民政府批准，市水行政主管部门可以向非居民用户发出限制用水指令，必要时也可向居民用户发出限制用水指令。
可选行为记录
-/
def check_e7d249ff2f7c_64 : Rule :=
  ⟨"在城市用水总需求超过供水能力的情况下，为确保城市居民生活用水，经市人民政府批准，市水行政主管部门", "向非居民用户发出限制用水指令，必要时也可向居民用户发出限制用水指令", .ordinary⟩
theorem rule_e7d249ff2f7c_64 (e : Evidence) :
    (review check_e7d249ff2f7c_64 e = success check_e7d249ff2f7c_64.mode ↔
      e.scope check_e7d249ff2f7c_64.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_e7d249ff2f7c_64 e = .yes ∧ e.actionRecord check_e7d249ff2f7c_64.action = .yes) ∧
    (review check_e7d249ff2f7c_64 e = .unused ↔
      e.scope check_e7d249ff2f7c_64.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_e7d249ff2f7c_64 e, unused_iff check_e7d249ff2f7c_64 e⟩
example : tests check_e7d249ff2f7c_64 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
