import LocalLaw.ParallelWorks

/- 核对配套项目与参照工程在明示环节的同步要求。用同一标尺记录各环节的阶段编号，
每个环节分别比较。“同步”“同时”的实际粒度、项目分期及例外须另核。
未列入的环节不参与判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ParallelWorks

/- 《成都市公共厕所管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601837c94925031e5
原文节选
第十三条（节选）　按照规定配套建设的公厕应当与建设主体工程同时设计、同时施工、同时验收、同时投入使用。
配套多阶段核对
-/
def check_a88d2e34a41d_13 : Rule := ⟨"按照规定配套建设的公厕", "建设主体工程", .design, [.construct, .inspect, .use]⟩
theorem rule_a88d2e34a41d_13 (e : Evidence) :
    review check_a88d2e34a41d_13 e = .met ↔ coordinated check_a88d2e34a41d_13 e :=
  coordinated_iff check_a88d2e34a41d_13 e
example : tests check_a88d2e34a41d_13 =
    [.met, .unmet, .unmet, .pending, .unmet, .pending, .unmet, .outside, .pending, .pending] := by rfl

/- 《成都市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf92423e06fc
原文节选
第十八条（节选）　配套建设的机动车停车泊位应当与主体工程同步设计、同步施工、同步验收、同步交付使用。
配套多阶段核对
-/
def check_7ec8d810156a_18 : Rule := ⟨"配套建设的机动车停车泊位", "主体工程", .design, [.construct, .inspect, .deliverAndUse]⟩
theorem rule_7ec8d810156a_18 (e : Evidence) :
    review check_7ec8d810156a_18 e = .met ↔ coordinated check_7ec8d810156a_18 e :=
  coordinated_iff check_7ec8d810156a_18 e
example : tests check_7ec8d810156a_18 =
    [.met, .unmet, .unmet, .pending, .unmet, .pending, .unmet, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
