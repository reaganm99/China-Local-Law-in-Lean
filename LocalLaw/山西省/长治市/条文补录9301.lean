import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《长治市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83aae2d3724f
原文节选
第十二条（节选）　下列事项应当由市人民代表大会制定法规：（一）本市行政区域内城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面涉及全局且需要制定法规的特别重大事项；（二）法律规定由设区的市的人民代表大会制定法规的事项。
按项核对办理要求
-/
def check_ff67299ea24b_12 : Rule :=
  ⟨"下列事项应当由市人民代表大会制定法规：", .duty, ["本市行政区域内城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面涉及全局且需要制定法规的特别重大事项", "法律规定由设区的市的人民代表大会制定法规的事项"]⟩
theorem rule_ff67299ea24b_12 (i : Nat) (e : Evidence) :
    review check_ff67299ea24b_12 i e = positive check_ff67299ea24b_12.mode ↔
    e.scope check_ff67299ea24b_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ff67299ea24b_12 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_ff67299ea24b_12 i e
example : tests check_ff67299ea24b_12 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
