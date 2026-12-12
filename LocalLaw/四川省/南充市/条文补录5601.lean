import LocalLaw.ParallelWorks

/- 核对配套项目与参照工程在明示环节的同步要求。用同一标尺记录各环节的阶段编号，
每个环节分别比较。“同步”“同时”的实际粒度、项目分期及例外须另核。
未列入的环节不参与判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ParallelWorks

/- 《南充市城市景观风貌保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd9bd45350cd
原文节选
第十八条（节选）　新建建筑的景观照明工程应当与建筑同步设计、同步建设、同步验收、同步使用。
配套多阶段核对
-/
def check_cff42ec3936d_18 : Rule := ⟨"新建建筑的景观照明工程", "建筑", .design, [.build, .inspect, .use]⟩
theorem rule_cff42ec3936d_18 (e : Evidence) :
    review check_cff42ec3936d_18 e = .met ↔ coordinated check_cff42ec3936d_18 e :=
  coordinated_iff check_cff42ec3936d_18 e
example : tests check_cff42ec3936d_18 =
    [.met, .unmet, .unmet, .pending, .unmet, .pending, .unmet, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
