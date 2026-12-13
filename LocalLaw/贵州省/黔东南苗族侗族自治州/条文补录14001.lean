import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《黔东南苗族侗族自治州㵲阳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069d871ff0009
原文节选
第五十一条（节选）　㵲阳河流域各级人民政府、有关部门违反本条例规定，未履行管理保护职责，由有关机关责令改正，通报批评。
明列经办方与办理记录
-/
def check_5a1b3fc336a1_51 : Rule :=
  ⟨"㵲阳河流域各级人民政府、有关部门违反本条例规定，未履行管理保护职责，", "有关机关", .listed, "责令改正，通报批评"⟩
theorem rule_5a1b3fc336a1_51 (e : Evidence) :
    recorded check_5a1b3fc336a1_51 e = true ↔ e.inScope check_5a1b3fc336a1_51.context = true ∧
      e.sameMatter = true ∧ required check_5a1b3fc336a1_51 e :=
  recorded_iff check_5a1b3fc336a1_51 e
example : tests check_5a1b3fc336a1_51 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
