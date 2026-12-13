import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《资阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01855cc8662a66fd
原文节选
第四十九条（节选）　物业服务人违反本条例第三十五条第一项规定，减少服务内容，降低服务标准，擅自设置收费项目或者提高收费标准的，由市场监管主管部门依法查处。
明列经办方与办理记录
-/
def check_8a1feecfd901_49 : Rule :=
  ⟨"物业服务人违反本条例第三十五条第一项规定，减少服务内容，降低服务标准，擅自设置收费项目或者提高收费标准的，", "市场监管主管部门", .listed, "依法查处"⟩
theorem rule_8a1feecfd901_49 (e : Evidence) :
    recorded check_8a1feecfd901_49 e = true ↔ e.inScope check_8a1feecfd901_49.context = true ∧
      e.sameMatter = true ∧ required check_8a1feecfd901_49 e :=
  recorded_iff check_8a1feecfd901_49 e
example : tests check_8a1feecfd901_49 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
