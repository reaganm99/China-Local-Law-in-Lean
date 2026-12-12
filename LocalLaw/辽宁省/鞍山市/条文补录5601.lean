import LocalLaw.ParallelWorks

/- 核对配套项目与参照工程在明示环节的同步要求。用同一标尺记录各环节的阶段编号，
每个环节分别比较。“同步”“同时”的实际粒度、项目分期及例外须另核。
未列入的环节不参与判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ParallelWorks

/- 《鞍山市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0c2bc858f20b1
原文节选
第十五条（节选）　建设工程配套生活垃圾分类设施应当与建设项目主体工程同步设计、同步建设、同步验收、同步交付使用，
配套多阶段核对
-/
def check_6b4fdfd03549_15 : Rule := ⟨"建设工程配套生活垃圾分类设施", "建设项目主体工程", .design, [.build, .inspect, .deliverAndUse]⟩
theorem rule_6b4fdfd03549_15 (e : Evidence) :
    review check_6b4fdfd03549_15 e = .met ↔ coordinated check_6b4fdfd03549_15 e :=
  coordinated_iff check_6b4fdfd03549_15 e
example : tests check_6b4fdfd03549_15 =
    [.met, .unmet, .unmet, .pending, .unmet, .pending, .unmet, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
