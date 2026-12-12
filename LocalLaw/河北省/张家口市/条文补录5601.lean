import LocalLaw.ParallelWorks

/- 核对配套项目与参照工程在明示环节的同步要求。用同一标尺记录各环节的阶段编号，
每个环节分别比较。“同步”“同时”的实际粒度、项目分期及例外须另核。
未列入的环节不参与判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ParallelWorks

/- 《张家口市无障碍设施建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa8eb5933104
原文节选
第十三条（节选）　建设项目的无障碍设施应当与主体工程同时设计、同时施工、同时交付使用。
配套多阶段核对
-/
def check_6d97ed1f1c34_13 : Rule := ⟨"建设项目的无障碍设施", "主体工程", .design, [.construct, .deliverAndUse]⟩
theorem rule_6d97ed1f1c34_13 (e : Evidence) :
    review check_6d97ed1f1c34_13 e = .met ↔ coordinated check_6d97ed1f1c34_13 e :=
  coordinated_iff check_6d97ed1f1c34_13 e
example : tests check_6d97ed1f1c34_13 =
    [.met, .unmet, .unmet, .pending, .unmet, .pending, .unmet, .outside, .pending, .pending] := by rfl

/- 《张家口市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda5018316a962d0345a
原文节选
第十一条（节选）　配建的停车场应当与主体工程同步设计、同步施工、同步验收、同步交付使用。
配套多阶段核对
-/
def check_7ffe1730425c_11 : Rule := ⟨"配建的停车场", "主体工程", .design, [.construct, .inspect, .deliverAndUse]⟩
theorem rule_7ffe1730425c_11 (e : Evidence) :
    review check_7ffe1730425c_11 e = .met ↔ coordinated check_7ffe1730425c_11 e :=
  coordinated_iff check_7ffe1730425c_11 e
example : tests check_7ffe1730425c_11 =
    [.met, .unmet, .unmet, .pending, .unmet, .pending, .unmet, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
