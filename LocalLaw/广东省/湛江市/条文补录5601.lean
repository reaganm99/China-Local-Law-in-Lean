import LocalLaw.ParallelWorks

/- 核对配套项目与参照工程在明示环节的同步要求。用同一标尺记录各环节的阶段编号，
每个环节分别比较。“同步”“同时”的实际粒度、项目分期及例外须另核。
未列入的环节不参与判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ParallelWorks

/- 《湛江市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce6f184e15c80
原文节选
第十条（节选）　生活垃圾分类收集、转运设施应当与建设项目主体工程同时设计、同时施工、同时交付使用。
配套多阶段核对
-/
def check_2c29fa8beeac_10 : Rule := ⟨"生活垃圾分类收集、转运设施", "建设项目主体工程", .design, [.construct, .deliverAndUse]⟩
theorem rule_2c29fa8beeac_10 (e : Evidence) :
    review check_2c29fa8beeac_10 e = .met ↔ coordinated check_2c29fa8beeac_10 e :=
  coordinated_iff check_2c29fa8beeac_10 e
example : tests check_2c29fa8beeac_10 =
    [.met, .unmet, .unmet, .pending, .unmet, .pending, .unmet, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
