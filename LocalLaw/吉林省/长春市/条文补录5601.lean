import LocalLaw.ParallelWorks

/- 核对配套项目与参照工程在明示环节的同步要求。用同一标尺记录各环节的阶段编号，
每个环节分别比较。“同步”“同时”的实际粒度、项目分期及例外须另核。
未列入的环节不参与判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ParallelWorks

/- 《长春市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5f1d5f1b0a65
原文节选
第十一条（节选）　海绵城市设施应当与建设项目主体工程同步设计、同步施工、同步交付使用。
配套多阶段核对
-/
def check_8538a111b5d9_11 : Rule := ⟨"海绵城市设施", "建设项目主体工程", .design, [.construct, .deliverAndUse]⟩
theorem rule_8538a111b5d9_11 (e : Evidence) :
    review check_8538a111b5d9_11 e = .met ↔ coordinated check_8538a111b5d9_11 e :=
  coordinated_iff check_8538a111b5d9_11 e
example : tests check_8538a111b5d9_11 =
    [.met, .unmet, .unmet, .pending, .unmet, .pending, .unmet, .outside, .pending, .pending] := by rfl

/- 《长春市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba36480e27fe
原文节选
第十六条（节选）　燃气专项规划范围内有新建、改建、扩建工程的，其配套的燃气设施建设应当与主体工程同时设计、同时施工、同时验收。
配套多阶段核对
-/
def check_efdbfeede6b7_16 : Rule := ⟨"燃气专项规划范围内有新建、改建、扩建工程的，其配套的燃气设施建设", "主体工程", .design, [.construct, .inspect]⟩
theorem rule_efdbfeede6b7_16 (e : Evidence) :
    review check_efdbfeede6b7_16 e = .met ↔ coordinated check_efdbfeede6b7_16 e :=
  coordinated_iff check_efdbfeede6b7_16 e
example : tests check_efdbfeede6b7_16 =
    [.met, .unmet, .unmet, .pending, .unmet, .pending, .unmet, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
