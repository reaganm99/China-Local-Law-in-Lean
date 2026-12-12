import LocalLaw.ParallelWorks

/- 核对配套项目与参照工程在明示环节的同步要求。用同一标尺记录各环节的阶段编号，
每个环节分别比较。“同步”“同时”的实际粒度、项目分期及例外须另核。
未列入的环节不参与判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ParallelWorks

/- 《江西省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc1136eb3402
原文节选
第四十五条（节选）　节水设施应当与主体工程同时设计、同时施工、同时投入使用。
配套多阶段核对
-/
def check_a0bbe7789089_45 : Rule := ⟨"节水设施", "主体工程", .design, [.construct, .use]⟩
theorem rule_a0bbe7789089_45 (e : Evidence) :
    review check_a0bbe7789089_45 e = .met ↔ coordinated check_a0bbe7789089_45 e :=
  coordinated_iff check_a0bbe7789089_45 e
example : tests check_a0bbe7789089_45 =
    [.met, .unmet, .unmet, .pending, .unmet, .pending, .unmet, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
