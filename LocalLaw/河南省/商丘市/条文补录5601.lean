import LocalLaw.ParallelWorks

/- 核对配套项目与参照工程在明示环节的同步要求。用同一标尺记录各环节的阶段编号，
每个环节分别比较。“同步”“同时”的实际粒度、项目分期及例外须另核。
未列入的环节不参与判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ParallelWorks

/- 《商丘市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1697e0d22706
原文节选
第三十条（节选）　配套建设的中小学校、幼儿园应当与居住区建设项目同步规划、同步设计、同步建设、同步验收、同步交付使用。
配套多阶段核对
-/
def check_66a9bb86ca12_30 : Rule := ⟨"配套建设的中小学校、幼儿园", "居住区建设项目", .plan, [.design, .build, .inspect, .deliverAndUse]⟩
theorem rule_66a9bb86ca12_30 (e : Evidence) :
    review check_66a9bb86ca12_30 e = .met ↔ coordinated check_66a9bb86ca12_30 e :=
  coordinated_iff check_66a9bb86ca12_30 e
example : tests check_66a9bb86ca12_30 =
    [.met, .unmet, .unmet, .pending, .unmet, .pending, .unmet, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
