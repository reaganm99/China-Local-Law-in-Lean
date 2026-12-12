import LocalLaw.ParallelWorks

/- 核对配套项目与参照工程在明示环节的同步要求。用同一标尺记录各环节的阶段编号，
每个环节分别比较。“同步”“同时”的实际粒度、项目分期及例外须另核。
未列入的环节不参与判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ParallelWorks

/- 《松原市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192adafbdc504b3
原文节选
第十二条（节选）　城市供热专项规划范围内新建、改建、扩建工程，其配套的供热设施应当与主体工程同时设计、同时施工、同时验收。
配套多阶段核对
-/
def check_940757cafb8c_12 : Rule := ⟨"城市供热专项规划范围内新建、改建、扩建工程，其配套的供热设施", "主体工程", .design, [.construct, .inspect]⟩
theorem rule_940757cafb8c_12 (e : Evidence) :
    review check_940757cafb8c_12 e = .met ↔ coordinated check_940757cafb8c_12 e :=
  coordinated_iff check_940757cafb8c_12 e
example : tests check_940757cafb8c_12 =
    [.met, .unmet, .unmet, .pending, .unmet, .pending, .unmet, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
