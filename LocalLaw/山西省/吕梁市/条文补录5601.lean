import LocalLaw.ParallelWorks

/- 核对配套项目与参照工程在明示环节的同步要求。用同一标尺记录各环节的阶段编号，
每个环节分别比较。“同步”“同时”的实际粒度、项目分期及例外须另核。
未列入的环节不参与判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ParallelWorks

/- 《吕梁市城市道路挖掘管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177fb44c75012c0
原文节选
第四条（节选）　新建、改建、扩建城市道路时，地下管线（廊）应当与城市道路同步规划、同步设计、同步建设、同步验收。
配套多阶段核对
-/
def check_05e8330a2d58_4 : Rule := ⟨"新建、改建、扩建城市道路时，地下管线（廊）", "城市道路", .plan, [.design, .build, .inspect]⟩
theorem rule_05e8330a2d58_4 (e : Evidence) :
    review check_05e8330a2d58_4 e = .met ↔ coordinated check_05e8330a2d58_4 e :=
  coordinated_iff check_05e8330a2d58_4 e
example : tests check_05e8330a2d58_4 =
    [.met, .unmet, .unmet, .pending, .unmet, .pending, .unmet, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
