import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《濮阳市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e17a07f4b3a
原文节选
第十八条（节选）　市、县、区人民政府住房城乡建设主管部门可以会同同级文物主管部门根据保护需要划定保护范围和建设控制地带，并纳入有关规划。
可选会同行为记录
-/
def check_453af2a7422d_18 : Rule :=
  ⟨"市、县、区人民政府住房城乡建设主管部门", "会同同级文物主管部门根据保护需要划定保护范围和建设控制地带，并纳入有关规划", .joint⟩
theorem rule_453af2a7422d_18 (e : Evidence) :
    (review check_453af2a7422d_18 e = success check_453af2a7422d_18.mode ↔
      e.scope check_453af2a7422d_18.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_453af2a7422d_18 e = .yes ∧ e.actionRecord check_453af2a7422d_18.action = .yes) ∧
    (review check_453af2a7422d_18 e = .unused ↔
      e.scope check_453af2a7422d_18.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_453af2a7422d_18 e, unused_iff check_453af2a7422d_18 e⟩
example : tests check_453af2a7422d_18 =
    [.jointRecord, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .jointRecord, .jointRecord, .wrongRoute, .pending] := by rfl

/- 《濮阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7700527b0791
原文节选
第二十七条（节选）　列入市人民代表大会会议议程的地方性法规案经各代表团审议后，各方面意见比较一致的，由法制委员会根据各代表团和有关专门委员会的审议意见，可以向主席团直接提出审议结果的报告和地方性法规草案表决稿。
可选行为记录
-/
def check_8197d3d17f94_27 : Rule :=
  ⟨"列入市人民代表大会会议议程的地方性法规案经各代表团审议后，各方面意见比较一致的，由法制委员会根据各代表团和有关专门委员会的审议意见，", "向主席团直接提出审议结果的报告和地方性法规草案表决稿", .ordinary⟩
theorem rule_8197d3d17f94_27 (e : Evidence) :
    (review check_8197d3d17f94_27 e = success check_8197d3d17f94_27.mode ↔
      e.scope check_8197d3d17f94_27.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_8197d3d17f94_27 e = .yes ∧ e.actionRecord check_8197d3d17f94_27.action = .yes) ∧
    (review check_8197d3d17f94_27 e = .unused ↔
      e.scope check_8197d3d17f94_27.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_8197d3d17f94_27 e, unused_iff check_8197d3d17f94_27 e⟩
example : tests check_8197d3d17f94_27 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
