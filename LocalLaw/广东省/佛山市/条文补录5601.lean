import LocalLaw.ParallelWorks

/- 核对配套项目与参照工程在明示环节的同步要求。用同一标尺记录各环节的阶段编号，
每个环节分别比较。“同步”“同时”的实际粒度、项目分期及例外须另核。
未列入的环节不参与判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ParallelWorks

/- 《佛山市窨井盖安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967ffa28d366ad
原文节选
第七条（节选）　新建、改建、扩建管线工程的窨井盖设施应当与管线工程同步设计、同步施工、同步验收，
配套多阶段核对
-/
def check_180ad57e456b_7 : Rule := ⟨"新建、改建、扩建管线工程的窨井盖设施", "管线工程", .design, [.construct, .inspect]⟩
theorem rule_180ad57e456b_7 (e : Evidence) :
    review check_180ad57e456b_7 e = .met ↔ coordinated check_180ad57e456b_7 e :=
  coordinated_iff check_180ad57e456b_7 e
example : tests check_180ad57e456b_7 =
    [.met, .unmet, .unmet, .pending, .unmet, .pending, .unmet, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
