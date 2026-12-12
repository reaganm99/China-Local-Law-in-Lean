import LocalLaw.ParallelWorks

/- 核对配套项目与参照工程在明示环节的同步要求。用同一标尺记录各环节的阶段编号，
每个环节分别比较。“同步”“同时”的实际粒度、项目分期及例外须另核。
未列入的环节不参与判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ParallelWorks

/- 《来宾市城市二次供水管理条例（试行）》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187f0a3de1879d3
原文节选
第八条（节选）　配套建设的城市二次供水设施应当与建筑物主体工程同时设计、同时施工、同时交付使用。
配套多阶段核对
-/
def check_e378c312b932_8 : Rule := ⟨"配套建设的城市二次供水设施", "建筑物主体工程", .design, [.construct, .deliverAndUse]⟩
theorem rule_e378c312b932_8 (e : Evidence) :
    review check_e378c312b932_8 e = .met ↔ coordinated check_e378c312b932_8 e :=
  coordinated_iff check_e378c312b932_8 e
example : tests check_e378c312b932_8 =
    [.met, .unmet, .unmet, .pending, .unmet, .pending, .unmet, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
