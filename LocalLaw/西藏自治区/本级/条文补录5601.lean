import LocalLaw.ParallelWorks

/- 核对配套项目与参照工程在明示环节的同步要求。用同一标尺记录各环节的阶段编号，
每个环节分别比较。“同步”“同时”的实际粒度、项目分期及例外须另核。
未列入的环节不参与判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ParallelWorks

/- 《西藏自治区实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e985d7a15362
原文节选
第六条（节选）　新建、改建、扩建矿山建设工程的安全、卫生设施必须和主体工程同时设计、同时施工、同时投入生产和使用。
配套多阶段核对
-/
def check_6dd67b2d6b66_6 : Rule := ⟨"新建、改建、扩建矿山建设工程的安全、卫生设施", "主体工程", .design, [.construct, .produceAndUse]⟩
theorem rule_6dd67b2d6b66_6 (e : Evidence) :
    review check_6dd67b2d6b66_6 e = .met ↔ coordinated check_6dd67b2d6b66_6 e :=
  coordinated_iff check_6dd67b2d6b66_6 e
example : tests check_6dd67b2d6b66_6 =
    [.met, .unmet, .unmet, .pending, .unmet, .pending, .unmet, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
