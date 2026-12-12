import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《邢台市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601657a64f9a30aab
原文节选
第二条（节选）　在本市行政区域内从事河道采砂及管理活动，应当遵守本条例。
遵守执行核对
-/
def check_f451e0e16617_2 : Rule := ⟨"在本市行政区域内从事河道采砂及管理活动，", some "本市行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_f451e0e16617_2 (e : Evidence) :
    review check_f451e0e16617_2 e = .unmet ↔ gap check_f451e0e16617_2 e :=
  gap_iff check_f451e0e16617_2 e
example : tests check_f451e0e16617_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

end LocalLaw.Supplement
