import LocalLaw.ParallelWorks

/- 核对配套项目与参照工程在明示环节的同步要求。用同一标尺记录各环节的阶段编号，
每个环节分别比较。“同步”“同时”的实际粒度、项目分期及例外须另核。
未列入的环节不参与判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ParallelWorks

/- 《天津市建筑节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0350571720e
原文节选
第二十一条（节选）　可再生能源利用设施应当与建筑主体工程同步设计、同步施工、同步验收。
配套多阶段核对
-/
def check_733c1a1fa6bb_21 : Rule := ⟨"可再生能源利用设施", "建筑主体工程", .design, [.construct, .inspect]⟩
theorem rule_733c1a1fa6bb_21 (e : Evidence) :
    review check_733c1a1fa6bb_21 e = .met ↔ coordinated check_733c1a1fa6bb_21 e :=
  coordinated_iff check_733c1a1fa6bb_21 e
example : tests check_733c1a1fa6bb_21 =
    [.met, .unmet, .unmet, .pending, .unmet, .pending, .unmet, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
