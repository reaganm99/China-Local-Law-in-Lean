import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《库尔勒市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f3aadc0a82ebc
原文节选
第二十条（节选）　禁养的具体品种和标准由市人民政府确定并及时更新，并向社会公布。
明列经办方与办理记录
-/
def check_abde26052107_20 : Rule :=
  ⟨"禁养的具体品种和标准", "市人民政府", .listed, "确定并及时更新，并向社会公布"⟩
theorem rule_abde26052107_20 (e : Evidence) :
    recorded check_abde26052107_20 e = true ↔ e.inScope check_abde26052107_20.context = true ∧
      e.sameMatter = true ∧ required check_abde26052107_20 e :=
  recorded_iff check_abde26052107_20 e
example : tests check_abde26052107_20 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
