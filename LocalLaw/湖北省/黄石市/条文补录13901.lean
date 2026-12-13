import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《黄石市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01857a74b5d622e9
原文节选
第三条（节选）　养犬管理遵循政府依法监管、养犬人自律、基层组织参与、社会公众监督相结合的原则。
指定主体实际经办的核对
-/
def check_10b47653f684_3 : Rule :=
  ⟨"养犬管理遵循政府", "养犬管理遵循政府", "依法监管、养犬人自律、基层组织参与、社会公众监督相结合的原则", .routine⟩
theorem rule_10b47653f684_3 (e : Evidence) :
    completed check_10b47653f684_3 e = true ↔ e.sameMatter = true ∧ e.conditions check_10b47653f684_3.scope = .yes ∧
    e.identity check_10b47653f684_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_10b47653f684_3.office check_10b47653f684_3.task = .yes ∧
    e.recorded check_10b47653f684_3.office check_10b47653f684_3.task = .yes ∧ routeCheck check_10b47653f684_3.route e = .yes :=
  completed_iff check_10b47653f684_3 e
example : tests check_10b47653f684_3 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《黄石市矿山生态修复条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032bcc8df2953
原文节选
第四条（节选）　市人民政府统一领导本行政区域内的矿山生态修复，建立政府主导、矿业权人为主体、社会组织和公众共同参与的矿山生态修复体系，协调推进矿山生态修复。
指定主体实际经办的核对
-/
def check_8b5312fe23c7_4 : Rule :=
  ⟨"市人民政府", "市人民政府", "统一领导本行政区域内的矿山生态修复，建立政府主导、矿业权人为主体、社会组织和公众共同参与的矿山生态修复体系，协调推进矿山生态修复", .routine⟩
theorem rule_8b5312fe23c7_4 (e : Evidence) :
    completed check_8b5312fe23c7_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_8b5312fe23c7_4.scope = .yes ∧
    e.identity check_8b5312fe23c7_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_8b5312fe23c7_4.office check_8b5312fe23c7_4.task = .yes ∧
    e.recorded check_8b5312fe23c7_4.office check_8b5312fe23c7_4.task = .yes ∧ routeCheck check_8b5312fe23c7_4.route e = .yes :=
  completed_iff check_8b5312fe23c7_4 e
example : tests check_8b5312fe23c7_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
