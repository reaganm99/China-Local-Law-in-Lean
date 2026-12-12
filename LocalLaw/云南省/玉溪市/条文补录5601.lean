import LocalLaw.ParallelWorks

/- 核对配套项目与参照工程在明示环节的同步要求。用同一标尺记录各环节的阶段编号，
每个环节分别比较。“同步”“同时”的实际粒度、项目分期及例外须另核。
未列入的环节不参与判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ParallelWorks

/- 《玉溪市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e82a95fdb
原文节选
第十八条（节选）　工程建设项目附属绿化工程应当与主体工程同时规划、同时设计、同时验收。
配套多阶段核对
-/
def check_841d63c6c2e1_18 : Rule := ⟨"工程建设项目附属绿化工程", "主体工程", .plan, [.design, .inspect]⟩
theorem rule_841d63c6c2e1_18 (e : Evidence) :
    review check_841d63c6c2e1_18 e = .met ↔ coordinated check_841d63c6c2e1_18 e :=
  coordinated_iff check_841d63c6c2e1_18 e
example : tests check_841d63c6c2e1_18 =
    [.met, .unmet, .unmet, .pending, .unmet, .pending, .unmet, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
