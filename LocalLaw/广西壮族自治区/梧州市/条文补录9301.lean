import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《梧州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efe42632f5f35
原文节选
第六条（节选）　下列事项由市人民代表大会制定地方性法规：（一）法律规定由市人民代表大会制定的事项；（二）规范市人民代表大会自身活动的事项；（三）本市需要制定地方性法规予以规范的特别重大事项。
按项核对地方立法事项
-/
def check_611093d40eb6_6 : Rule :=
  ⟨"下列事项由市人民代表大会制定地方性法规：", .legislation, ["法律规定由市人民代表大会制定的事项", "规范市人民代表大会自身活动的事项", "本市需要制定地方性法规予以规范的特别重大事项"]⟩
theorem rule_611093d40eb6_6 (i : Nat) (e : Evidence) :
    review check_611093d40eb6_6 i e = positive check_611093d40eb6_6.mode ↔
    e.scope check_611093d40eb6_6.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_611093d40eb6_6 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_611093d40eb6_6 i e
example : tests check_611093d40eb6_6 =
    [.badIndex, .badIndex, .legislativeMatter, .legislativeMatter, .notMatched, .notMatched, .legislativeMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《梧州市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018949a0c61574d5
原文节选
第十三条（节选）　保护责任人按照下列规定确定：（一）国家所有的，为其使用人或者管理人；（二）集体所有的，为该集体组织；（三）私人所有的，为其所有人、使用人或者所有人、使用人委托的人；（四）权属不明确的，由红色文化遗存管理部门指定。
按项核对办理规定
-/
def check_63389f3fca5b_13 : Rule :=
  ⟨"保护责任人按照下列规定确定：", .standard, ["国家所有的，为其使用人或者管理人", "集体所有的，为该集体组织", "私人所有的，为其所有人、使用人或者所有人、使用人委托的人", "权属不明确的，由红色文化遗存管理部门指定"]⟩
theorem rule_63389f3fca5b_13 (i : Nat) (e : Evidence) :
    review check_63389f3fca5b_13 i e = positive check_63389f3fca5b_13.mode ↔
    e.scope check_63389f3fca5b_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_63389f3fca5b_13 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_63389f3fca5b_13 i e
example : tests check_63389f3fca5b_13 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
