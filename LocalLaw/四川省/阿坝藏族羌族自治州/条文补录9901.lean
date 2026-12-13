import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《阿坝藏族羌族自治州立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a016435fd957774ff
原文节选
第十四条（节选）　关系人民群众切身利益的、综合性的、专业性较强的地方性法规草案和单行条例草案，可以吸收相关领域的专家参与起草工作，或者委托有关专家、教学科研单位、社会组织等起草。
可选行为记录
-/
def check_73c48b1aaf1b_14 : Rule :=
  ⟨"关系人民群众切身利益的、综合性的、专业性较强的地方性法规草案和单行条例草案，", "吸收相关领域的专家参与起草工作，或者委托有关专家、教学科研单位、社会组织等起草", .ordinary⟩
theorem rule_73c48b1aaf1b_14 (e : Evidence) :
    (review check_73c48b1aaf1b_14 e = success check_73c48b1aaf1b_14.mode ↔
      e.scope check_73c48b1aaf1b_14.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_73c48b1aaf1b_14 e = .yes ∧ e.actionRecord check_73c48b1aaf1b_14.action = .yes) ∧
    (review check_73c48b1aaf1b_14 e = .unused ↔
      e.scope check_73c48b1aaf1b_14.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_73c48b1aaf1b_14 e, unused_iff check_73c48b1aaf1b_14 e⟩
example : tests check_73c48b1aaf1b_14 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《阿坝藏族羌族自治州立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a016435fd957774ff
原文节选
第三十三条（节选）　列入常务委员会会议议程的法规案，调整事项较为单一或者部分修改的法规案，各方面意见比较一致的，也可以经一次常务委员会会议审议即交付表决或者决定提请自治州人民代表大会审议表决。
可选行为记录
-/
def check_73c48b1aaf1b_33 : Rule :=
  ⟨"列入常务委员会会议议程的法规案，调整事项较为单一或者部分修改的法规案，各方面意见比较一致的，也", "经一次常务委员会会议审议即交付表决或者决定提请自治州人民代表大会审议表决", .ordinary⟩
theorem rule_73c48b1aaf1b_33 (e : Evidence) :
    (review check_73c48b1aaf1b_33 e = success check_73c48b1aaf1b_33.mode ↔
      e.scope check_73c48b1aaf1b_33.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_73c48b1aaf1b_33 e = .yes ∧ e.actionRecord check_73c48b1aaf1b_33.action = .yes) ∧
    (review check_73c48b1aaf1b_33 e = .unused ↔
      e.scope check_73c48b1aaf1b_33.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_73c48b1aaf1b_33 e, unused_iff check_73c48b1aaf1b_33 e⟩
example : tests check_73c48b1aaf1b_33 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
