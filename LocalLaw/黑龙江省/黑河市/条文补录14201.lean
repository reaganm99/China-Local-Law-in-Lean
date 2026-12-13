import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《黑河市城市供热用热办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a33047c5253d
原文节选
第九条（节选）　供热设施更新、改造、维修、养护责任人应当履行责任，因未履行责任造成损失的，由责任人承担。
明列经办方与办理记录
-/
def check_1ea02266a5bf_9 : Rule :=
  ⟨"供热设施更新、改造、维修、养护责任人应当履行责任，因未履行责任造成损失的，", "责任人", .listed, "承担"⟩
theorem rule_1ea02266a5bf_9 (e : Evidence) :
    recorded check_1ea02266a5bf_9 e = true ↔ e.inScope check_1ea02266a5bf_9.context = true ∧
      e.sameMatter = true ∧ required check_1ea02266a5bf_9 e :=
  recorded_iff check_1ea02266a5bf_9 e
example : tests check_1ea02266a5bf_9 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
