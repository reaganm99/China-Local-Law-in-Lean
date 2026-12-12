import LocalLaw.ParallelWorks

/- 核对配套项目与参照工程在明示环节的同步要求。用同一标尺记录各环节的阶段编号，
每个环节分别比较。“同步”“同时”的实际粒度、项目分期及例外须另核。
未列入的环节不参与判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ParallelWorks

/- 《湖南省湘江保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612812f8dc537f
原文节选
第六十五条（节选）　过鱼设施应当与拦河工程同时设计、同时施工、同时投入使用。
配套多阶段核对
-/
def check_e44140fc931c_65 : Rule := ⟨"过鱼设施", "拦河工程", .design, [.construct, .use]⟩
theorem rule_e44140fc931c_65 (e : Evidence) :
    review check_e44140fc931c_65 e = .met ↔ coordinated check_e44140fc931c_65 e :=
  coordinated_iff check_e44140fc931c_65 e
example : tests check_e44140fc931c_65 =
    [.met, .unmet, .unmet, .pending, .unmet, .pending, .unmet, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
