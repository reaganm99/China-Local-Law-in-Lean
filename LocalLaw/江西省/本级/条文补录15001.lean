import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《江西省林产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d99b640108b1
原文节选
第十五条（节选）　修复和治理费用，由造成污染的责任方承担。
明列经办方与办理记录
-/
def check_cf7acbb8e847_15 : Rule :=
  ⟨"修复和治理费用，", "造成污染的责任方", .listed, "承担"⟩
theorem rule_cf7acbb8e847_15 (e : Evidence) :
    recorded check_cf7acbb8e847_15 e = true ↔ e.inScope check_cf7acbb8e847_15.context = true ∧
      e.sameMatter = true ∧ required check_cf7acbb8e847_15 e :=
  recorded_iff check_cf7acbb8e847_15 e
example : tests check_cf7acbb8e847_15 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
