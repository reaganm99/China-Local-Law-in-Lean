import LocalLaw.ParallelWorks

/- 核对配套项目与参照工程在明示环节的同步要求。用同一标尺记录各环节的阶段编号，
每个环节分别比较。“同步”“同时”的实际粒度、项目分期及例外须另核。
未列入的环节不参与判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ParallelWorks

/- 《阳泉市城市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a0199802c38825bb0
原文节选
第二十五条（节选）　配套建设的二次供水设施应当与建筑主体工程同时设计、同时施工、同时验收。
配套多阶段核对
-/
def check_f00cbfab531b_25 : Rule := ⟨"配套建设的二次供水设施", "建筑主体工程", .design, [.construct, .inspect]⟩
theorem rule_f00cbfab531b_25 (e : Evidence) :
    review check_f00cbfab531b_25 e = .met ↔ coordinated check_f00cbfab531b_25 e :=
  coordinated_iff check_f00cbfab531b_25 e
example : tests check_f00cbfab531b_25 =
    [.met, .unmet, .unmet, .pending, .unmet, .pending, .unmet, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
