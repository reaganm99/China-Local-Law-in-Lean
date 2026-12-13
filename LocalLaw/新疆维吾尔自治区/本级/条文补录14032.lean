import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《新疆维吾尔自治区平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c7465f4883e60
原文节选
第四十二条（节选）　对为了国家利益、公共利益或者他人的人身、财产安全，制止违法犯罪、协助有关机关惩治违法犯罪活动等的见义勇为行为，应当按照国家和自治区的有关规定予以奖励和保护。
依规办理核对
-/
def check_3daff42bd4b6_42 : Rule := ⟨"对为了国家利益、公共利益或者他人的人身、财产安全，制止违法犯罪、协助有关机关惩治违法犯罪活动等的见义勇为行为，", none, .applyRule, "国家和自治区的有关规定",
    "国家和自治区的有关规定", [], some "予以奖励和保护"⟩
theorem rule_3daff42bd4b6_42 (e : Evidence) :
    review check_3daff42bd4b6_42 e = .unmet ↔ gap check_3daff42bd4b6_42 e :=
  gap_iff check_3daff42bd4b6_42 e
example : tests check_3daff42bd4b6_42 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
