import LocalLaw.ParallelWorks

/- 核对配套项目与参照工程在明示环节的同步要求。用同一标尺记录各环节的阶段编号，
每个环节分别比较。“同步”“同时”的实际粒度、项目分期及例外须另核。
未列入的环节不参与判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ParallelWorks

/- 《包头市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056db4adc76bf
原文节选
第十九条（节选）　新建、改建、扩建建设工程、城镇道路等，需要配套建设供水设施的，供水设施应当与主体工程同时设计、同时施工、同时验收、同时交付使用。
配套多阶段核对
-/
def check_dd076b7da067_19 : Rule := ⟨"新建、改建、扩建建设工程、城镇道路等，需要配套建设供水设施的，供水设施", "主体工程", .design, [.construct, .inspect, .deliverAndUse]⟩
theorem rule_dd076b7da067_19 (e : Evidence) :
    review check_dd076b7da067_19 e = .met ↔ coordinated check_dd076b7da067_19 e :=
  coordinated_iff check_dd076b7da067_19 e
example : tests check_dd076b7da067_19 =
    [.met, .unmet, .unmet, .pending, .unmet, .pending, .unmet, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
