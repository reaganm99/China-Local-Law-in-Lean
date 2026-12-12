import LocalLaw.ParallelWorks

/- 核对配套项目与参照工程在明示环节的同步要求。用同一标尺记录各环节的阶段编号，
每个环节分别比较。“同步”“同时”的实际粒度、项目分期及例外须另核。
未列入的环节不参与判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ParallelWorks

/- 《拉萨市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b756bd6e3ee2
原文节选
第十二条（节选）　海绵城市设施应当与海绵城市设施同步设计、同步施工和同步投入使用。
配套多阶段核对
-/
def check_f4b7430b8971_12 : Rule := ⟨"海绵城市设施", "海绵城市设施", .design, [.construct, .use]⟩
theorem rule_f4b7430b8971_12 (e : Evidence) :
    review check_f4b7430b8971_12 e = .met ↔ coordinated check_f4b7430b8971_12 e :=
  coordinated_iff check_f4b7430b8971_12 e
example : tests check_f4b7430b8971_12 =
    [.met, .unmet, .unmet, .pending, .unmet, .pending, .unmet, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
