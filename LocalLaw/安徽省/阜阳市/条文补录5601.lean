import LocalLaw.ParallelWorks

/- 核对配套项目与参照工程在明示环节的同步要求。用同一标尺记录各环节的阶段编号，
每个环节分别比较。“同步”“同时”的实际粒度、项目分期及例外须另核。
未列入的环节不参与判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ParallelWorks

/- 《阜阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164cb6c9845071c
原文节选
第二十一条（节选）　建设工程项目配套绿化工程应当与主体工程同步规划、同步设计、同步施工、同步交付使用。
配套多阶段核对
-/
def check_a46551985046_21 : Rule := ⟨"建设工程项目配套绿化工程", "主体工程", .plan, [.design, .construct, .deliverAndUse]⟩
theorem rule_a46551985046_21 (e : Evidence) :
    review check_a46551985046_21 e = .met ↔ coordinated check_a46551985046_21 e :=
  coordinated_iff check_a46551985046_21 e
example : tests check_a46551985046_21 =
    [.met, .unmet, .unmet, .pending, .unmet, .pending, .unmet, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
