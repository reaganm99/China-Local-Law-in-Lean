import LocalLaw.NoUnilateral

/- 仅判断节选中的禁止条件是否同时出现。明示的同意或批准与是否属于擅自实施另行核实。
未触发本项不表示行为获准。不推断其他要求及法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NoUnilateral

/- 《鞍山市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8c64af41285
原文节选
第十四条（节选）　凡经批准设置的摊点应使用按市容和环境卫生行政主管部门和市场监督管理部门统一规定式样的经营设施、围挡或遮阳伞，并不得擅自改变经营地点。
擅自行为禁止核对
-/
def check_04c0d6be4552_14 : Rule :=
  ⟨"凡经批准设置的摊点应使用按市容和环境卫生行政主管部门和市场监督管理部门统一规定式样的经营设施、围挡或遮阳伞，并不得擅自", "", none, true, "改变经营地点"⟩
theorem rule_04c0d6be4552_14 (e : Evidence) :
    review check_04c0d6be4552_14 e = .triggered ↔ triggered check_04c0d6be4552_14 e :=
  triggered_iff check_04c0d6be4552_14 e
example : tests check_04c0d6be4552_14 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

end LocalLaw.Supplement
