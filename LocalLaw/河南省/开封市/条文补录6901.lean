import LocalLaw.NoUnilateral

/- 仅判断节选中的禁止条件是否同时出现。明示的同意或批准与是否属于擅自实施另行核实。
未触发本项不表示行为获准。不推断其他要求及法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NoUnilateral

/- 《开封市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080880aa91dff
原文节选
第十九条（节选）　未经批准禁止在桥梁、广场、临街建（构）筑物、公用设施、树木上设置招贴栏、报栏、画廊、标示牌，
明示同意或批准门槛核对
-/
def check_9c5f62fb3172_19 : Rule :=
  ⟨"未经批准禁止", "", (some .approval), false, "在桥梁、广场、临街建（构）筑物、公用设施、树木上设置招贴栏、报栏、画廊、标示牌"⟩
theorem rule_9c5f62fb3172_19 (e : Evidence) :
    review check_9c5f62fb3172_19 e = .triggered ↔ triggered check_9c5f62fb3172_19 e :=
  triggered_iff check_9c5f62fb3172_19 e
example : tests check_9c5f62fb3172_19 =
    [.triggered, .triggered, .triggered, .notTriggered, .pending, .outside, .pending, .notTriggered, .pending,
     .notTriggered, .triggered, .triggered, .triggered, .triggered] := by rfl

end LocalLaw.Supplement
