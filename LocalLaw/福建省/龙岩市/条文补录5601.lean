import LocalLaw.ParallelWorks

/- 核对配套项目与参照工程在明示环节的同步要求。用同一标尺记录各环节的阶段编号，
每个环节分别比较。“同步”“同时”的实际粒度、项目分期及例外须另核。
未列入的环节不参与判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ParallelWorks

/- 《龙岩市海绵城市条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b425562295fc9
原文节选
第十三条（节选）　海绵城市设施应当与建设项目主体工程同步设计、同步施工、同步投入使用。
配套多阶段核对
-/
def check_3b8c7ecd69cf_13 : Rule := ⟨"海绵城市设施", "建设项目主体工程", .design, [.construct, .use]⟩
theorem rule_3b8c7ecd69cf_13 (e : Evidence) :
    review check_3b8c7ecd69cf_13 e = .met ↔ coordinated check_3b8c7ecd69cf_13 e :=
  coordinated_iff check_3b8c7ecd69cf_13 e
example : tests check_3b8c7ecd69cf_13 =
    [.met, .unmet, .unmet, .pending, .unmet, .pending, .unmet, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
