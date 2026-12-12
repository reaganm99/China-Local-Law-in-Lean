import LocalLaw.ParallelWorks

/- 核对配套项目与参照工程在明示环节的同步要求。用同一标尺记录各环节的阶段编号，
每个环节分别比较。“同步”“同时”的实际粒度、项目分期及例外须另核。
未列入的环节不参与判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ParallelWorks

/- 《百色市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a255dc4127fb9
原文节选
第十一条（节选）　建设工程项目的海绵城市设施应当与主体工程同步设计、同步施工、同步验收。
配套多阶段核对
-/
def check_0201aaa4c06d_11 : Rule := ⟨"建设工程项目的海绵城市设施", "主体工程", .design, [.construct, .inspect]⟩
theorem rule_0201aaa4c06d_11 (e : Evidence) :
    review check_0201aaa4c06d_11 e = .met ↔ coordinated check_0201aaa4c06d_11 e :=
  coordinated_iff check_0201aaa4c06d_11 e
example : tests check_0201aaa4c06d_11 =
    [.met, .unmet, .unmet, .pending, .unmet, .pending, .unmet, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
