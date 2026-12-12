import LocalLaw.ParallelWorks

/- 核对配套项目与参照工程在明示环节的同步要求。用同一标尺记录各环节的阶段编号，
每个环节分别比较。“同步”“同时”的实际粒度、项目分期及例外须另核。
未列入的环节不参与判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ParallelWorks

/- 《焦作市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c761af377094f
原文节选
第二十八条（节选）　配建的中小学校、幼儿园应当与首期住宅建设项目同步规划、同步设计、同步建设、同步验收、同步交付使用。
配套多阶段核对
-/
def check_ac034c418a84_28 : Rule := ⟨"配建的中小学校、幼儿园", "首期住宅建设项目", .plan, [.design, .build, .inspect, .deliverAndUse]⟩
theorem rule_ac034c418a84_28 (e : Evidence) :
    review check_ac034c418a84_28 e = .met ↔ coordinated check_ac034c418a84_28 e :=
  coordinated_iff check_ac034c418a84_28 e
example : tests check_ac034c418a84_28 =
    [.met, .unmet, .unmet, .pending, .unmet, .pending, .unmet, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
