import LocalLaw.ParallelWorks

/- 核对配套项目与参照工程在明示环节的同步要求。用同一标尺记录各环节的阶段编号，
每个环节分别比较。“同步”“同时”的实际粒度、项目分期及例外须另核。
未列入的环节不参与判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ParallelWorks

/- 《铁岭市城市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b3d3fe702973
原文节选
第十条（节选）　配建、增建停车场应当与主体工程同步设计、同步施工、同步验收、同步使用。
配套多阶段核对
-/
def check_b2fa615ae99b_10 : Rule := ⟨"配建、增建停车场", "主体工程", .design, [.construct, .inspect, .use]⟩
theorem rule_b2fa615ae99b_10 (e : Evidence) :
    review check_b2fa615ae99b_10 e = .met ↔ coordinated check_b2fa615ae99b_10 e :=
  coordinated_iff check_b2fa615ae99b_10 e
example : tests check_b2fa615ae99b_10 =
    [.met, .unmet, .unmet, .pending, .unmet, .pending, .unmet, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
