import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《丽江市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196604083d133da
原文节选
第二十八条（节选）　未能在年度立法计划安排的时间提出地方性法规案的，由有关委员会或者市人民政府负责法制工作的部门向主任会议报告。
备选经办方的同案记录
-/
def check_ce7feb9a3e25_28 : Rule :=
  ⟨"未能在年度立法计划安排的时间提出地方性法规案的，", "有关委员会", .either "市人民政府", "负责法制工作的部门向主任会议报告"⟩
theorem rule_ce7feb9a3e25_28 (e : Evidence) :
    recorded check_ce7feb9a3e25_28 e = true ↔ e.inScope check_ce7feb9a3e25_28.context = true ∧
      e.sameMatter = true ∧ required check_ce7feb9a3e25_28 e :=
  recorded_iff check_ce7feb9a3e25_28 e
example : tests check_ce7feb9a3e25_28 =
    [true, false, false, false, false, false, false, true, true, true, true, true] := by rfl

/- 《丽江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174915f3601749f096cd505d5
原文节选
第二十八条（节选）　市人民政府可以根据本市文明行为促进工作实际，对需要列入重点治理的不文明行为，制定实施重点治理的清单，明确重点治理的时段和区域，并向社会公布，由市、县（区）人民政府以及有关行政管理部门组织实施。
明列经办方与办理记录
-/
def check_7e89b130f6b0_28 : Rule :=
  ⟨"市人民政府可以根据本市文明行为促进工作实际，对需要列入重点治理的不文明行为，制定实施重点治理的清单，明确重点治理的时段和区域，并向社会公布，", "市、县（区）人民政府以及有关行政管理部门", .listed, "组织实施"⟩
theorem rule_7e89b130f6b0_28 (e : Evidence) :
    recorded check_7e89b130f6b0_28 e = true ↔ e.inScope check_7e89b130f6b0_28.context = true ∧
      e.sameMatter = true ∧ required check_7e89b130f6b0_28 e :=
  recorded_iff check_7e89b130f6b0_28 e
example : tests check_7e89b130f6b0_28 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
