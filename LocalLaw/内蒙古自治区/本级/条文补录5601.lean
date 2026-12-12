import LocalLaw.ParallelWorks

/- 核对配套项目与参照工程在明示环节的同步要求。用同一标尺记录各环节的阶段编号，
每个环节分别比较。“同步”“同时”的实际粒度、项目分期及例外须另核。
未列入的环节不参与判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ParallelWorks

/- 《内蒙古自治区噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056b349af3f65
原文节选
第十四条（节选）　建设项目的噪声污染防治设施应当与主体工程同时设计、同时施工、同时投产使用。
配套多阶段核对
-/
def check_66d365ca3cf3_14 : Rule := ⟨"建设项目的噪声污染防治设施", "主体工程", .design, [.construct, .putInService]⟩
theorem rule_66d365ca3cf3_14 (e : Evidence) :
    review check_66d365ca3cf3_14 e = .met ↔ coordinated check_66d365ca3cf3_14 e :=
  coordinated_iff check_66d365ca3cf3_14 e
example : tests check_66d365ca3cf3_14 =
    [.met, .unmet, .unmet, .pending, .unmet, .pending, .unmet, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
