import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《西藏自治区实施《中华人民共和国预防未成年人犯罪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019afbe259c45548
原文节选
第二十六条（节选）　对有严重不良行为的未成年人，未成年人的父母或者其他监护人、所在学校无力管教或者管教无效的，可以向教育行政部门提出申请，经教育行政部门提请专门教育指导委员会评估同意后，由教育行政部门决定送入专门学校接受专门教育。
明列经办方与办理记录
-/
def check_b7d1c1323c52_26 : Rule :=
  ⟨"对有严重不良行为的未成年人，未成年人的父母或者其他监护人、所在学校无力管教或者管教无效的，可以向教育行政部门提出申请，经教育行政部门提请专门教育指导委员会评估同意后，", "教育行政部门", .listed, "决定送入专门学校接受专门教育"⟩
theorem rule_b7d1c1323c52_26 (e : Evidence) :
    recorded check_b7d1c1323c52_26 e = true ↔ e.inScope check_b7d1c1323c52_26.context = true ∧
      e.sameMatter = true ∧ required check_b7d1c1323c52_26 e :=
  recorded_iff check_b7d1c1323c52_26 e
example : tests check_b7d1c1323c52_26 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
