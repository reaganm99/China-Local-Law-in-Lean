import LocalLaw.ParallelWorks

/- 核对配套项目与参照工程在明示环节的同步要求。用同一标尺记录各环节的阶段编号，
每个环节分别比较。“同步”“同时”的实际粒度、项目分期及例外须另核。
未列入的环节不参与判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ParallelWorks

/- 《深圳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017405e622eb4e3c
原文节选
第九条（节选）　配套建设的生活垃圾分类设施应当与主体工程同步设计、同步施工、同步验收、同步使用。
配套多阶段核对
-/
def check_c9757f2a337c_9 : Rule := ⟨"配套建设的生活垃圾分类设施", "主体工程", .design, [.construct, .inspect, .use]⟩
theorem rule_c9757f2a337c_9 (e : Evidence) :
    review check_c9757f2a337c_9 e = .met ↔ coordinated check_c9757f2a337c_9 e :=
  coordinated_iff check_c9757f2a337c_9 e
example : tests check_c9757f2a337c_9 =
    [.met, .unmet, .unmet, .pending, .unmet, .pending, .unmet, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
