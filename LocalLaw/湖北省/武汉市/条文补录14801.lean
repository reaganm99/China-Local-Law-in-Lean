import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《武汉市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280abda64bf2
原文节选
第十三条（节选）　房屋专有部分的日常管理责任由房屋安全责任人依法承担。
明列经办方与办理记录
-/
def check_de65460be91e_13 : Rule :=
  ⟨"房屋专有部分的日常管理责任", "房屋安全责任人", .listed, "依法承担"⟩
theorem rule_de65460be91e_13 (e : Evidence) :
    recorded check_de65460be91e_13 e = true ↔ e.inScope check_de65460be91e_13.context = true ∧
      e.sameMatter = true ∧ required check_de65460be91e_13 e :=
  recorded_iff check_de65460be91e_13 e
example : tests check_de65460be91e_13 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
