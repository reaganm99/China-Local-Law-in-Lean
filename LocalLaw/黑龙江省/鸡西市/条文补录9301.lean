import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《鸡西市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a3543bac279e
原文节选
第五条（节选）　地方性法规可以就下列事项作出规定：（一）为执行法律、行政法规和黑龙江省地方性法规的规定，需要根据本市实际情况作出具体规定的事项；（二）属于本市行政区域内地方性事务需要制定地方性法规的事项；（三）国家、省尚未制定法律、法规，根据本市具体情况，需要制定地方性法规的事项。
按项核对可选方式
-/
def check_e95efa563557_5 : Rule :=
  ⟨"地方性法规可以就下列事项作出规定：", .option, ["为执行法律、行政法规和黑龙江省地方性法规的规定，需要根据本市实际情况作出具体规定的事项", "属于本市行政区域内地方性事务需要制定地方性法规的事项", "国家、省尚未制定法律、法规，根据本市具体情况，需要制定地方性法规的事项"]⟩
theorem rule_e95efa563557_5 (i : Nat) (e : Evidence) :
    review check_e95efa563557_5 i e = positive check_e95efa563557_5.mode ↔
    e.scope check_e95efa563557_5.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e95efa563557_5 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_e95efa563557_5 i e
example : tests check_e95efa563557_5 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《鸡西市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a3543bac279e
原文节选
第六条（节选）　下列事项应当由市人民代表大会制定地方性法规：（一）市人民代表大会及其常务委员会的立法制度；（二）法律、行政法规规定应当由市人民代表大会制定地方性法规的事项；（三）本行政区域内涉及全局且需要制定地方性法规的特别重大事项；（四）市人民代表大会认为应当由其规定的事项。
按项核对地方立法事项
-/
def check_e95efa563557_6 : Rule :=
  ⟨"下列事项应当由市人民代表大会制定地方性法规：", .legislation, ["市人民代表大会及其常务委员会的立法制度", "法律、行政法规规定应当由市人民代表大会制定地方性法规的事项", "本行政区域内涉及全局且需要制定地方性法规的特别重大事项", "市人民代表大会认为应当由其规定的事项"]⟩
theorem rule_e95efa563557_6 (i : Nat) (e : Evidence) :
    review check_e95efa563557_6 i e = positive check_e95efa563557_6.mode ↔
    e.scope check_e95efa563557_6.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e95efa563557_6 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_e95efa563557_6 i e
example : tests check_e95efa563557_6 =
    [.badIndex, .badIndex, .legislativeMatter, .legislativeMatter, .notMatched, .notMatched, .legislativeMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《鸡西市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920e29cb39191d
原文节选
第二十四条（节选）　养犬人应当妥善处理下列犬只，不能自行处置的，应当将犬只送交收容留检场所：（一）放弃饲养的；（二）超过限养数量的；（三）不符合办理养犬登记条件的。
按项核对办理要求
-/
def check_703164445cdc_24 : Rule :=
  ⟨"养犬人应当妥善处理下列犬只，不能自行处置的，应当将犬只送交收容留检场所：", .duty, ["放弃饲养的", "超过限养数量的", "不符合办理养犬登记条件的"]⟩
theorem rule_703164445cdc_24 (i : Nat) (e : Evidence) :
    review check_703164445cdc_24 i e = positive check_703164445cdc_24.mode ↔
    e.scope check_703164445cdc_24.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_703164445cdc_24 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_703164445cdc_24 i e
example : tests check_703164445cdc_24 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
