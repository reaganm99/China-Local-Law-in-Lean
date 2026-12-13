import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《重庆市城乡居民最低生活保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e50181d84
原文节选
第十一条（节选）　家庭生活确有困难、已成年且丧失劳动能力的残疾人或者长期卧床不起的重病人员，可以与其共同生活的父母、兄弟姐妹分户计算。
可选行为记录
-/
def check_5d91112b9b8a_11 : Rule :=
  ⟨"家庭生活确有困难、已成年且丧失劳动能力的残疾人或者长期卧床不起的重病人员，", "与其共同生活的父母、兄弟姐妹分户计算", .ordinary⟩
theorem rule_5d91112b9b8a_11 (e : Evidence) :
    (review check_5d91112b9b8a_11 e = success check_5d91112b9b8a_11.mode ↔
      e.scope check_5d91112b9b8a_11.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_5d91112b9b8a_11 e = .yes ∧ e.actionRecord check_5d91112b9b8a_11.action = .yes) ∧
    (review check_5d91112b9b8a_11 e = .unused ↔
      e.scope check_5d91112b9b8a_11.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_5d91112b9b8a_11 e, unused_iff check_5d91112b9b8a_11 e⟩
example : tests check_5d91112b9b8a_11 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
