import LocalLaw.ParallelWorks

/- 核对配套项目与参照工程在明示环节的同步要求。用同一标尺记录各环节的阶段编号，
每个环节分别比较。“同步”“同时”的实际粒度、项目分期及例外须另核。
未列入的环节不参与判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ParallelWorks

/- 《广州市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f2de71140ff1
原文节选
第二十条（节选）　建设工程配套绿化工程应当与主体工程同时建设，同时交付使用。
配套多阶段核对
-/
def check_68e198947cb1_20 : Rule := ⟨"建设工程配套绿化工程", "主体工程", .build, [.deliverAndUse]⟩
theorem rule_68e198947cb1_20 (e : Evidence) :
    review check_68e198947cb1_20 e = .met ↔ coordinated check_68e198947cb1_20 e :=
  coordinated_iff check_68e198947cb1_20 e
example : tests check_68e198947cb1_20 =
    [.met, .unmet, .unmet, .pending, .unmet, .pending, .unmet, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
