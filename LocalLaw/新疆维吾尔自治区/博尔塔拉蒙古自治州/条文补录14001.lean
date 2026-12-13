import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《博尔塔拉蒙古自治州人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f3aa973782e91
原文节选
第四十八条（节选）　常务委员会会议作出的决议、决定，通过的地方性法规及有关补选、辞职、罢免、人事任免等事项，以及发布的各类公告，由常务委员会予以公布，并应当在常务委员会公报和博尔塔拉报等媒体上及时刊登和发布。
明列经办方与办理记录
-/
def check_f49b044c4245_48 : Rule :=
  ⟨"常务委员会会议作出的决议、决定，通过的地方性法规及有关补选、辞职、罢免、人事任免等事项，以及发布的各类公告，", "常务委员会", .listed, "予以公布，并应当在常务委员会公报和博尔塔拉报等媒体上及时刊登和发布"⟩
theorem rule_f49b044c4245_48 (e : Evidence) :
    recorded check_f49b044c4245_48 e = true ↔ e.inScope check_f49b044c4245_48.context = true ∧
      e.sameMatter = true ∧ required check_f49b044c4245_48 e :=
  recorded_iff check_f49b044c4245_48 e
example : tests check_f49b044c4245_48 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
