import LocalLaw.ParallelWorks

/- 核对配套项目与参照工程在明示环节的同步要求。用同一标尺记录各环节的阶段编号，
每个环节分别比较。“同步”“同时”的实际粒度、项目分期及例外须另核。
未列入的环节不参与判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ParallelWorks

/- 《重庆市森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb72cee30f00
原文节选
第二十三条（节选）　经批准在林区内实施的建设项目，其森林防火设施应当与该建设项目同步设计、同步施工、同步验收。
配套多阶段核对
-/
def check_d4537728a74d_23 : Rule := ⟨"经批准在林区内实施的建设项目，其森林防火设施", "该建设项目", .design, [.construct, .inspect]⟩
theorem rule_d4537728a74d_23 (e : Evidence) :
    review check_d4537728a74d_23 e = .met ↔ coordinated check_d4537728a74d_23 e :=
  coordinated_iff check_d4537728a74d_23 e
example : tests check_d4537728a74d_23 =
    [.met, .unmet, .unmet, .pending, .unmet, .pending, .unmet, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
