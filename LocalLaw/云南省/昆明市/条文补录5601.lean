import LocalLaw.ParallelWorks

/- 核对配套项目与参照工程在明示环节的同步要求。用同一标尺记录各环节的阶段编号，
每个环节分别比较。“同步”“同时”的实际粒度、项目分期及例外须另核。
未列入的环节不参与判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ParallelWorks

/- 《昆明市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba32157f6258
原文节选
第二十四条（节选）　可再生能源利用设施应当与建筑主体工程同时设计、同时施工、同时验收。
配套多阶段核对
-/
def check_961704906fb9_24 : Rule := ⟨"可再生能源利用设施", "建筑主体工程", .design, [.construct, .inspect]⟩
theorem rule_961704906fb9_24 (e : Evidence) :
    review check_961704906fb9_24 e = .met ↔ coordinated check_961704906fb9_24 e :=
  coordinated_iff check_961704906fb9_24 e
example : tests check_961704906fb9_24 =
    [.met, .unmet, .unmet, .pending, .unmet, .pending, .unmet, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
