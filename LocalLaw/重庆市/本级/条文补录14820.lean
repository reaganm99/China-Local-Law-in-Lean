import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《重庆市实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5e002208d5
原文节选
第六条（节选）　市和区县（自治县）人民政府及卫生行政部门对在母婴保健工作中做出显著成绩和在母婴保健科学研究中取得显著成果的组织和个人，给予表彰和奖励。
指定主体实际经办的核对
-/
def check_e957d3c4857e_6 : Rule :=
  ⟨"市和区县（自治县）人民政府及卫生行政部门", "市和区县（自治县）人民政府及卫生行政部门", "对在母婴保健工作中做出显著成绩和在母婴保健科学研究中取得显著成果的组织和个人，给予表彰和奖励", .routine⟩
theorem rule_e957d3c4857e_6 (e : Evidence) :
    completed check_e957d3c4857e_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_e957d3c4857e_6.scope = .yes ∧
    e.identity check_e957d3c4857e_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_e957d3c4857e_6.office check_e957d3c4857e_6.task = .yes ∧
    e.recorded check_e957d3c4857e_6.office check_e957d3c4857e_6.task = .yes ∧ routeCheck check_e957d3c4857e_6.route e = .yes :=
  completed_iff check_e957d3c4857e_6 e
example : tests check_e957d3c4857e_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《重庆市实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5e002208d5
原文节选
第二十七条（节选）　卫生行政部门对托儿所、幼儿园卫生保健工作实行统一管理和监督。
指定主体实际经办的核对
-/
def check_e957d3c4857e_27 : Rule :=
  ⟨"卫生行政部门", "卫生行政部门", "对托儿所、幼儿园卫生保健工作实行统一管理和监督", .routine⟩
theorem rule_e957d3c4857e_27 (e : Evidence) :
    completed check_e957d3c4857e_27 e = true ↔ e.sameMatter = true ∧ e.conditions check_e957d3c4857e_27.scope = .yes ∧
    e.identity check_e957d3c4857e_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_e957d3c4857e_27.office check_e957d3c4857e_27.task = .yes ∧
    e.recorded check_e957d3c4857e_27.office check_e957d3c4857e_27.task = .yes ∧ routeCheck check_e957d3c4857e_27.route e = .yes :=
  completed_iff check_e957d3c4857e_27 e
example : tests check_e957d3c4857e_27 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《重庆市实施《中华人民共和国民族区域自治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f41b5f3428
原文节选
第六条（节选）　市人民政府设立和安排少数民族发展资金、民族工作经费和有关专项资金，支持和帮助民族自治地方加快发展经济、教育、科技、文化、卫生、体育等事业。
指定主体实际经办的核对
-/
def check_637354c87c7d_6 : Rule :=
  ⟨"市人民政府", "市人民政府", "设立和安排少数民族发展资金、民族工作经费和有关专项资金，支持和帮助民族自治地方加快发展经济、教育、科技、文化、卫生、体育等事业", .routine⟩
theorem rule_637354c87c7d_6 (e : Evidence) :
    completed check_637354c87c7d_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_637354c87c7d_6.scope = .yes ∧
    e.identity check_637354c87c7d_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_637354c87c7d_6.office check_637354c87c7d_6.task = .yes ∧
    e.recorded check_637354c87c7d_6.office check_637354c87c7d_6.task = .yes ∧ routeCheck check_637354c87c7d_6.route e = .yes :=
  completed_iff check_637354c87c7d_6 e
example : tests check_637354c87c7d_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《重庆市散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128762272340a
原文节选
第七条（节选）　对民族团结进步事业作出显著成绩和贡献的集体、个人，由各级人民政府或民族事务主管部门按有关规定，给予表彰奖励。
指定主体实际经办的核对
-/
def check_e64bb3ae9cd4_7 : Rule :=
  ⟨"对民族团结进步事业作出显著成绩和贡献的集体、个人，由", "各级人民政府或民族事务主管部门", "按有关规定，给予表彰奖励", .routine⟩
theorem rule_e64bb3ae9cd4_7 (e : Evidence) :
    completed check_e64bb3ae9cd4_7 e = true ↔ e.sameMatter = true ∧ e.conditions check_e64bb3ae9cd4_7.scope = .yes ∧
    e.identity check_e64bb3ae9cd4_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_e64bb3ae9cd4_7.office check_e64bb3ae9cd4_7.task = .yes ∧
    e.recorded check_e64bb3ae9cd4_7.office check_e64bb3ae9cd4_7.task = .yes ∧ routeCheck check_e64bb3ae9cd4_7.route e = .yes :=
  completed_iff check_e64bb3ae9cd4_7 e
example : tests check_e64bb3ae9cd4_7 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
