import LocalLaw.ParallelWorks

/- 核对配套项目与参照工程在明示环节的同步要求。用同一标尺记录各环节的阶段编号，
每个环节分别比较。“同步”“同时”的实际粒度、项目分期及例外须另核。
未列入的环节不参与判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ParallelWorks

/- 《天水市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0667d377b190e
原文节选
第十二条（节选）　海绵城市设施应当与建设工程项目主体工程同步设计、同步施工、同步投入使用。
配套多阶段核对
-/
def check_3391d8373615_12 : Rule := ⟨"海绵城市设施", "建设工程项目主体工程", .design, [.construct, .use]⟩
theorem rule_3391d8373615_12 (e : Evidence) :
    review check_3391d8373615_12 e = .met ↔ coordinated check_3391d8373615_12 e :=
  coordinated_iff check_3391d8373615_12 e
example : tests check_3391d8373615_12 =
    [.met, .unmet, .unmet, .pending, .unmet, .pending, .unmet, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
