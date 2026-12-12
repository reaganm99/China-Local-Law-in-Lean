import LocalLaw.ParallelWorks

/- 核对配套项目与参照工程在明示环节的同步要求。用同一标尺记录各环节的阶段编号，
每个环节分别比较。“同步”“同时”的实际粒度、项目分期及例外须另核。
未列入的环节不参与判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ParallelWorks

/- 《保定市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2f3b7ef83472
原文节选
第三十二条（节选）　配套建设中小学校、幼儿园应当与建设项目同步设计、同步建设、同步验收、同步交付使用。
配套多阶段核对
-/
def check_8fee1b776d0f_32 : Rule := ⟨"配套建设中小学校、幼儿园", "建设项目", .design, [.build, .inspect, .deliverAndUse]⟩
theorem rule_8fee1b776d0f_32 (e : Evidence) :
    review check_8fee1b776d0f_32 e = .met ↔ coordinated check_8fee1b776d0f_32 e :=
  coordinated_iff check_8fee1b776d0f_32 e
example : tests check_8fee1b776d0f_32 =
    [.met, .unmet, .unmet, .pending, .unmet, .pending, .unmet, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
