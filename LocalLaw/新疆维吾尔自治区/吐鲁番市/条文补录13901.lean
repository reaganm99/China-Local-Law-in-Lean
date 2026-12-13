import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《吐鲁番市地下水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c0fb653018c13f478c40e50
原文节选
第七条（节选）　规范农民用水户协会管理，实行地表水地下水两水统管，为用水户提供优质的灌溉服务，降低灌溉成本，提高用水效率，促进农业节水增效。
指定主体实际经办的核对
-/
def check_ae5f29ab3957_7 : Rule :=
  ⟨"规范农民用水户协会", "规范农民用水户协会", "管理，实行地表水地下水两水统管，为用水户提供优质的灌溉服务，降低灌溉成本，提高用水效率，促进农业节水增效", .routine⟩
theorem rule_ae5f29ab3957_7 (e : Evidence) :
    completed check_ae5f29ab3957_7 e = true ↔ e.sameMatter = true ∧ e.conditions check_ae5f29ab3957_7.scope = .yes ∧
    e.identity check_ae5f29ab3957_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_ae5f29ab3957_7.office check_ae5f29ab3957_7.task = .yes ∧
    e.recorded check_ae5f29ab3957_7.office check_ae5f29ab3957_7.task = .yes ∧ routeCheck check_ae5f29ab3957_7.route e = .yes :=
  completed_iff check_ae5f29ab3957_7 e
example : tests check_ae5f29ab3957_7 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《吐鲁番市城乡环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e009d41420062
原文节选
第三条（节选）　城乡环境卫生管理工作实行政府统一领导、部门负责、公众参与、社会监督的原则。
指定主体实际经办的核对
-/
def check_e4f296a0cd49_3 : Rule :=
  ⟨"城乡环境卫生管理工作实行政府", "城乡环境卫生管理工作实行政府", "统一领导、部门负责、公众参与、社会监督的原则", .routine⟩
theorem rule_e4f296a0cd49_3 (e : Evidence) :
    completed check_e4f296a0cd49_3 e = true ↔ e.sameMatter = true ∧ e.conditions check_e4f296a0cd49_3.scope = .yes ∧
    e.identity check_e4f296a0cd49_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_e4f296a0cd49_3.office check_e4f296a0cd49_3.task = .yes ∧
    e.recorded check_e4f296a0cd49_3.office check_e4f296a0cd49_3.task = .yes ∧ routeCheck check_e4f296a0cd49_3.route e = .yes :=
  completed_iff check_e4f296a0cd49_3 e
example : tests check_e4f296a0cd49_3 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《吐鲁番市林木保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0de1547a64fa
原文节选
第九条（节选）　水利部门对生态公益林、绿洲外围防风固沙林利用冬闲水灌溉的按照有关规定免收水费。
指定主体实际经办的核对
-/
def check_25ff0a544b86_9 : Rule :=
  ⟨"水利部门", "水利部门", "对生态公益林、绿洲外围防风固沙林利用冬闲水灌溉的按照有关规定免收水费", .routine⟩
theorem rule_25ff0a544b86_9 (e : Evidence) :
    completed check_25ff0a544b86_9 e = true ↔ e.sameMatter = true ∧ e.conditions check_25ff0a544b86_9.scope = .yes ∧
    e.identity check_25ff0a544b86_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_25ff0a544b86_9.office check_25ff0a544b86_9.task = .yes ∧
    e.recorded check_25ff0a544b86_9.office check_25ff0a544b86_9.task = .yes ∧ routeCheck check_25ff0a544b86_9.route e = .yes :=
  completed_iff check_25ff0a544b86_9 e
example : tests check_25ff0a544b86_9 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《吐鲁番市艾丁湖湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191bc3187084ab8
原文节选
第十七条（节选）　高昌区人民政府林业和草原主管部门按照自然恢复为主、自然恢复和人工修复相结合的原则，组织实施艾丁湖湿地生态修复工作。
指定主体实际经办的核对
-/
def check_32a54ee923d0_17 : Rule :=
  ⟨"高昌区人民政府林业和草原主管部门", "高昌区人民政府林业和草原主管部门", "按照自然恢复为主、自然恢复和人工修复相结合的原则，组织实施艾丁湖湿地生态修复工作", .routine⟩
theorem rule_32a54ee923d0_17 (e : Evidence) :
    completed check_32a54ee923d0_17 e = true ↔ e.sameMatter = true ∧ e.conditions check_32a54ee923d0_17.scope = .yes ∧
    e.identity check_32a54ee923d0_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_32a54ee923d0_17.office check_32a54ee923d0_17.task = .yes ∧
    e.recorded check_32a54ee923d0_17.office check_32a54ee923d0_17.task = .yes ∧ routeCheck check_32a54ee923d0_17.route e = .yes :=
  completed_iff check_32a54ee923d0_17 e
example : tests check_32a54ee923d0_17 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
