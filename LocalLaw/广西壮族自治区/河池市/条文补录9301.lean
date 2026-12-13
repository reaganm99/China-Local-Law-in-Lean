import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《河池市红色文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d01863a725a3a3cec
原文节选
第九条（节选）　红色文化遗址实行保护责任人制度，保护责任人按照下列规定确定：（一）国家所有的，管理人或者使用人为保护责任人；（二）集体所有的，该集体组织为保护责任人；（三）私人所有的，所有人或者使用人为保护责任人；（四）权属不明确的，由市或县（区）人民政府指定保护责任人。
按项核对办理规定
-/
def check_53e49207fe77_9 : Rule :=
  ⟨"红色文化遗址实行保护责任人制度，保护责任人按照下列规定确定：", .standard, ["国家所有的，管理人或者使用人为保护责任人", "集体所有的，该集体组织为保护责任人", "私人所有的，所有人或者使用人为保护责任人", "权属不明确的，由市或县（区）人民政府指定保护责任人"]⟩
theorem rule_53e49207fe77_9 (i : Nat) (e : Evidence) :
    review check_53e49207fe77_9 i e = positive check_53e49207fe77_9.mode ↔
    e.scope check_53e49207fe77_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_53e49207fe77_9 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_53e49207fe77_9 i e
example : tests check_53e49207fe77_9 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
