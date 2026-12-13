import LocalLaw.NoUnilateral

/- 仅判断节选中的禁止条件是否同时出现。明示的同意或批准与是否属于擅自实施另行核实。
未触发本项不表示行为获准。不推断其他要求及法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NoUnilateral

/- 《汕尾市电力设施保护和供用电秩序保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0178000295df197b
原文节选
第二十七条（节选）　网络、通信、广播电视等线路不得擅自搭挂架空电力线路及其杆、塔。
擅自行为禁止核对
-/
def check_0a0db946e73b_27 : Rule :=
  ⟨"网络、通信、广播电视等线路不得擅自", "", none, true, "搭挂架空电力线路及其杆、塔"⟩
theorem rule_0a0db946e73b_27 (e : Evidence) :
    review check_0a0db946e73b_27 e = .triggered ↔ triggered check_0a0db946e73b_27 e :=
  triggered_iff check_0a0db946e73b_27 e
example : tests check_0a0db946e73b_27 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

end LocalLaw.Supplement
