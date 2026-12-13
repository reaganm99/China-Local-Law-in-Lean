import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《嘉峪关市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d0ad80d444c
原文节选
第三十九条（节选）　违反本条例第十七条规定，未经批准或者未按照批准的绿化工程设计方案进行施工的，由城管执法部门责令停止施工、限期改正或者采取其他补救措施。
明列经办方与办理记录
-/
def check_8abb29f24d27_39 : Rule :=
  ⟨"违反本条例第十七条规定，未经批准或者未按照批准的绿化工程设计方案进行施工的，", "城管执法部门", .listed, "责令停止施工、限期改正或者采取其他补救措施"⟩
theorem rule_8abb29f24d27_39 (e : Evidence) :
    recorded check_8abb29f24d27_39 e = true ↔ e.inScope check_8abb29f24d27_39.context = true ∧
      e.sameMatter = true ∧ required check_8abb29f24d27_39 e :=
  recorded_iff check_8abb29f24d27_39 e
example : tests check_8abb29f24d27_39 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
