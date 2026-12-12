import LocalLaw.ParallelWorks

/- 核对配套项目与参照工程在明示环节的同步要求。用同一标尺记录各环节的阶段编号，
每个环节分别比较。“同步”“同时”的实际粒度、项目分期及例外须另核。
未列入的环节不参与判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ParallelWorks

/- 《大庆市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920e266d0918e4
原文节选
第十六条（节选）　海绵城市设施应当与建设项目主体工程同步规划、同步设计、同步施工、同步验收、同步交付使用。
配套多阶段核对
-/
def check_bf5663d9e07e_16 : Rule := ⟨"海绵城市设施", "建设项目主体工程", .plan, [.design, .construct, .inspect, .deliverAndUse]⟩
theorem rule_bf5663d9e07e_16 (e : Evidence) :
    review check_bf5663d9e07e_16 e = .met ↔ coordinated check_bf5663d9e07e_16 e :=
  coordinated_iff check_bf5663d9e07e_16 e
example : tests check_bf5663d9e07e_16 =
    [.met, .unmet, .unmet, .pending, .unmet, .pending, .unmet, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
