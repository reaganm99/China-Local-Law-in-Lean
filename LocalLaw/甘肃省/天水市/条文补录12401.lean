import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《天水市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016afc561ad5146a
原文节选
第九条（节选）　古树名木保护标牌由市人民政府统一制作和编号，标明古树名木的中文名称、学名、科属、树龄、保护级别、编号、管护责任单位或者个人以及挂牌单位、设置时间等内容。
明列经办方与办理记录
-/
def check_218e73942c8d_9 : Rule :=
  ⟨"古树名木保护标牌", "市人民政府", .listed, "统一制作和编号，标明古树名木的中文名称、学名、科属、树龄、保护级别、编号、管护责任单位或者个人以及挂牌单位、设置时间等内容"⟩
theorem rule_218e73942c8d_9 (e : Evidence) :
    recorded check_218e73942c8d_9 e = true ↔ e.inScope check_218e73942c8d_9.context = true ∧
      e.sameMatter = true ∧ required check_218e73942c8d_9 e :=
  recorded_iff check_218e73942c8d_9 e
example : tests check_218e73942c8d_9 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《天水市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016afc561ad5146a
原文节选
第二十二条（节选）　树龄在五十年以上不满一百年的树木，可以列为古树后续资源，由县区古树名木保护行政主管部门予以登记、管理、保护。
明列经办方与办理记录
-/
def check_218e73942c8d_22 : Rule :=
  ⟨"树龄在五十年以上不满一百年的树木，可以列为古树后续资源，", "县区古树名木保护行政主管部门", .listed, "予以登记、管理、保护"⟩
theorem rule_218e73942c8d_22 (e : Evidence) :
    recorded check_218e73942c8d_22 e = true ↔ e.inScope check_218e73942c8d_22.context = true ∧
      e.sameMatter = true ∧ required check_218e73942c8d_22 e :=
  recorded_iff check_218e73942c8d_22 e
example : tests check_218e73942c8d_22 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
