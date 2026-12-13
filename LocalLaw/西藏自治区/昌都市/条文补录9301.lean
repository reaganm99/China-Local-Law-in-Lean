import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《昌都市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01977d01baa852e1
原文节选
第十二条（节选）　下列事项应当由市人民代表大会制定地方性法规：（一）本市特别重大事项；（二）市人民代表大会及其常务委员会的立法制度；（三）其他应当由市人民代表大会制定地方性法规的事项。
按项核对地方立法事项
-/
def check_b1817d99a17d_12 : Rule :=
  ⟨"下列事项应当由市人民代表大会制定地方性法规：", .legislation, ["本市特别重大事项", "市人民代表大会及其常务委员会的立法制度", "其他应当由市人民代表大会制定地方性法规的事项"]⟩
theorem rule_b1817d99a17d_12 (i : Nat) (e : Evidence) :
    review check_b1817d99a17d_12 i e = positive check_b1817d99a17d_12.mode ↔
    e.scope check_b1817d99a17d_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b1817d99a17d_12 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b1817d99a17d_12 i e
example : tests check_b1817d99a17d_12 =
    [.badIndex, .badIndex, .legislativeMatter, .legislativeMatter, .notMatched, .notMatched, .legislativeMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《昌都市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a013fd61a90784
原文节选
第十八条（节选）　红色资源保护责任人按照下列规定确定：（一）国家所有的，其管理人或者使用人为保护责任人；（二）集体所有的，该集体组织为保护责任人；（三）私人所有的，其所有人或者使用人为保护责任人；（四）权属不明确的，所在地乡镇人民政府、街道办事处为保护责任人，或者由县（区）人民政府指定的专门机构或者专门人员为保护责任人。
按项核对办理规定
-/
def check_4524668c2df9_18 : Rule :=
  ⟨"红色资源保护责任人按照下列规定确定：", .standard, ["国家所有的，其管理人或者使用人为保护责任人", "集体所有的，该集体组织为保护责任人", "私人所有的，其所有人或者使用人为保护责任人", "权属不明确的，所在地乡镇人民政府、街道办事处为保护责任人，或者由县（区）人民政府指定的专门机构或者专门人员为保护责任人"]⟩
theorem rule_4524668c2df9_18 (i : Nat) (e : Evidence) :
    review check_4524668c2df9_18 i e = positive check_4524668c2df9_18.mode ↔
    e.scope check_4524668c2df9_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_4524668c2df9_18 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_4524668c2df9_18 i e
example : tests check_4524668c2df9_18 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
