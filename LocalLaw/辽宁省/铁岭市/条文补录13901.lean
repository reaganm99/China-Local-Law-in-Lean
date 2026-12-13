import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《铁岭莲花湖国家湿地公园保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8c6c975708f9
原文节选
第五条（节选）　（三）组织开展监督湿地修复工作，恢复湿地功能或者扩大湿地面积。
指定主体实际经办的核对
-/
def check_09a088c37066_5 : Rule :=
  ⟨"（三）组织", "（三）组织", "开展监督湿地修复工作，恢复湿地功能或者扩大湿地面积", .routine⟩
theorem rule_09a088c37066_5 (e : Evidence) :
    completed check_09a088c37066_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_09a088c37066_5.scope = .yes ∧
    e.identity check_09a088c37066_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_09a088c37066_5.office check_09a088c37066_5.task = .yes ∧
    e.recorded check_09a088c37066_5.office check_09a088c37066_5.task = .yes ∧ routeCheck check_09a088c37066_5.route e = .yes :=
  completed_iff check_09a088c37066_5 e
example : tests check_09a088c37066_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
