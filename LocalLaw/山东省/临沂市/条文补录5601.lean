import LocalLaw.ParallelWorks

/- 核对配套项目与参照工程在明示环节的同步要求。用同一标尺记录各环节的阶段编号，
每个环节分别比较。“同步”“同时”的实际粒度、项目分期及例外须另核。
未列入的环节不参与判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ParallelWorks

/- 《临沂市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3583bcd63329
原文节选
第二十一条（节选）　建设项目的海绵城市设施应当与主体工程同步设计、同步施工、同步验收、同步投入使用。
配套多阶段核对
-/
def check_8e079a8d6a6a_21 : Rule := ⟨"建设项目的海绵城市设施", "主体工程", .design, [.construct, .inspect, .use]⟩
theorem rule_8e079a8d6a6a_21 (e : Evidence) :
    review check_8e079a8d6a6a_21 e = .met ↔ coordinated check_8e079a8d6a6a_21 e :=
  coordinated_iff check_8e079a8d6a6a_21 e
example : tests check_8e079a8d6a6a_21 =
    [.met, .unmet, .unmet, .pending, .unmet, .pending, .unmet, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
