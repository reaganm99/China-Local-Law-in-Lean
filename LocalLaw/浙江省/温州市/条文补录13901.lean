import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《温州市“两个健康”先行区建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de153cb322efd
原文节选
第四十三条（节选）　市人民政府建立健全“两个健康”评价指标体系，定期开展评价。
指定主体实际经办的核对
-/
def check_9fe79acee7f5_43 : Rule :=
  ⟨"市人民政府", "市人民政府", "建立健全“两个健康”评价指标体系，定期开展评价", .routine⟩
theorem rule_9fe79acee7f5_43 (e : Evidence) :
    completed check_9fe79acee7f5_43 e = true ↔ e.sameMatter = true ∧ e.conditions check_9fe79acee7f5_43.scope = .yes ∧
    e.identity check_9fe79acee7f5_43.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_9fe79acee7f5_43.office check_9fe79acee7f5_43.task = .yes ∧
    e.recorded check_9fe79acee7f5_43.office check_9fe79acee7f5_43.task = .yes ∧ routeCheck check_9fe79acee7f5_43.route e = .yes :=
  completed_iff check_9fe79acee7f5_43 e
example : tests check_9fe79acee7f5_43 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《温州市“两个健康”先行区建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de153cb322efd
原文节选
第四十四条（节选）　市人民政府建立新时代“两个健康”先行区建设工作考核制度，将建设目标完成情况纳入本级有关部门及其负责人和下级人民政府及其负责人综合考核评价内容。
指定主体实际经办的核对
-/
def check_9fe79acee7f5_44 : Rule :=
  ⟨"市人民政府", "市人民政府", "建立新时代“两个健康”先行区建设工作考核制度，将建设目标完成情况纳入本级有关部门及其负责人和下级人民政府及其负责人综合考核评价内容", .routine⟩
theorem rule_9fe79acee7f5_44 (e : Evidence) :
    completed check_9fe79acee7f5_44 e = true ↔ e.sameMatter = true ∧ e.conditions check_9fe79acee7f5_44.scope = .yes ∧
    e.identity check_9fe79acee7f5_44.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_9fe79acee7f5_44.office check_9fe79acee7f5_44.task = .yes ∧
    e.recorded check_9fe79acee7f5_44.office check_9fe79acee7f5_44.task = .yes ∧ routeCheck check_9fe79acee7f5_44.route e = .yes :=
  completed_iff check_9fe79acee7f5_44 e
example : tests check_9fe79acee7f5_44 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《温州市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de1578bf70e43
原文节选
第七条（节选）　乡镇人民政府、街道办事处在本行政区域内组织开展全民阅读促进工作。
指定主体实际经办的核对
-/
def check_880459fb8959_7 : Rule :=
  ⟨"乡镇人民政府、街道办事处", "乡镇人民政府、街道办事处", "在本行政区域内组织开展全民阅读促进工作", .routine⟩
theorem rule_880459fb8959_7 (e : Evidence) :
    completed check_880459fb8959_7 e = true ↔ e.sameMatter = true ∧ e.conditions check_880459fb8959_7.scope = .yes ∧
    e.identity check_880459fb8959_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_880459fb8959_7.office check_880459fb8959_7.task = .yes ∧
    e.recorded check_880459fb8959_7.office check_880459fb8959_7.task = .yes ∧ routeCheck check_880459fb8959_7.route e = .yes :=
  completed_iff check_880459fb8959_7 e
example : tests check_880459fb8959_7 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《温州市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de1578bf70e43
原文节选
第三十四条（节选）　市、县(市、区)人民政府建立全民阅读促进工作激励机制,对作出突出贡献的单位、家庭和个人依法给予褒扬和奖励,宣传先进典型,发挥示范引领效应。
指定主体实际经办的核对
-/
def check_880459fb8959_34 : Rule :=
  ⟨"市、县(市、区)人民政府", "市、县(市、区)人民政府", "建立全民阅读促进工作激励机制,对作出突出贡献的单位、家庭和个人依法给予褒扬和奖励,宣传先进典型,发挥示范引领效应", .routine⟩
