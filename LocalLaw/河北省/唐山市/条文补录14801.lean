import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《唐山市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b45c18a2e181f
原文节选
第三十三条（节选）　对有严重不良行为的未成年人，未成年人的父母或者其他监护人、所在学校无力管教或者管教无效的，可以向教育部门提出申请，经专门教育指导委员会评估同意后，由教育部门决定送入专门学校、专门班级接受专门教育。
明列经办方与办理记录
-/
def check_81ba530044de_33 : Rule :=
  ⟨"对有严重不良行为的未成年人，未成年人的父母或者其他监护人、所在学校无力管教或者管教无效的，可以向教育部门提出申请，经专门教育指导委员会评估同意后，", "教育部门", .listed, "决定送入专门学校、专门班级接受专门教育"⟩
theorem rule_81ba530044de_33 (e : Evidence) :
    recorded check_81ba530044de_33 e = true ↔ e.inScope check_81ba530044de_33.context = true ∧
      e.sameMatter = true ∧ required check_81ba530044de_33 e :=
  recorded_iff check_81ba530044de_33 e
example : tests check_81ba530044de_33 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
