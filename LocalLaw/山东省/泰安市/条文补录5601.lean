import LocalLaw.ParallelWorks

/- 核对配套项目与参照工程在明示环节的同步要求。用同一标尺记录各环节的阶段编号，
每个环节分别比较。“同步”“同时”的实际粒度、项目分期及例外须另核。
未列入的环节不参与判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ParallelWorks

/- 《泰安市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186e51e0c613d
原文节选
第二十二条（节选）　建设项目的附属绿化工程应当与主体工程同时规划、同时设计，
配套多阶段核对
-/
def check_b2c5ca888163_22 : Rule := ⟨"建设项目的附属绿化工程", "主体工程", .plan, [.design]⟩
theorem rule_b2c5ca888163_22 (e : Evidence) :
    review check_b2c5ca888163_22 e = .met ↔ coordinated check_b2c5ca888163_22 e :=
  coordinated_iff check_b2c5ca888163_22 e
example : tests check_b2c5ca888163_22 =
    [.met, .unmet, .unmet, .pending, .unmet, .pending, .unmet, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
