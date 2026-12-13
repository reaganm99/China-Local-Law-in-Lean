import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《阜新市辽代城址塔墓葬保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187cb5f83742439
原文节选
第二十一条（节选）　公职人员违反本条例规定，滥用职权、玩忽职守、徇私舞弊的，由有关机关依法给予政务处分。
明列经办方与办理记录
-/
def check_4552e5af0e39_21 : Rule :=
  ⟨"公职人员违反本条例规定，滥用职权、玩忽职守、徇私舞弊的，", "有关机关", .listed, "依法给予政务处分"⟩
theorem rule_4552e5af0e39_21 (e : Evidence) :
    recorded check_4552e5af0e39_21 e = true ↔ e.inScope check_4552e5af0e39_21.context = true ∧
      e.sameMatter = true ∧ required check_4552e5af0e39_21 e :=
  recorded_iff check_4552e5af0e39_21 e
example : tests check_4552e5af0e39_21 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
