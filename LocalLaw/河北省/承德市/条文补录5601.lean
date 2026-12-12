import LocalLaw.ParallelWorks

/- 核对配套项目与参照工程在明示环节的同步要求。用同一标尺记录各环节的阶段编号，
每个环节分别比较。“同步”“同时”的实际粒度、项目分期及例外须另核。
未列入的环节不参与判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ParallelWorks

/- 《承德市机动车停车场条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018407f13cf6750d
原文节选
第十六条（节选）　配建停车设施应与建筑物主体工程同时设计、同时施工、同时交付使用。
配套多阶段核对
-/
def check_7715a93d7ca0_16 : Rule := ⟨"配建停车设施", "建筑物主体工程", .design, [.construct, .deliverAndUse]⟩
theorem rule_7715a93d7ca0_16 (e : Evidence) :
    review check_7715a93d7ca0_16 e = .met ↔ coordinated check_7715a93d7ca0_16 e :=
  coordinated_iff check_7715a93d7ca0_16 e
example : tests check_7715a93d7ca0_16 =
    [.met, .unmet, .unmet, .pending, .unmet, .pending, .unmet, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