theorem rule_880459fb8959_34 (e : Evidence) :
    completed check_880459fb8959_34 e = true ↔ e.sameMatter = true ∧ e.conditions check_880459fb8959_34.scope = .yes ∧
    e.identity check_880459fb8959_34.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_880459fb8959_34.office check_880459fb8959_34.task = .yes ∧
    e.recorded check_880459fb8959_34.office check_880459fb8959_34.task = .yes ∧ routeCheck check_880459fb8959_34.route e = .yes :=
  completed_iff check_880459fb8959_34 e
example : tests check_880459fb8959_34 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《温州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06a80a33c3da3
原文节选
第三十六条（节选）　市、县（市、区）人民政府负责统筹安排生活垃圾收集、运输、处置设施建设，实行生活垃圾分类投放、分类收运和分类处置。
指定主体实际经办的核对
-/
def check_82ed56df4de1_36 : Rule :=
  ⟨"市、县（市、区）人民政府", "市、县（市、区）人民政府", "负责统筹安排生活垃圾收集、运输、处置设施建设，实行生活垃圾分类投放、分类收运和分类处置", .routine⟩
theorem rule_82ed56df4de1_36 (e : Evidence) :
    completed check_82ed56df4de1_36 e = true ↔ e.sameMatter = true ∧ e.conditions check_82ed56df4de1_36.scope = .yes ∧
    e.identity check_82ed56df4de1_36.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_82ed56df4de1_36.office check_82ed56df4de1_36.task = .yes ∧
    e.recorded check_82ed56df4de1_36.office check_82ed56df4de1_36.task = .yes ∧ routeCheck check_82ed56df4de1_36.route e = .yes :=
  completed_iff check_82ed56df4de1_36 e
example : tests check_82ed56df4de1_36 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《温州市荣誉市民条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174ce3cd5b409bc
原文节选
第八条（节选）　市人民政府根据市人民代表大会常务委员会的决定，举行授予荣誉市民称号的仪式，并颁发证书、证章。
指定主体实际经办的核对
-/
def check_3539a86ca16b_8 : Rule :=
  ⟨"市人民政府", "市人民政府", "根据市人民代表大会常务委员会的决定，举行授予荣誉市民称号的仪式，并颁发证书、证章", .routine⟩
theorem rule_3539a86ca16b_8 (e : Evidence) :
    completed check_3539a86ca16b_8 e = true ↔ e.sameMatter = true ∧ e.conditions check_3539a86ca16b_8.scope = .yes ∧
    e.identity check_3539a86ca16b_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_3539a86ca16b_8.office check_3539a86ca16b_8.task = .yes ∧
    e.recorded check_3539a86ca16b_8.office check_3539a86ca16b_8.task = .yes ∧ routeCheck check_3539a86ca16b_8.route e = .yes :=
  completed_iff check_3539a86ca16b_8 e
example : tests check_3539a86ca16b_8 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《温州市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f36a9bb212ce7
原文节选
第二十五条（节选）　市交通运输主管部门会同有关部门制定乘客乘车规范，并向社会公布。
指定主体共同办理的核对
-/
def check_c206b574bfef_25 : Rule :=
  ⟨"市交通运输主管部门", "市交通运输主管部门", "会同有关部门制定乘客乘车规范，并向社会公布", .coordination⟩
theorem rule_c206b574bfef_25 (e : Evidence) :
    completed check_c206b574bfef_25 e = true ↔ e.sameMatter = true ∧ e.conditions check_c206b574bfef_25.scope = .yes ∧
    e.identity check_c206b574bfef_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_c206b574bfef_25.office check_c206b574bfef_25.task = .yes ∧
    e.recorded check_c206b574bfef_25.office check_c206b574bfef_25.task = .yes ∧ routeCheck check_c206b574bfef_25.route e = .yes :=
  completed_iff check_c206b574bfef_25 e
example : tests check_c206b574bfef_25 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

end LocalLaw.Supplement
