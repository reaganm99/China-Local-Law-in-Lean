import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《苏州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601658a512b0b0e90
原文节选
第十二条（节选）　未实行委托管理或者委托管理约定不明确的，由房屋使用安全责任人负责承担。
明列经办方与办理记录
-/
def check_5d58f81c4c83_12 : Rule :=
  ⟨"未实行委托管理或者委托管理约定不明确的，", "房屋使用安全责任人", .listed, "负责承担"⟩
theorem rule_5d58f81c4c83_12 (e : Evidence) :
    recorded check_5d58f81c4c83_12 e = true ↔ e.inScope check_5d58f81c4c83_12.context = true ∧
      e.sameMatter = true ∧ required check_5d58f81c4c83_12 e :=
  recorded_iff check_5d58f81c4c83_12 e
example : tests check_5d58f81c4c83_12 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
