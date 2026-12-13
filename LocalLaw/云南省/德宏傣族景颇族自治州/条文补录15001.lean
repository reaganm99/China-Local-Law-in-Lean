import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《德宏傣族景颇族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017089a0f71217ce
原文节选
第二十一条（节选）　露天禁烧区由县（市）人民政府划定。
明列经办方与办理记录
-/
def check_15fd050bfd24_21 : Rule :=
  ⟨"露天禁烧区", "县（市）人民政府", .listed, "划定"⟩
theorem rule_15fd050bfd24_21 (e : Evidence) :
    recorded check_15fd050bfd24_21 e = true ↔ e.inScope check_15fd050bfd24_21.context = true ∧
      e.sameMatter = true ∧ required check_15fd050bfd24_21 e :=
  recorded_iff check_15fd050bfd24_21 e
example : tests check_15fd050bfd24_21 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
