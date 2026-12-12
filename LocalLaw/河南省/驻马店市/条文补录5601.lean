import LocalLaw.ParallelWorks

/- 核对配套项目与参照工程在明示环节的同步要求。用同一标尺记录各环节的阶段编号，
每个环节分别比较。“同步”“同时”的实际粒度、项目分期及例外须另核。
未列入的环节不参与判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ParallelWorks

/- 《驻马店市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f0185818deb3d0b76
原文节选
第九条（节选）　分期开发、分期交付使用的建设项目，城市公共汽车客运设施应当与首期建设项目同步交付使用。
配套单阶段核对
-/
def check_a33f5a33cc2b_9 : Rule := ⟨"分期开发、分期交付使用的建设项目，城市公共汽车客运设施", "首期建设项目", .deliverAndUse, []⟩
theorem rule_a33f5a33cc2b_9 (e : Evidence) :
    review check_a33f5a33cc2b_9 e = .met ↔ coordinated check_a33f5a33cc2b_9 e :=
  coordinated_iff check_a33f5a33cc2b_9 e
example : tests check_a33f5a33cc2b_9 =
    [.met, .unmet, .unmet, .pending, .met, .met, .unmet, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
