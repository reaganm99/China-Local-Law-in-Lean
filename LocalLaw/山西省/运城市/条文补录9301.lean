import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《运城市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196af4ff71c7494
原文节选
第十三条（节选）　下列事项应当由市人民代表大会制定法规：（一）法律规定由市人民代表大会制定法规的事项；（二）本市行政区域内城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面工作中涉及全局且需要制定法规的特别重大事项。
按项核对办理要求
-/
def check_5da7cfe53458_13 : Rule :=
  ⟨"下列事项应当由市人民代表大会制定法规：", .duty, ["法律规定由市人民代表大会制定法规的事项", "本市行政区域内城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面工作中涉及全局且需要制定法规的特别重大事项"]⟩
theorem rule_5da7cfe53458_13 (i : Nat) (e : Evidence) :
    review check_5da7cfe53458_13 i e = positive check_5da7cfe53458_13.mode ↔
    e.scope check_5da7cfe53458_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_5da7cfe53458_13 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_5da7cfe53458_13 i e
example : tests check_5da7cfe53458_13 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
