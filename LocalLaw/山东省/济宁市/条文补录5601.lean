import LocalLaw.ParallelWorks

/- 核对配套项目与参照工程在明示环节的同步要求。用同一标尺记录各环节的阶段编号，
每个环节分别比较。“同步”“同时”的实际粒度、项目分期及例外须另核。
未列入的环节不参与判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ParallelWorks

/- 《济宁市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fc8cdc17272c
原文节选
第十七条（节选）　建设项目附属绿化工程应当与主体工程同步规划、同步设计，
配套多阶段核对
-/
def check_ff61b9dc1ac9_17 : Rule := ⟨"建设项目附属绿化工程", "主体工程", .plan, [.design]⟩
theorem rule_ff61b9dc1ac9_17 (e : Evidence) :
    review check_ff61b9dc1ac9_17 e = .met ↔ coordinated check_ff61b9dc1ac9_17 e :=
  coordinated_iff check_ff61b9dc1ac9_17 e
example : tests check_ff61b9dc1ac9_17 =
    [.met, .unmet, .unmet, .pending, .unmet, .pending, .unmet, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
