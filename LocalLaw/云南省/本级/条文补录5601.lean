import LocalLaw.ParallelWorks

/- 核对配套项目与参照工程在明示环节的同步要求。用同一标尺记录各环节的阶段编号，
每个环节分别比较。“同步”“同时”的实际粒度、项目分期及例外须另核。
未列入的环节不参与判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ParallelWorks

/- 《云南省地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019292f684b9308f
原文节选
第九条（节选）　矿山地质环境保护设施应当与矿山建设主体工程同时设计、同时施工、同时投入使用。
配套多阶段核对
-/
def check_e38c14fe24de_9 : Rule := ⟨"矿山地质环境保护设施", "矿山建设主体工程", .design, [.construct, .use]⟩
theorem rule_e38c14fe24de_9 (e : Evidence) :
    review check_e38c14fe24de_9 e = .met ↔ coordinated check_e38c14fe24de_9 e :=
  coordinated_iff check_e38c14fe24de_9 e
example : tests check_e38c14fe24de_9 =
    [.met, .unmet, .unmet, .pending, .unmet, .pending, .unmet, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
