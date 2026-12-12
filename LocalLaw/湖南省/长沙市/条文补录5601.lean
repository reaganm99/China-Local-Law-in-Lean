import LocalLaw.ParallelWorks

/- 核对配套项目与参照工程在明示环节的同步要求。用同一标尺记录各环节的阶段编号，
每个环节分别比较。“同步”“同时”的实际粒度、项目分期及例外须另核。
未列入的环节不参与判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ParallelWorks

/- 《长沙市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2965a67b85
原文节选
第二十二条（节选）　工程建设项目的配套绿化应当与主体工程同步设计，
配套单阶段核对
-/
def check_d1bb891ad64f_22 : Rule := ⟨"工程建设项目的配套绿化", "主体工程", .design, []⟩
theorem rule_d1bb891ad64f_22 (e : Evidence) :
    review check_d1bb891ad64f_22 e = .met ↔ coordinated check_d1bb891ad64f_22 e :=
  coordinated_iff check_d1bb891ad64f_22 e
example : tests check_d1bb891ad64f_22 =
    [.met, .unmet, .unmet, .pending, .met, .met, .unmet, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
