import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《固原市须弥山石窟保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c972e6fb6
原文节选
第十六条（节选）　因特殊情况需要临摹、复制、拓印须弥山石窟文物，应当根据文物级别，经国家或者自治区人民政府文物行政部门批准，并由原州区文物行政部门进行监督管理，确保文物的安全。
明列经办方与办理记录
-/
def check_03a2da79ab3e_16 : Rule :=
  ⟨"因特殊情况需要临摹、复制、拓印须弥山石窟文物，应当根据文物级别，经国家或者自治区人民政府文物行政部门批准，并", "原州区文物行政部门", .listed, "进行监督管理，确保文物的安全"⟩
theorem rule_03a2da79ab3e_16 (e : Evidence) :
    recorded check_03a2da79ab3e_16 e = true ↔ e.inScope check_03a2da79ab3e_16.context = true ∧
      e.sameMatter = true ∧ required check_03a2da79ab3e_16 e :=
  recorded_iff check_03a2da79ab3e_16 e
example : tests check_03a2da79ab3e_16 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
