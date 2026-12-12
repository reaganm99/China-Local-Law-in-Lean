import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《安康市化龙山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019feae62c87003f
原文节选
第三条（节选）　凡在化龙山保护区内及其周边活动的单位和个人，应当遵守本条例。
遵守执行核对
-/
def check_bc198767c740_3 : Rule := ⟨"凡在化龙山保护区内及其周边活动的单位和个人，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_bc198767c740_3 (e : Evidence) :
    review check_bc198767c740_3 e = .unmet ↔ gap check_bc198767c740_3 e :=
  gap_iff check_bc198767c740_3 e
example : tests check_bc198767c740_3 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
