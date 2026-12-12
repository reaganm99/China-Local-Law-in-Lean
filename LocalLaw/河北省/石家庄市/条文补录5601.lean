import LocalLaw.ParallelWorks

/- 核对配套项目与参照工程在明示环节的同步要求。用同一标尺记录各环节的阶段编号，
每个环节分别比较。“同步”“同时”的实际粒度、项目分期及例外须另核。
未列入的环节不参与判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ParallelWorks

/- 《石家庄市教育设施规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193afbef5b6597a
原文节选
第二十四条（节选）　配建的幼儿园应当与住宅建设项目同步规划、同步设计、同步建设、同步验收、同步交付。
配套多阶段核对
-/
def check_cf6832bcf45d_24 : Rule := ⟨"配建的幼儿园", "住宅建设项目", .plan, [.design, .build, .inspect, .deliver]⟩
theorem rule_cf6832bcf45d_24 (e : Evidence) :
    review check_cf6832bcf45d_24 e = .met ↔ coordinated check_cf6832bcf45d_24 e :=
  coordinated_iff check_cf6832bcf45d_24 e
example : tests check_cf6832bcf45d_24 =
    [.met, .unmet, .unmet, .pending, .unmet, .pending, .unmet, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
