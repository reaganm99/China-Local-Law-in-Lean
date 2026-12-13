import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《保定市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818180641e14018068e14a486d92
原文节选
第五十七条（节选）　违反本条例规定，工程建设项目的附属园林绿化工程设计方案未经批准或者未按照批准的设计方案进行施工的，由园林绿化主管部门责令停止施工、限期改正或者采取其他补救措施。
明列经办方与办理记录
-/
def check_c0c1300d0bb2_57 : Rule :=
  ⟨"违反本条例规定，工程建设项目的附属园林绿化工程设计方案未经批准或者未按照批准的设计方案进行施工的，", "园林绿化主管部门", .listed, "责令停止施工、限期改正或者采取其他补救措施"⟩
theorem rule_c0c1300d0bb2_57 (e : Evidence) :
    recorded check_c0c1300d0bb2_57 e = true ↔ e.inScope check_c0c1300d0bb2_57.context = true ∧
      e.sameMatter = true ∧ required check_c0c1300d0bb2_57 e :=
  recorded_iff check_c0c1300d0bb2_57 e
example : tests check_c0c1300d0bb2_57 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
