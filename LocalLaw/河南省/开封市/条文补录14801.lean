import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《开封市文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f92d67f76976
原文节选
第十条（节选）　市、县（区）人民政府应当对下列文物实行重点保护，具体保护措施由市人民政府文物行政主管部门制定并公布。
明列经办方与办理记录
-/
def check_fa2ed1f8c149_10 : Rule :=
  ⟨"市、县（区）人民政府应当对下列文物实行重点保护，具体保护措施", "市人民政府文物行政主管部门", .listed, "制定并公布"⟩
theorem rule_fa2ed1f8c149_10 (e : Evidence) :
    recorded check_fa2ed1f8c149_10 e = true ↔ e.inScope check_fa2ed1f8c149_10.context = true ∧
      e.sameMatter = true ∧ required check_fa2ed1f8c149_10 e :=
  recorded_iff check_fa2ed1f8c149_10 e
example : tests check_fa2ed1f8c149_10 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
