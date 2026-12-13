import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《汕尾市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b3cb8dc6237
原文节选
第二十二条（节选）　市、县级自然资源主管部门依法开展山体保护范围内探矿、采矿、采石、采砂、取土等情况检查，对不符合山体保护规划的采矿场（含采石场、采砂场、取土场等）制定退出方案，由同级人民政府批准后依法组织实施。
明列经办方与办理记录
-/
def check_d1635d5953e7_22 : Rule :=
  ⟨"市、县级自然资源主管部门依法开展山体保护范围内探矿、采矿、采石、采砂、取土等情况检查，对不符合山体保护规划的采矿场（含采石场、采砂场、取土场等）制定退出方案，", "同级人民政府", .listed, "批准后依法组织实施"⟩
theorem rule_d1635d5953e7_22 (e : Evidence) :
    recorded check_d1635d5953e7_22 e = true ↔ e.inScope check_d1635d5953e7_22.context = true ∧
      e.sameMatter = true ∧ required check_d1635d5953e7_22 e :=
  recorded_iff check_d1635d5953e7_22 e
example : tests check_d1635d5953e7_22 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
