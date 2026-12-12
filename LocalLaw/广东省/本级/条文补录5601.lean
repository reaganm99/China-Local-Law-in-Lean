import LocalLaw.ParallelWorks

/- 核对配套项目与参照工程在明示环节的同步要求。用同一标尺记录各环节的阶段编号，
每个环节分别比较。“同步”“同时”的实际粒度、项目分期及例外须另核。
未列入的环节不参与判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ParallelWorks

/- 《广东省城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a210adf2910bf0
原文节选
第三十八条（节选）　配套生活垃圾分类投放、收集、转运设施应当与主体工程同时设计、同时施工、同时交付使用；
配套多阶段核对
-/
def check_f58a6e422c0b_38 : Rule := ⟨"配套生活垃圾分类投放、收集、转运设施", "主体工程", .design, [.construct, .deliverAndUse]⟩
theorem rule_f58a6e422c0b_38 (e : Evidence) :
    review check_f58a6e422c0b_38 e = .met ↔ coordinated check_f58a6e422c0b_38 e :=
  coordinated_iff check_f58a6e422c0b_38 e
example : tests check_f58a6e422c0b_38 =
    [.met, .unmet, .unmet, .pending, .unmet, .pending, .unmet, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
