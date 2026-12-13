import LocalLaw.NoUnilateral

/- 仅判断节选中的禁止条件是否同时出现。明示的同意或批准与是否属于擅自实施另行核实。
未触发本项不表示行为获准。不推断其他要求及法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NoUnilateral

/- 《云南省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192940528ed30e5
原文节选
第十三条（节选）　严禁擅自进行胎儿性别鉴定。
擅自行为禁止核对
-/
def check_edad8907ec2f_13 : Rule :=
  ⟨"严禁擅自", "", none, true, "进行胎儿性别鉴定"⟩
theorem rule_edad8907ec2f_13 (e : Evidence) :
    review check_edad8907ec2f_13 e = .triggered ↔ triggered check_edad8907ec2f_13 e :=
  triggered_iff check_edad8907ec2f_13 e
example : tests check_edad8907ec2f_13 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

end LocalLaw.Supplement
