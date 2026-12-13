import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《安顺市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee4d38bf26036
原文节选
第五条（节选）　市人民代表大会及其常务委员会依据本条例第四条第一款的规定，就下列事项可以制定地方性法规：（一）为执行法律、行政法规和省地方性法规的规定，需要根据本行政区域的实际情况作具体规定的事项；（二）法律、行政法规规定由地方制定的事项；（三）属于地方性事务需要制定地方性法规的事项；（四）除《中华人民共和国立法法》第十一条规定的事项外，国家尚未制定法律或者行政法规的，根据本市的具体情况和实际需要先行制定的事项。
按项核对地方立法事项
-/
def check_f014f29b09b3_5 : Rule :=
  ⟨"市人民代表大会及其常务委员会依据本条例第四条第一款的规定，就下列事项可以制定地方性法规：", .legislation, ["为执行法律、行政法规和省地方性法规的规定，需要根据本行政区域的实际情况作具体规定的事项", "法律、行政法规规定由地方制定的事项", "属于地方性事务需要制定地方性法规的事项", "除《中华人民共和国立法法》第十一条规定的事项外，国家尚未制定法律或者行政法规的，根据本市的具体情况和实际需要先行制定的事项"]⟩
theorem rule_f014f29b09b3_5 (i : Nat) (e : Evidence) :
    review check_f014f29b09b3_5 i e = positive check_f014f29b09b3_5.mode ↔
    e.scope check_f014f29b09b3_5.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f014f29b09b3_5 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f014f29b09b3_5 i e
example : tests check_f014f29b09b3_5 =
    [.badIndex, .badIndex, .legislativeMatter, .legislativeMatter, .notMatched, .notMatched, .legislativeMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《安顺市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee4d38bf26036
原文节选
第六条（节选）　下列事项的地方性法规，应当由市人民代表大会通过：（一）法律、行政法规规定应当由市人民代表大会制定地方性法规的事项；（二）本行政区域内特别重大事项、市人民代表大会认为应当由市人民代表大会制定的事项。
按项核对办理要求
-/
def check_f014f29b09b3_6 : Rule :=
  ⟨"下列事项的地方性法规，应当由市人民代表大会通过：", .duty, ["法律、行政法规规定应当由市人民代表大会制定地方性法规的事项", "本行政区域内特别重大事项、市人民代表大会认为应当由市人民代表大会制定的事项"]⟩
theorem rule_f014f29b09b3_6 (i : Nat) (e : Evidence) :
    review check_f014f29b09b3_6 i e = positive check_f014f29b09b3_6.mode ↔
    e.scope check_f014f29b09b3_6.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f014f29b09b3_6 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f014f29b09b3_6 i e
example : tests check_f014f29b09b3_6 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
