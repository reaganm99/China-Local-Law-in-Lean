import LocalLaw.NoUnilateral

/- 仅判断节选中的禁止条件是否同时出现。明示的同意或批准与是否属于擅自实施另行核实。
未触发本项不表示行为获准。不推断其他要求及法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NoUnilateral

/- 《崇左市龙峡山保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9e688340681
原文节选
第十七条（节选）　任何组织和个人不得擅自砍伐龙峡山保护范围内的林木，
擅自行为禁止核对
-/
def check_775a4520fdea_17 : Rule :=
  ⟨"任何组织和个人不得擅自", "", none, true, "砍伐龙峡山保护范围内的林木"⟩
theorem rule_775a4520fdea_17 (e : Evidence) :
    review check_775a4520fdea_17 e = .triggered ↔ triggered check_775a4520fdea_17 e :=
  triggered_iff check_775a4520fdea_17 e
example : tests check_775a4520fdea_17 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

end LocalLaw.Supplement
