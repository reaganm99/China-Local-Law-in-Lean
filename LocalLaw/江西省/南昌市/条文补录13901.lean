import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《南昌市低碳发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017452bd8863109a
原文节选
第四十条（节选）　市人民政府设立低碳发展专项资金用于低碳发展促进工作，列入财政预算，实行专款专用。
指定主体实际经办的核对
-/
def check_ee196aaff2f9_40 : Rule :=
  ⟨"市人民政府", "市人民政府", "设立低碳发展专项资金用于低碳发展促进工作，列入财政预算，实行专款专用", .routine⟩
theorem rule_ee196aaff2f9_40 (e : Evidence) :
    completed check_ee196aaff2f9_40 e = true ↔ e.sameMatter = true ∧ e.conditions check_ee196aaff2f9_40.scope = .yes ∧
    e.identity check_ee196aaff2f9_40.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_ee196aaff2f9_40.office check_ee196aaff2f9_40.task = .yes ∧
    e.recorded check_ee196aaff2f9_40.office check_ee196aaff2f9_40.task = .yes ∧ routeCheck check_ee196aaff2f9_40.route e = .yes :=
  completed_iff check_ee196aaff2f9_40 e
example : tests check_ee196aaff2f9_40 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《南昌市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010162f61ace3125b8
原文节选
第六条（节选）　各县城乡规划主管部门会同同级文化（文物）主管部门负责所辖区历史文化名镇、名村、历史文化街区、历史风貌区以及历史建筑的保护和管理具体工作。
指定主体共同办理的核对
-/
def check_1b54e1fab548_6 : Rule :=
  ⟨"各县城乡规划主管部门", "各县城乡规划主管部门", "会同同级文化（文物）主管部门负责所辖区历史文化名镇、名村、历史文化街区、历史风貌区以及历史建筑的保护和管理具体工作", .coordination⟩
theorem rule_1b54e1fab548_6 (e : Evidence) :
    completed check_1b54e1fab548_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_1b54e1fab548_6.scope = .yes ∧
    e.identity check_1b54e1fab548_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_1b54e1fab548_6.office check_1b54e1fab548_6.task = .yes ∧
    e.recorded check_1b54e1fab548_6.office check_1b54e1fab548_6.task = .yes ∧ routeCheck check_1b54e1fab548_6.route e = .yes :=
  completed_iff check_1b54e1fab548_6 e
example : tests check_1b54e1fab548_6 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《南昌市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390185f77485b25e99
原文节选
第五条（节选）　市人民政府发展改革主管部门负责统筹协调、指导推动全市数字经济发展工作，并组织实施本条例。
指定主体实际经办的核对
-/
def check_807617607413_5 : Rule :=
  ⟨"市人民政府发展改革主管部门", "市人民政府发展改革主管部门", "负责统筹协调、指导推动全市数字经济发展工作，并组织实施本条例", .routine⟩
theorem rule_807617607413_5 (e : Evidence) :
    completed check_807617607413_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_807617607413_5.scope = .yes ∧
    e.identity check_807617607413_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_807617607413_5.office check_807617607413_5.task = .yes ∧
    e.recorded check_807617607413_5.office check_807617607413_5.task = .yes ∧ routeCheck check_807617607413_5.route e = .yes :=
  completed_iff check_807617607413_5 e
example : tests check_807617607413_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《南昌市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287d57553886
原文节选
第四条（节选）　县、区燃气主管部门按照职责权限负责本行政区域内的燃气管理工作。
指定主体实际经办的核对
-/
def check_dfc427545f59_4 : Rule :=
  ⟨"县、区燃气主管部门", "县、区燃气主管部门", "按照职责权限负责本行政区域内的燃气管理工作", .routine⟩
theorem rule_dfc427545f59_4 (e : Evidence) :
    completed check_dfc427545f59_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_dfc427545f59_4.scope = .yes ∧
    e.identity check_dfc427545f59_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_dfc427545f59_4.office check_dfc427545f59_4.task = .yes ∧
    e.recorded check_dfc427545f59_4.office check_dfc427545f59_4.task = .yes ∧ routeCheck check_dfc427545f59_4.route e = .yes :=
  completed_iff check_dfc427545f59_4 e
example : tests check_dfc427545f59_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《南昌市禁止燃放烟花爆竹规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281955d75a2c
原文节选
第五条（节选）　市、县（区）人民政府组织本规定的实施。
指定主体实际经办的核对
-/
def check_615cfa1435e9_5 : Rule :=
  ⟨"市、县（区）人民政府", "市、县（区）人民政府", "组织本规定的实施", .routine⟩
theorem rule_615cfa1435e9_5 (e : Evidence) :
    completed check_615cfa1435e9_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_615cfa1435e9_5.scope = .yes ∧
    e.identity check_615cfa1435e9_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_615cfa1435e9_5.office check_615cfa1435e9_5.task = .yes ∧
    e.recorded check_615cfa1435e9_5.office check_615cfa1435e9_5.task = .yes ∧ routeCheck check_615cfa1435e9_5.route e = .yes :=
  completed_iff check_615cfa1435e9_5 e
example : tests check_615cfa1435e9_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《南昌市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d2fa2c2ff0f43
原文节选
第五条（节选）　市人民政府生态环境主管部门对全市饮用水水源的生态环境保护和污染防治实施统一监督管理，负责指导推进饮用水水源保护区、准保护区规范化建设，定期调查评估饮用水水源及周边环境状况，监测水源水质等工作。
指定主体实际经办的核对
-/
def check_acf80030145a_5 : Rule :=
  ⟨"市人民政府生态环境主管部门", "市人民政府生态环境主管部门", "对全市饮用水水源的生态环境保护和污染防治实施统一监督管理，负责指导推进饮用水水源保护区、准保护区规范化建设，定期调查评估饮用水水源及周边环境状况，监测水源水质等工作", .routine⟩
theorem rule_acf80030145a_5 (e : Evidence) :
    completed check_acf80030145a_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_acf80030145a_5.scope = .yes ∧
    e.identity check_acf80030145a_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_acf80030145a_5.office check_acf80030145a_5.task = .yes ∧
    e.recorded check_acf80030145a_5.office check_acf80030145a_5.task = .yes ∧ routeCheck check_acf80030145a_5.route e = .yes :=
  completed_iff check_acf80030145a_5 e
example : tests check_acf80030145a_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
