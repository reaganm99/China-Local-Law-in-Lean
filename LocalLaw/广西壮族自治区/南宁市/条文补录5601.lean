import LocalLaw.ParallelWorks

/- 核对配套项目与参照工程在明示环节的同步要求。用同一标尺记录各环节的阶段编号，
每个环节分别比较。“同步”“同时”的实际粒度、项目分期及例外须另核。
未列入的环节不参与判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ParallelWorks

/- 《南宁市中小学校幼儿园用地保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bc1827de82eab
原文节选
第十六条（节选）　住宅建设项目配套建设的中小学校、幼儿园应当与开工建设的首期项目同时规划、同时设计、同时建设、同时验收、同时交付使用。
配套多阶段核对
-/
def check_b0480dd66ff8_16 : Rule := ⟨"住宅建设项目配套建设的中小学校、幼儿园", "开工建设的首期项目", .plan, [.design, .build, .inspect, .deliverAndUse]⟩
theorem rule_b0480dd66ff8_16 (e : Evidence) :
    review check_b0480dd66ff8_16 e = .met ↔ coordinated check_b0480dd66ff8_16 e :=
  coordinated_iff check_b0480dd66ff8_16 e
example : tests check_b0480dd66ff8_16 =
    [.met, .unmet, .unmet, .pending, .unmet, .pending, .unmet, .outside, .pending, .pending] := by rfl

/- 《南宁市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081749157b2017499abbff30357
原文节选
第十三条（节选）　配套的生活垃圾分类设施应当与建设项目主体工程同步设计、同步建设、同步验收、同步交付使用，
配套多阶段核对
-/
def check_6a263c1c4962_13 : Rule := ⟨"配套的生活垃圾分类设施", "建设项目主体工程", .design, [.build, .inspect, .deliverAndUse]⟩
theorem rule_6a263c1c4962_13 (e : Evidence) :
    review check_6a263c1c4962_13 e = .met ↔ coordinated check_6a263c1c4962_13 e :=
  coordinated_iff check_6a263c1c4962_13 e
example : tests check_6a263c1c4962_13 =
    [.met, .unmet, .unmet, .pending, .unmet, .pending, .unmet, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
