import LocalLaw.ParallelWorks

/- 核对配套项目与参照工程在明示环节的同步要求。用同一标尺记录各环节的阶段编号，
每个环节分别比较。“同步”“同时”的实际粒度、项目分期及例外须另核。
未列入的环节不参与判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ParallelWorks

/- 《营口市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a3c45ac077a7d
原文节选
第五十二条（节选）　节约用水设施应当与主体工程同时设计、同时施工、同时投入使用。
配套多阶段核对
-/
def check_32a51c9df1f8_52 : Rule := ⟨"节约用水设施", "主体工程", .design, [.construct, .use]⟩
theorem rule_32a51c9df1f8_52 (e : Evidence) :
    review check_32a51c9df1f8_52 e = .met ↔ coordinated check_32a51c9df1f8_52 e :=
  coordinated_iff check_32a51c9df1f8_52 e
example : tests check_32a51c9df1f8_52 =
    [.met, .unmet, .unmet, .pending, .unmet, .pending, .unmet, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
