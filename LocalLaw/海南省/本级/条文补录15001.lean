import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《海南省海洋环境保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285af9861a57
原文节选
第十八条（节选）　对海洋特别保护区应当采取有效的保护措施和科学的开发方式进行特殊管理，具体管理办法由省人民政府制定。
明列经办方与办理记录
-/
def check_cf28889c0d39_18 : Rule :=
  ⟨"对海洋特别保护区应当采取有效的保护措施和科学的开发方式进行特殊管理，具体管理办法", "省人民政府", .listed, "制定"⟩
theorem rule_cf28889c0d39_18 (e : Evidence) :
    recorded check_cf28889c0d39_18 e = true ↔ e.inScope check_cf28889c0d39_18.context = true ∧
      e.sameMatter = true ∧ required check_cf28889c0d39_18 e :=
  recorded_iff check_cf28889c0d39_18 e
example : tests check_cf28889c0d39_18 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
