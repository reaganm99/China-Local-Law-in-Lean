import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《哈尔滨市磨盘山水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887bccd3f13
原文节选
第十六条（节选）　水源保护区和准保护区内的单位和个人产生的垃圾、污水、粪便，应当向指定地点倾倒、排放，由有关专业单位统一收集，并按照环境保护规定标准处置。
明列经办方与办理记录
-/
def check_11efe21df3fe_16 : Rule :=
  ⟨"水源保护区和准保护区内的单位和个人产生的垃圾、污水、粪便，应当向指定地点倾倒、排放，", "有关专业单位", .listed, "统一收集，并按照环境保护规定标准处置"⟩
theorem rule_11efe21df3fe_16 (e : Evidence) :
    recorded check_11efe21df3fe_16 e = true ↔ e.inScope check_11efe21df3fe_16.context = true ∧
      e.sameMatter = true ∧ required check_11efe21df3fe_16 e :=
  recorded_iff check_11efe21df3fe_16 e
example : tests check_11efe21df3fe_16 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《哈尔滨市立法听证规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aeef55bff
原文节选
第四十条（节选）　听证报告应当作为审议地方性法规草案的附件材料，由常务委员会秘书长决定，印发有关会议。
明列经办方与办理记录
-/
def check_38db80434386_40 : Rule :=
  ⟨"听证报告应当作为审议地方性法规草案的附件材料，", "常务委员会秘书长", .listed, "决定，印发有关会议"⟩
theorem rule_38db80434386_40 (e : Evidence) :
    recorded check_38db80434386_40 e = true ↔ e.inScope check_38db80434386_40.context = true ∧
      e.sameMatter = true ∧ required check_38db80434386_40 e :=
  recorded_iff check_38db80434386_40 e
example : tests check_38db80434386_40 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
