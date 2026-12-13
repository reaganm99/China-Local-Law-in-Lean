import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《娄底市资江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e33999eca0902
原文节选
第三十一条（节选）　在国家规定的期限内，资江干流全面禁止天然渔业资源生产性捕捞，资江流域其他水域禁捕、限捕管理办法由市、资江流域县(市)人民政府制定。
明列经办方与办理记录
-/
def check_38abec50d712_31 : Rule :=
  ⟨"在国家规定的期限内，资江干流全面禁止天然渔业资源生产性捕捞，资江流域其他水域禁捕、限捕管理办法", "市、资江流域县(市)人民政府", .listed, "制定"⟩
theorem rule_38abec50d712_31 (e : Evidence) :
    recorded check_38abec50d712_31 e = true ↔ e.inScope check_38abec50d712_31.context = true ∧
      e.sameMatter = true ∧ required check_38abec50d712_31 e :=
  recorded_iff check_38abec50d712_31 e
example : tests check_38abec50d712_31 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
