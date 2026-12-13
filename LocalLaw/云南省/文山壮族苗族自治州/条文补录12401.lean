import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《文山壮族苗族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965b2b85066610
原文节选
第二十六条（节选）　未能在年度立法计划安排的时间提出地方性法规案的，由有关委员会或者自治州人民政府负责法制工作的部门向主任会议报告。
备选经办方的同案记录
-/
def check_090687d1e266_26 : Rule :=
  ⟨"未能在年度立法计划安排的时间提出地方性法规案的，", "有关委员会", .either "自治州人民政府", "负责法制工作的部门向主任会议报告"⟩
theorem rule_090687d1e266_26 (e : Evidence) :
    recorded check_090687d1e266_26 e = true ↔ e.inScope check_090687d1e266_26.context = true ∧
      e.sameMatter = true ∧ required check_090687d1e266_26 e :=
  recorded_iff check_090687d1e266_26 e
example : tests check_090687d1e266_26 =
    [true, false, false, false, false, false, false, true, true, true, true, true] := by rfl

end LocalLaw.Supplement
