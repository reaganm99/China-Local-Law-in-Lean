import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《七台河市煤矸石污染环境防治和综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143c05f4d6c75
原文节选
第二十九条（节选）　对违反本条例的行为，由生态环境、自然资源、林业和草原、城市管理等有关行政主管部门按照职责分工依法处理。
明列经办方与办理记录
-/
def check_2a112754cd8e_29 : Rule :=
  ⟨"对违反本条例的行为，", "生态环境、自然资源、林业和草原、城市管理等有关行政主管部门", .listed, "按照职责分工依法处理"⟩
theorem rule_2a112754cd8e_29 (e : Evidence) :
    recorded check_2a112754cd8e_29 e = true ↔ e.inScope check_2a112754cd8e_29.context = true ∧
      e.sameMatter = true ∧ required check_2a112754cd8e_29 e :=
  recorded_iff check_2a112754cd8e_29 e
example : tests check_2a112754cd8e_29 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
