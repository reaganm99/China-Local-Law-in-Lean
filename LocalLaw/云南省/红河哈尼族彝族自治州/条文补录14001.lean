import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《红河哈尼族彝族自治州大屯海长桥海三角海保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017089a6ab001805
原文节选
第五条（节选）　一、二级保护区的具体范围由州人民政府划定公布，设置界桩、明显标识。
明列经办方与办理记录
-/
def check_edd8197f25fa_5 : Rule :=
  ⟨"一、二级保护区的具体范围", "州人民政府", .listed, "划定公布，设置界桩、明显标识"⟩
theorem rule_edd8197f25fa_5 (e : Evidence) :
    recorded check_edd8197f25fa_5 e = true ↔ e.inScope check_edd8197f25fa_5.context = true ∧
      e.sameMatter = true ∧ required check_edd8197f25fa_5 e :=
  recorded_iff check_edd8197f25fa_5 e
example : tests check_edd8197f25fa_5 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
