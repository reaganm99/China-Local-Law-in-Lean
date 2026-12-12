import LocalLaw.ParallelWorks

/- 核对配套项目与参照工程在明示环节的同步要求。用同一标尺记录各环节的阶段编号，
每个环节分别比较。“同步”“同时”的实际粒度、项目分期及例外须另核。
未列入的环节不参与判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ParallelWorks

/- 《南阳市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670e094c004fa
原文节选
第三十一条（节选）　分期建设的建设项目，配建中小学校、幼儿园应当与首期建设项目同步设计、同步施工、同步验收、同步交付使用。
配套多阶段核对
-/
def check_190ef75e96d2_31 : Rule := ⟨"分期建设的建设项目，配建中小学校、幼儿园", "首期建设项目", .design, [.construct, .inspect, .deliverAndUse]⟩
theorem rule_190ef75e96d2_31 (e : Evidence) :
    review check_190ef75e96d2_31 e = .met ↔ coordinated check_190ef75e96d2_31 e :=
  coordinated_iff check_190ef75e96d2_31 e
example : tests check_190ef75e96d2_31 =
    [.met, .unmet, .unmet, .pending, .unmet, .pending, .unmet, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
