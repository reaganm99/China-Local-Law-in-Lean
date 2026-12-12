import LocalLaw.ParallelWorks

/- 核对配套项目与参照工程在明示环节的同步要求。用同一标尺记录各环节的阶段编号，
每个环节分别比较。“同步”“同时”的实际粒度、项目分期及例外须另核。
未列入的环节不参与判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ParallelWorks

/- 《北京市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee5574550764
原文节选
第二十三条（节选）　建设工程附属绿化工程应当与主体工程同步建设。
配套单阶段核对
-/
def check_0073d439641f_23 : Rule := ⟨"建设工程附属绿化工程", "主体工程", .build, []⟩
theorem rule_0073d439641f_23 (e : Evidence) :
    review check_0073d439641f_23 e = .met ↔ coordinated check_0073d439641f_23 e :=
  coordinated_iff check_0073d439641f_23 e
example : tests check_0073d439641f_23 =
    [.met, .unmet, .unmet, .pending, .met, .met, .unmet, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
