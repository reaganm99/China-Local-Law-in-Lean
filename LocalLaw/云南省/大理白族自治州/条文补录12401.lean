import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《大理白族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965c81d2031a06
原文节选
第二十五条（节选）　未能在年度立法计划安排的时间提出地方性法规案的，由有关委员会或者自治州人民政府负责法制工作的部门向主任会议报告。
备选经办方的同案记录
-/
def check_0a63a0d2974e_25 : Rule :=
  ⟨"未能在年度立法计划安排的时间提出地方性法规案的，", "有关委员会", .either "自治州人民政府", "负责法制工作的部门向主任会议报告"⟩
theorem rule_0a63a0d2974e_25 (e : Evidence) :
    recorded check_0a63a0d2974e_25 e = true ↔ e.inScope check_0a63a0d2974e_25.context = true ∧
      e.sameMatter = true ∧ required check_0a63a0d2974e_25 e :=
  recorded_iff check_0a63a0d2974e_25 e
example : tests check_0a63a0d2974e_25 =
    [true, false, false, false, false, false, false, true, true, true, true, true] := by rfl

/- 《大理白族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965c81d2031a06
原文节选
第二十九条（节选）　常务委员会第一次审议自治条例、单行条例案，在全体会议上听取提案人的说明，由有关委员会对常务委员会组成人员审议情况进行汇总分析，并对条例的必要性、可行性和体例结构进行重点审议。
明列经办方与办理记录
-/
def check_0a63a0d2974e_29 : Rule :=
  ⟨"常务委员会第一次审议自治条例、单行条例案，在全体会议上听取提案人的说明，", "有关委员会对常务委员会组成人员", .listed, "审议情况进行汇总分析，并对条例的必要性、可行性和体例结构进行重点审议"⟩
theorem rule_0a63a0d2974e_29 (e : Evidence) :
    recorded check_0a63a0d2974e_29 e = true ↔ e.inScope check_0a63a0d2974e_29.context = true ∧
      e.sameMatter = true ∧ required check_0a63a0d2974e_29 e :=
  recorded_iff check_0a63a0d2974e_29 e
example : tests check_0a63a0d2974e_29 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
