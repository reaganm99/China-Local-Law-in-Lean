import LocalLaw.ParallelWorks

/- 核对配套项目与参照工程在明示环节的同步要求。用同一标尺记录各环节的阶段编号，
每个环节分别比较。“同步”“同时”的实际粒度、项目分期及例外须另核。
未列入的环节不参与判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ParallelWorks

/- 《邵阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01685ac60cbd0f32
原文节选
第十二条（节选）　工程建设项目的配套绿化应当与主体工程同步规划、同步设计，
配套多阶段核对
-/
def check_20e99a3c1324_12 : Rule := ⟨"工程建设项目的配套绿化", "主体工程", .plan, [.design]⟩
theorem rule_20e99a3c1324_12 (e : Evidence) :
    review check_20e99a3c1324_12 e = .met ↔ coordinated check_20e99a3c1324_12 e :=
  coordinated_iff check_20e99a3c1324_12 e
example : tests check_20e99a3c1324_12 =
    [.met, .unmet, .unmet, .pending, .unmet, .pending, .unmet, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
