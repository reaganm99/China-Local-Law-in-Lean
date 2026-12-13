import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《通化市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0476c31a5e5c
原文节选
第五条（节选）　市房屋征收经办中心是市人民政府确定的房屋征收部门（以下称房屋征收部门），负责组织实施由市人民政府作出征收决定的房屋征收与补偿工作。
明列经办方与办理记录
-/
def check_bd5c2bb2fe08_5 : Rule :=
  ⟨"市房屋征收经办中心是市人民政府确定的房屋征收部门（以下称房屋征收部门），负责组织实施", "市人民政府", .listed, "作出征收决定的房屋征收与补偿工作"⟩
theorem rule_bd5c2bb2fe08_5 (e : Evidence) :
    recorded check_bd5c2bb2fe08_5 e = true ↔ e.inScope check_bd5c2bb2fe08_5.context = true ∧
      e.sameMatter = true ∧ required check_bd5c2bb2fe08_5 e :=
  recorded_iff check_bd5c2bb2fe08_5 e
example : tests check_bd5c2bb2fe08_5 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
