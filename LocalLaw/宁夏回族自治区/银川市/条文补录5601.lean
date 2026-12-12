import LocalLaw.ParallelWorks

/- 核对配套项目与参照工程在明示环节的同步要求。用同一标尺记录各环节的阶段编号，
每个环节分别比较。“同步”“同时”的实际粒度、项目分期及例外须另核。
未列入的环节不参与判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ParallelWorks

/- 《银川市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194071e20c9373e
原文节选
第十四条（节选）　建设项目的海绵城市设施应当与主体工程同时设计、同时施工、同时验收、同时投入使用。
配套多阶段核对
-/
def check_3d73bede9706_14 : Rule := ⟨"建设项目的海绵城市设施", "主体工程", .design, [.construct, .inspect, .use]⟩
theorem rule_3d73bede9706_14 (e : Evidence) :
    review check_3d73bede9706_14 e = .met ↔ coordinated check_3d73bede9706_14 e :=
  coordinated_iff check_3d73bede9706_14 e
example : tests check_3d73bede9706_14 =
    [.met, .unmet, .unmet, .pending, .unmet, .pending, .unmet, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
