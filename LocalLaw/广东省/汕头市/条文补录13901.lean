import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《汕头市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b58441b161a
原文节选
第三条（节选）　市生态环境主管部门对本行政区域内噪声污染防治实施统一监督管理，协调其他依法行使噪声污染监督管理权的部门对噪声污染防治的监督管理工作。
指定主体实际经办的核对
-/
def check_5c10fbd45c80_3 : Rule :=
  ⟨"市生态环境主管部门", "市生态环境主管部门", "对本行政区域内噪声污染防治实施统一监督管理，协调其他依法行使噪声污染监督管理权的部门对噪声污染防治的监督管理工作", .routine⟩
theorem rule_5c10fbd45c80_3 (e : Evidence) :
    completed check_5c10fbd45c80_3 e = true ↔ e.sameMatter = true ∧ e.conditions check_5c10fbd45c80_3.scope = .yes ∧
    e.identity check_5c10fbd45c80_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_5c10fbd45c80_3.office check_5c10fbd45c80_3.task = .yes ∧
    e.recorded check_5c10fbd45c80_3.office check_5c10fbd45c80_3.task = .yes ∧ routeCheck check_5c10fbd45c80_3.route e = .yes :=
  completed_iff check_5c10fbd45c80_3 e
example : tests check_5c10fbd45c80_3 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《汕头市旅游资源保护和开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c90d2909e3
原文节选
第四条（节选）　各级人民政府统一领导、组织、协调旅游资源的保护和开发管理工作。
指定主体实际经办的核对
-/
def check_80080adb45c9_4 : Rule :=
  ⟨"各级人民政府", "各级人民政府", "统一领导、组织、协调旅游资源的保护和开发管理工作", .routine⟩
theorem rule_80080adb45c9_4 (e : Evidence) :
    completed check_80080adb45c9_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_80080adb45c9_4.scope = .yes ∧
    e.identity check_80080adb45c9_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_80080adb45c9_4.office check_80080adb45c9_4.task = .yes ∧
    e.recorded check_80080adb45c9_4.office check_80080adb45c9_4.task = .yes ∧ routeCheck check_80080adb45c9_4.route e = .yes :=
  completed_iff check_80080adb45c9_4 e
example : tests check_80080adb45c9_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《汕头市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019429dc2a8e2d13
原文节选
第七条（节选）　市人民代表大会及其常务委员会监督检查汕头经济特区法规和汕头市法规的执行。
指定主体实际经办的核对
-/
def check_93fd6904b1ab_7 : Rule :=
  ⟨"市人民代表大会及其常务委员会", "市人民代表大会及其常务委员会", "监督检查汕头经济特区法规和汕头市法规的执行", .routine⟩
theorem rule_93fd6904b1ab_7 (e : Evidence) :
    completed check_93fd6904b1ab_7 e = true ↔ e.sameMatter = true ∧ e.conditions check_93fd6904b1ab_7.scope = .yes ∧
    e.identity check_93fd6904b1ab_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_93fd6904b1ab_7.office check_93fd6904b1ab_7.task = .yes ∧
    e.recorded check_93fd6904b1ab_7.office check_93fd6904b1ab_7.task = .yes ∧ routeCheck check_93fd6904b1ab_7.route e = .yes :=
  completed_iff check_93fd6904b1ab_7 e
example : tests check_93fd6904b1ab_7 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《汕头市练江流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b5459da6441
原文节选
第五条（节选）　市生态环境主管部门负责对本市练江流域水污染防治工作实施统一监督管理，组织实施本条例。
指定主体实际经办的核对
-/
def check_1a86ba00de2b_5 : Rule :=
  ⟨"市生态环境主管部门", "市生态环境主管部门", "负责对本市练江流域水污染防治工作实施统一监督管理，组织实施本条例", .routine⟩
theorem rule_1a86ba00de2b_5 (e : Evidence) :
    completed check_1a86ba00de2b_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_1a86ba00de2b_5.scope = .yes ∧
    e.identity check_1a86ba00de2b_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_1a86ba00de2b_5.office check_1a86ba00de2b_5.task = .yes ∧
    e.recorded check_1a86ba00de2b_5.office check_1a86ba00de2b_5.task = .yes ∧ routeCheck check_1a86ba00de2b_5.route e = .yes :=
  completed_iff check_1a86ba00de2b_5 e
example : tests check_1a86ba00de2b_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
