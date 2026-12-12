import LocalLaw.ParallelWorks

/- 核对配套项目与参照工程在明示环节的同步要求。用同一标尺记录各环节的阶段编号，
每个环节分别比较。“同步”“同时”的实际粒度、项目分期及例外须另核。
未列入的环节不参与判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ParallelWorks

/- 《舟山市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b751ee2364a
原文节选
第二十条（节选）　建设项目的配套绿化工程应当与主体工程同步规划、同步验收、同步交付使用。
配套多阶段核对
-/
def check_c4dc3e24eb88_20 : Rule := ⟨"建设项目的配套绿化工程", "主体工程", .plan, [.inspect, .deliverAndUse]⟩
theorem rule_c4dc3e24eb88_20 (e : Evidence) :
    review check_c4dc3e24eb88_20 e = .met ↔ coordinated check_c4dc3e24eb88_20 e :=
  coordinated_iff check_c4dc3e24eb88_20 e
example : tests check_c4dc3e24eb88_20 =
    [.met, .unmet, .unmet, .pending, .unmet, .pending, .unmet, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
