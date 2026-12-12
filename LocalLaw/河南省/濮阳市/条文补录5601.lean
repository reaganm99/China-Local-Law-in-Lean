import LocalLaw.ParallelWorks

/- 核对配套项目与参照工程在明示环节的同步要求。用同一标尺记录各环节的阶段编号，
每个环节分别比较。“同步”“同时”的实际粒度、项目分期及例外须另核。
未列入的环节不参与判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ParallelWorks

/- 《濮阳市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a91f9c6f33290
原文节选
第二十九条（节选）　分期建设的住宅区建设项目，规划建设的中小学校、幼儿园应当与首期住宅区建设项目同步设计、同步施工、同步验收、同步交付使用。
配套多阶段核对
-/
def check_27540e950a77_29 : Rule := ⟨"分期建设的住宅区建设项目，规划建设的中小学校、幼儿园", "首期住宅区建设项目", .design, [.construct, .inspect, .deliverAndUse]⟩
theorem rule_27540e950a77_29 (e : Evidence) :
    review check_27540e950a77_29 e = .met ↔ coordinated check_27540e950a77_29 e :=
  coordinated_iff check_27540e950a77_29 e
example : tests check_27540e950a77_29 =
    [.met, .unmet, .unmet, .pending, .unmet, .pending, .unmet, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
