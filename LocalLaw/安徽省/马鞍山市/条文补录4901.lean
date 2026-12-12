import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《马鞍山市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a2c183d4d2e
原文节选
第十八条（节选）　单位、家庭和个人应当减少使用或者不使用一次性用品，优先采购可重复使用和再利用产品。机关和企事业单位应当在符合规定的前提下推行无纸化办公，提高再生纸的使用比例，减少使用一次性办公用品，不使用一次性杯具等。
两项义务分句核对
-/
def check_4bf8addc7eae_18 : Rule :=
  ⟨⟨"单位、家庭和个人", .must, "减少使用或者不使用一次性用品，优先采购可重复使用和再利用产品"⟩, ⟨"机关和企事业单位", .must, "在符合规定的前提下推行无纸化办公，提高再生纸的使用比例，减少使用一次性办公用品，不使用一次性杯具等"⟩⟩
theorem rule_4bf8addc7eae_18 (e : Evidence) :
    review check_4bf8addc7eae_18 e = (.satisfied, .satisfied) ↔
      (e.applies true check_4bf8addc7eae_18.first = .yes ∧ e.happened true check_4bf8addc7eae_18.first = desired .must) ∧
      (e.applies false check_4bf8addc7eae_18.second = .yes ∧ e.happened false check_4bf8addc7eae_18.second = desired .must) :=
  both_iff check_4bf8addc7eae_18 e
example : tests check_4bf8addc7eae_18 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
