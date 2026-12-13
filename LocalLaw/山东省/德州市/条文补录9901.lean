import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《德州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d3670e4f64044
原文节选
第二十六条（节选）　支持新业态发展，对于符合国家产业政策的新兴经济行业和形态，可以依法放宽登记限制。
可选行为记录
-/
def check_8c5dca763ec2_26 : Rule :=
  ⟨"支持新业态发展，对于符合国家产业政策的新兴经济行业和形态，", "依法放宽登记限制", .ordinary⟩
theorem rule_8c5dca763ec2_26 (e : Evidence) :
    (review check_8c5dca763ec2_26 e = success check_8c5dca763ec2_26.mode ↔
      e.scope check_8c5dca763ec2_26.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_8c5dca763ec2_26 e = .yes ∧ e.actionRecord check_8c5dca763ec2_26.action = .yes) ∧
    (review check_8c5dca763ec2_26 e = .unused ↔
      e.scope check_8c5dca763ec2_26.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_8c5dca763ec2_26 e, unused_iff check_8c5dca763ec2_26 e⟩
example : tests check_8c5dca763ec2_26 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《德州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192bc6ef44127d1
原文节选
第十二条（节选）　多个占地面积较小的居住区可以就近统筹配置社区养老服务设施。
可选行为记录
-/
def check_ea2533851d58_12 : Rule :=
  ⟨"多个占地面积较小的居住区", "就近统筹配置社区养老服务设施", .ordinary⟩
theorem rule_ea2533851d58_12 (e : Evidence) :
    (review check_ea2533851d58_12 e = success check_ea2533851d58_12.mode ↔
      e.scope check_ea2533851d58_12.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_ea2533851d58_12 e = .yes ∧ e.actionRecord check_ea2533851d58_12.action = .yes) ∧
    (review check_ea2533851d58_12 e = .unused ↔
      e.scope check_ea2533851d58_12.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_ea2533851d58_12 e, unused_iff check_ea2533851d58_12 e⟩
example : tests check_ea2533851d58_12 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
