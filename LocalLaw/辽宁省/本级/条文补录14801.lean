import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《辽宁省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df7f32e8d00d7
原文节选
第四十八条（节选）　常务委员会制定的地方性法规由常务委员会发布公告予以公布。
明列经办方与办理记录
-/
def check_98337048664b_48 : Rule :=
  ⟨"常务委员会制定的地方性法规", "常务委员会", .listed, "发布公告予以公布"⟩
theorem rule_98337048664b_48 (e : Evidence) :
    recorded check_98337048664b_48 e = true ↔ e.inScope check_98337048664b_48.context = true ∧
      e.sameMatter = true ∧ required check_98337048664b_48 e :=
  recorded_iff check_98337048664b_48 e
example : tests check_98337048664b_48 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
