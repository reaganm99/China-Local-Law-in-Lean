import LocalLaw.ParallelWorks

/- 核对配套项目与参照工程在明示环节的同步要求。用同一标尺记录各环节的阶段编号，
每个环节分别比较。“同步”“同时”的实际粒度、项目分期及例外须另核。
未列入的环节不参与判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ParallelWorks

/- 《晋城市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018518dffcb355c4
原文节选
第十五条（节选）　配套建设的停车场应当与主体工程同步设计、同步施工、同步验收、同步交付使用。
配套多阶段核对
-/
def check_75f9b2eea2da_15 : Rule := ⟨"配套建设的停车场", "主体工程", .design, [.construct, .inspect, .deliverAndUse]⟩
theorem rule_75f9b2eea2da_15 (e : Evidence) :
    review check_75f9b2eea2da_15 e = .met ↔ coordinated check_75f9b2eea2da_15 e :=
  coordinated_iff check_75f9b2eea2da_15 e
example : tests check_75f9b2eea2da_15 =
    [.met, .unmet, .unmet, .pending, .unmet, .pending, .unmet, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
