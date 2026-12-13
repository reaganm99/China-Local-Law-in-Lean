import LocalLaw.NoUnilateral

/- 仅判断节选中的禁止条件是否同时出现。明示的同意或批准与是否属于擅自实施另行核实。
未触发本项不表示行为获准。不推断其他要求及法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NoUnilateral

/- 《淮南市城市集中供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed02778422e39
原文节选
第二十三条（节选）　未实行以表计量的热用户不得擅自增加用热设施，
擅自行为禁止核对
-/
def check_3915041743a0_23 : Rule :=
  ⟨"未实行以表计量的热用户不得擅自", "", none, true, "增加用热设施"⟩
theorem rule_3915041743a0_23 (e : Evidence) :
    review check_3915041743a0_23 e = .triggered ↔ triggered check_3915041743a0_23 e :=
  triggered_iff check_3915041743a0_23 e
example : tests check_3915041743a0_23 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

end LocalLaw.Supplement
