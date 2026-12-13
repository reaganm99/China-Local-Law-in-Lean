import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《驻马店市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370177189de9c73489
原文节选
第三十九条（节选）　对不符合安全距离或者影响照明效果的树木,城市照明设施养护、维修单位应当告知城市园林绿化主管部门，由城市园林绿化主管部门组织修剪。
明列经办方与办理记录
-/
def check_6bfc63f50cca_39 : Rule :=
  ⟨"对不符合安全距离或者影响照明效果的树木,城市照明设施养护、维修单位应当告知城市园林绿化主管部门，", "城市园林绿化主管部门", .listed, "组织修剪"⟩
theorem rule_6bfc63f50cca_39 (e : Evidence) :
    recorded check_6bfc63f50cca_39 e = true ↔ e.inScope check_6bfc63f50cca_39.context = true ∧
      e.sameMatter = true ∧ required check_6bfc63f50cca_39 e :=
  recorded_iff check_6bfc63f50cca_39 e
example : tests check_6bfc63f50cca_39 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
