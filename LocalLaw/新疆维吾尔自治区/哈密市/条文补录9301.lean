import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《哈密市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc63f6041117f
原文节选
第三十九条（节选）　犬只收容场所应当对下列犬只进行收容：（一）经登记走失且通知后无人认领的犬只；（二）无主犬只；（三）养犬人弃养送交的犬只。
按项核对办理要求
-/
def check_057c25c95265_39 : Rule :=
  ⟨"犬只收容场所应当对下列犬只进行收容：", .duty, ["经登记走失且通知后无人认领的犬只", "无主犬只", "养犬人弃养送交的犬只"]⟩
theorem rule_057c25c95265_39 (i : Nat) (e : Evidence) :
    review check_057c25c95265_39 i e = positive check_057c25c95265_39.mode ↔
    e.scope check_057c25c95265_39.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_057c25c95265_39 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_057c25c95265_39 i e
example : tests check_057c25c95265_39 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《哈密市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197cef50f9f411c
原文节选
第十一条（节选）　下列事项应当由市人民代表大会制定地方性法规：（一）市人民代表大会及其常务委员会的立法制度；（二）本市特别重大事项；（三）市人民代表大会认为应当由其规定的事项。
按项核对地方立法事项
-/
def check_0e16491dc8bb_11 : Rule :=
  ⟨"下列事项应当由市人民代表大会制定地方性法规：", .legislation, ["市人民代表大会及其常务委员会的立法制度", "本市特别重大事项", "市人民代表大会认为应当由其规定的事项"]⟩
theorem rule_0e16491dc8bb_11 (i : Nat) (e : Evidence) :
    review check_0e16491dc8bb_11 i e = positive check_0e16491dc8bb_11.mode ↔
    e.scope check_0e16491dc8bb_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0e16491dc8bb_11 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_0e16491dc8bb_11 i e
example : tests check_0e16491dc8bb_11 =
    [.badIndex, .badIndex, .legislativeMatter, .legislativeMatter, .notMatched, .notMatched, .legislativeMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《哈密市水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc63b68d20c6
原文节选
第二十八条（节选）　取水单位和个人应当按照批准的取水计划取水，超计划取水的，按照下列规定累进加价收费：（一）超计划20%以内的，按征收标准的2倍收取水资源费；（二）超计划20-50%的，按征收标准的3倍收取水资源费；（三）超计划50%以上的，按征收标准的5倍收取水资源费。
按项核对办理要求
-/
def check_e74a124d20f1_28 : Rule :=
  ⟨"取水单位和个人应当按照批准的取水计划取水，超计划取水的，按照下列规定累进加价收费：", .duty, ["超计划20%以内的，按征收标准的2倍收取水资源费", "超计划20-50%的，按征收标准的3倍收取水资源费", "超计划50%以上的，按征收标准的5倍收取水资源费"]⟩
theorem rule_e74a124d20f1_28 (i : Nat) (e : Evidence) :
    review check_e74a124d20f1_28 i e = positive check_e74a124d20f1_28.mode ↔
    e.scope check_e74a124d20f1_28.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e74a124d20f1_28 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_e74a124d20f1_28 i e
example : tests check_e74a124d20f1_28 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
