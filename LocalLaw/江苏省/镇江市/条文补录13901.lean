import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《镇江市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a25384b010854
原文节选
第三十二条（节选）　镇人民政府、街道办事处按照属地管理原则，参与农贸市场规划的编制和农贸市场的新建、改建、扩建，加强对辖区内农贸市场及周边的日常巡查。
指定主体实际经办的核对
-/
def check_2b7ce37ec522_32 : Rule :=
  ⟨"镇人民政府、街道办事处", "镇人民政府、街道办事处", "按照属地管理原则，参与农贸市场规划的编制和农贸市场的新建、改建、扩建，加强对辖区内农贸市场及周边的日常巡查", .routine⟩
theorem rule_2b7ce37ec522_32 (e : Evidence) :
    completed check_2b7ce37ec522_32 e = true ↔ e.sameMatter = true ∧ e.conditions check_2b7ce37ec522_32.scope = .yes ∧
    e.identity check_2b7ce37ec522_32.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_2b7ce37ec522_32.office check_2b7ce37ec522_32.task = .yes ∧
    e.recorded check_2b7ce37ec522_32.office check_2b7ce37ec522_32.task = .yes ∧ routeCheck check_2b7ce37ec522_32.route e = .yes :=
  completed_iff check_2b7ce37ec522_32 e
example : tests check_2b7ce37ec522_32 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《镇江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61ed54f35ab8
原文节选
第三十五条（节选）　常务委员会审议地方性法规案，主要审议法规草案是否符合宪法的规定、原则和精神，是否与党中央决策部署和国家改革发展方向相一致，是否与上位法相抵触，是否与本市的其他地方性法规相协调，是否符合本市的具体情况和实际需要，具体规定是否适当，体例、结构是否科学，以及法律用语是否准确、规范。
指定主体实际经办的核对
-/
def check_a006f5967c82_35 : Rule :=
  ⟨"常务委员会", "常务委员会", "审议地方性法规案，主要审议法规草案是否符合宪法的规定、原则和精神，是否与党中央决策部署和国家改革发展方向相一致，是否与上位法相抵触，是否与本市的其他地方性法规相协调，是否符合本市的具体情况和实际需要，具体规定是否适当，体例、结构是否科学，以及法律用语是否准确、规范", .routine⟩
theorem rule_a006f5967c82_35 (e : Evidence) :
    completed check_a006f5967c82_35 e = true ↔ e.sameMatter = true ∧ e.conditions check_a006f5967c82_35.scope = .yes ∧
    e.identity check_a006f5967c82_35.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_a006f5967c82_35.office check_a006f5967c82_35.task = .yes ∧
    e.recorded check_a006f5967c82_35.office check_a006f5967c82_35.task = .yes ∧ routeCheck check_a006f5967c82_35.route e = .yes :=
  completed_iff check_a006f5967c82_35 e
example : tests check_a006f5967c82_35 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《镇江市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f165343603
原文节选
第九条（节选）　市自然资源主管部门会同有关部门和县级市人民政府根据山体区域位置、生态功能、自然人文景观等要素进行综合评价，建立一级、二级和三级山体保护名录。
指定主体共同办理的核对
-/
def check_f497d4000a5c_9 : Rule :=
  ⟨"市自然资源主管部门", "市自然资源主管部门", "会同有关部门和县级市人民政府根据山体区域位置、生态功能、自然人文景观等要素进行综合评价，建立一级、二级和三级山体保护名录", .coordination⟩
theorem rule_f497d4000a5c_9 (e : Evidence) :
    completed check_f497d4000a5c_9 e = true ↔ e.sameMatter = true ∧ e.conditions check_f497d4000a5c_9.scope = .yes ∧
    e.identity check_f497d4000a5c_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_f497d4000a5c_9.office check_f497d4000a5c_9.task = .yes ∧
    e.recorded check_f497d4000a5c_9.office check_f497d4000a5c_9.task = .yes ∧ routeCheck check_f497d4000a5c_9.route e = .yes :=
  completed_iff check_f497d4000a5c_9 e
example : tests check_f497d4000a5c_9 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《镇江市非物质文化遗产项目代表性传承人条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ee27a724a
原文节选
第二十五条（节选）　市、辖市（区）文化主管部门对评估优秀的非遗代表性传承人，颁发优秀非遗代表性传承人证书，并给予奖励。
指定主体实际经办的核对
-/
def check_7da007a04c20_25 : Rule :=
  ⟨"市、辖市（区）文化主管部门", "市、辖市（区）文化主管部门", "对评估优秀的非遗代表性传承人，颁发优秀非遗代表性传承人证书，并给予奖励", .routine⟩
theorem rule_7da007a04c20_25 (e : Evidence) :
    completed check_7da007a04c20_25 e = true ↔ e.sameMatter = true ∧ e.conditions check_7da007a04c20_25.scope = .yes ∧
    e.identity check_7da007a04c20_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_7da007a04c20_25.office check_7da007a04c20_25.task = .yes ∧
    e.recorded check_7da007a04c20_25.office check_7da007a04c20_25.task = .yes ∧ routeCheck check_7da007a04c20_25.route e = .yes :=
  completed_iff check_7da007a04c20_25 e
example : tests check_7da007a04c20_25 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
