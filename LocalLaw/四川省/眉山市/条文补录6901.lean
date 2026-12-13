import LocalLaw.NoUnilateral

/- 仅判断节选中的禁止条件是否同时出现。明示的同意或批准与是否属于擅自实施另行核实。
未触发本项不表示行为获准。不推断其他要求及法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NoUnilateral

/- 《眉山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401904355877a3096
原文节选
第三十二条（节选）　物业服务用房、业主委员会议事活动用房属于全体业主共有，建设单位、物业服务人、业主委员会不得擅自改变用途，
擅自行为禁止核对
-/
def check_f8d46ccd85fa_32 : Rule :=
  ⟨"物业服务用房、业主委员会议事活动用房属于全体业主共有，建设单位、物业服务人、业主委员会不得擅自", "", none, true, "改变用途"⟩
theorem rule_f8d46ccd85fa_32 (e : Evidence) :
    review check_f8d46ccd85fa_32 e = .triggered ↔ triggered check_f8d46ccd85fa_32 e :=
  triggered_iff check_f8d46ccd85fa_32 e
example : tests check_f8d46ccd85fa_32 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

end LocalLaw.Supplement
