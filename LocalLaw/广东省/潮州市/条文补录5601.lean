import LocalLaw.ParallelWorks

/- 核对配套项目与参照工程在明示环节的同步要求。用同一标尺记录各环节的阶段编号，
每个环节分别比较。“同步”“同时”的实际粒度、项目分期及例外须另核。
未列入的环节不参与判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ParallelWorks

/- 《潮州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2068e9d027a74
原文节选
第三十三条（节选）　配套建设的环境卫生设施应当与主体工程同时设计、同时施工、同时验收、同时投入使用。
配套多阶段核对
-/
def check_33d3ab6c70fc_33 : Rule := ⟨"配套建设的环境卫生设施", "主体工程", .design, [.construct, .inspect, .use]⟩
theorem rule_33d3ab6c70fc_33 (e : Evidence) :
    review check_33d3ab6c70fc_33 e = .met ↔ coordinated check_33d3ab6c70fc_33 e :=
  coordinated_iff check_33d3ab6c70fc_33 e
example : tests check_33d3ab6c70fc_33 =
    [.met, .unmet, .unmet, .pending, .unmet, .pending, .unmet, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
