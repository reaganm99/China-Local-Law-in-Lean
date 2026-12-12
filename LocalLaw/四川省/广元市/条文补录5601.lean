import LocalLaw.ParallelWorks

/- 核对配套项目与参照工程在明示环节的同步要求。用同一标尺记录各环节的阶段编号，
每个环节分别比较。“同步”“同时”的实际粒度、项目分期及例外须另核。
未列入的环节不参与判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ParallelWorks

/- 《广元市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018ba77c766f0b1f
原文节选
第十二条（节选）　海绵城市设施建设应当与城市建设项目主体工程同时设计、同时施工、同时验收、同时投入使用。
配套多阶段核对
-/
def check_f0810309e45a_12 : Rule := ⟨"海绵城市设施建设", "城市建设项目主体工程", .design, [.construct, .inspect, .use]⟩
theorem rule_f0810309e45a_12 (e : Evidence) :
    review check_f0810309e45a_12 e = .met ↔ coordinated check_f0810309e45a_12 e :=
  coordinated_iff check_f0810309e45a_12 e
example : tests check_f0810309e45a_12 =
    [.met, .unmet, .unmet, .pending, .unmet, .pending, .unmet, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
