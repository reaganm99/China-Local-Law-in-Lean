import LocalLaw.ParallelWorks

/- 核对配套项目与参照工程在明示环节的同步要求。用同一标尺记录各环节的阶段编号，
每个环节分别比较。“同步”“同时”的实际粒度、项目分期及例外须另核。
未列入的环节不参与判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ParallelWorks

/- 《呼伦贝尔市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056f1eaf1370b
原文节选
第十六条（节选）　集中式饮用水水源保护工程建设应当与集中式饮用水水源工程建设同时设计、同时施工、同时投入使用。
配套多阶段核对
-/
def check_0e6a442b04a8_16 : Rule := ⟨"集中式饮用水水源保护工程建设", "集中式饮用水水源工程建设", .design, [.construct, .use]⟩
theorem rule_0e6a442b04a8_16 (e : Evidence) :
    review check_0e6a442b04a8_16 e = .met ↔ coordinated check_0e6a442b04a8_16 e :=
  coordinated_iff check_0e6a442b04a8_16 e
example : tests check_0e6a442b04a8_16 =
    [.met, .unmet, .unmet, .pending, .unmet, .pending, .unmet, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
