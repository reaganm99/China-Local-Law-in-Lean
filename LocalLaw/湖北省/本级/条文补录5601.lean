import LocalLaw.ParallelWorks

/- 核对配套项目与参照工程在明示环节的同步要求。用同一标尺记录各环节的阶段编号，
每个环节分别比较。“同步”“同时”的实际粒度、项目分期及例外须另核。
未列入的环节不参与判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ParallelWorks

/- 《湖北省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826eb8017b86e4096208f5
原文节选
第二十六条（节选）　集中供热（冷）系统应当与建筑主体工程同步设计、同步施工、同步验收。
配套多阶段核对
-/
def check_eb0208c26ead_26 : Rule := ⟨"集中供热（冷）系统", "建筑主体工程", .design, [.construct, .inspect]⟩
theorem rule_eb0208c26ead_26 (e : Evidence) :
    review check_eb0208c26ead_26 e = .met ↔ coordinated check_eb0208c26ead_26 e :=
  coordinated_iff check_eb0208c26ead_26 e
example : tests check_eb0208c26ead_26 =
    [.met, .unmet, .unmet, .pending, .unmet, .pending, .unmet, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
