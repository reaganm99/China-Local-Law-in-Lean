import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《晋中市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019095348f3e0292
原文节选
第八条（节选）　地方性法规可以就下列事项作出规定：（一）为实施法律、行政法规和山西省的地方性法规的规定，需要根据本市实际情况作出具体规定的事项；（二）属于本市行政区域内地方性事务需要制定地方性法规的事项；（三）国家尚未制定法律、行政法规，山西省尚未制定地方性法规，根据本市具体情况，需要制定地方性法规的事项。
按项核对可选方式
-/
def check_f3155e3327e6_8 : Rule :=
  ⟨"地方性法规可以就下列事项作出规定：", .option, ["为实施法律、行政法规和山西省的地方性法规的规定，需要根据本市实际情况作出具体规定的事项", "属于本市行政区域内地方性事务需要制定地方性法规的事项", "国家尚未制定法律、行政法规，山西省尚未制定地方性法规，根据本市具体情况，需要制定地方性法规的事项"]⟩
theorem rule_f3155e3327e6_8 (i : Nat) (e : Evidence) :
    review check_f3155e3327e6_8 i e = positive check_f3155e3327e6_8.mode ↔
    e.scope check_f3155e3327e6_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f3155e3327e6_8 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f3155e3327e6_8 i e
example : tests check_f3155e3327e6_8 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《晋中市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019095348f3e0292
原文节选
第九条（节选）　下列事项应当由市人民代表大会制定地方性法规：（一）法律规定由市人民代表大会制定法规的事项；（二）本市行政区域内城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面涉及全局且需要制定法规的特别重大事项；（三）规范市人民代表大会的自身活动，需要制定法规的事项；（四）对市人民代表大会代表履行职务的问题，需要通过立法作出具体规定的事项。
按项核对地方立法事项
-/
def check_f3155e3327e6_9 : Rule :=
  ⟨"下列事项应当由市人民代表大会制定地方性法规：", .legislation, ["法律规定由市人民代表大会制定法规的事项", "本市行政区域内城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面涉及全局且需要制定法规的特别重大事项", "规范市人民代表大会的自身活动，需要制定法规的事项", "对市人民代表大会代表履行职务的问题，需要通过立法作出具体规定的事项"]⟩
theorem rule_f3155e3327e6_9 (i : Nat) (e : Evidence) :
    review check_f3155e3327e6_9 i e = positive check_f3155e3327e6_9.mode ↔
    e.scope check_f3155e3327e6_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f3155e3327e6_9 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f3155e3327e6_9 i e
example : tests check_f3155e3327e6_9 =
    [.badIndex, .badIndex, .legislativeMatter, .legislativeMatter, .notMatched, .notMatched, .legislativeMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
