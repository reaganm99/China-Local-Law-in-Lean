import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《巴中市红军文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf625d5e4e62
原文节选
第三十条（节选）　可移动红军文物的等级，由红军文物的所有人或者持有人提出申请，文物行政主管部门依法按照相关规定审核确定。
备选经办方的同案记录
-/
def check_05d6aa0fa83f_30 : Rule :=
  ⟨"可移动红军文物的等级，", "红军文物的所有人", .either "持有人", "提出申请，文物行政主管部门依法按照相关规定审核确定"⟩
theorem rule_05d6aa0fa83f_30 (e : Evidence) :
    recorded check_05d6aa0fa83f_30 e = true ↔ e.inScope check_05d6aa0fa83f_30.context = true ∧
      e.sameMatter = true ∧ required check_05d6aa0fa83f_30 e :=
  recorded_iff check_05d6aa0fa83f_30 e
example : tests check_05d6aa0fa83f_30 =
    [true, false, false, false, false, false, false, true, true, true, true, true] := by rfl

end LocalLaw.Supplement
