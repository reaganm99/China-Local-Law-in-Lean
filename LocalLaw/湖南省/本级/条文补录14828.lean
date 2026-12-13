import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《湖南省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128188817593e
原文节选
第二十四条（节选）　企业法定代表人或者其书面委托的企业其他人员，根据实际需要，可以向职工方提出工资集体协商要约。
可选行为记录
-/
def check_89b834292f78_24 : Rule :=
  ⟨"企业法定代表人或者其书面委托的企业其他人员，根据实际需要，", "向职工方提出工资集体协商要约", .ordinary⟩
theorem rule_89b834292f78_24 (e : Evidence) :
    (review check_89b834292f78_24 e = success check_89b834292f78_24.mode ↔
      e.scope check_89b834292f78_24.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_89b834292f78_24 e = .yes ∧ e.actionRecord check_89b834292f78_24.action = .yes) ∧
    (review check_89b834292f78_24 e = .unused ↔
      e.scope check_89b834292f78_24.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_89b834292f78_24 e, unused_iff check_89b834292f78_24 e⟩
example : tests check_89b834292f78_24 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《湖南省统计条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93ff5019adcd4fef018e9
原文节选
第十六条（节选）　统计调查对象根据统计工作需要，可以委托从事统计业务的中介服务机构代理统计业务，并及时将委托情况告知其所属辖区县级人民政府统计机构。
可选委托记录
-/
def check_e7735d7e2f8d_16 : Rule :=
  ⟨"统计调查对象根据统计工作需要，", "委托从事统计业务的中介服务机构代理统计业务，并及时将委托情况告知其所属辖区县级人民政府统计机构", .delegate⟩
theorem rule_e7735d7e2f8d_16 (e : Evidence) :
    (review check_e7735d7e2f8d_16 e = success check_e7735d7e2f8d_16.mode ↔
      e.scope check_e7735d7e2f8d_16.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_e7735d7e2f8d_16 e = .yes ∧ e.actionRecord check_e7735d7e2f8d_16.action = .yes) ∧
    (review check_e7735d7e2f8d_16 e = .unused ↔
      e.scope check_e7735d7e2f8d_16.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_e7735d7e2f8d_16 e, unused_iff check_e7735d7e2f8d_16 e⟩
example : tests check_e7735d7e2f8d_16 =
    [.delegated, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .delegated, .wrongRoute, .delegated, .pending] := by rfl

end LocalLaw.Supplement
