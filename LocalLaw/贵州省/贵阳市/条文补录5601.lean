import LocalLaw.ParallelWorks

/- 核对配套项目与参照工程在明示环节的同步要求。用同一标尺记录各环节的阶段编号，
每个环节分别比较。“同步”“同时”的实际粒度、项目分期及例外须另核。
未列入的环节不参与判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ParallelWorks

/- 《贵阳市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a17c2777e37da8
原文节选
第十九条（节选）　附属绿化工程应当与建设项目主体工程同时规划、同时设计，
配套多阶段核对
-/
def check_43158a6b936e_19 : Rule := ⟨"附属绿化工程", "建设项目主体工程", .plan, [.design]⟩
theorem rule_43158a6b936e_19 (e : Evidence) :
    review check_43158a6b936e_19 e = .met ↔ coordinated check_43158a6b936e_19 e :=
  coordinated_iff check_43158a6b936e_19 e
example : tests check_43158a6b936e_19 =
    [.met, .unmet, .unmet, .pending, .unmet, .pending, .unmet, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
