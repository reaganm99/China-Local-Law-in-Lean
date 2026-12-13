import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《辽阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac81e3645080c
原文节选
第十三条（节选）　下列事项由市人民代表大会制定地方性法规：（一）规定本市特别重大事项的；（二）规定市人民代表大会及其常务委员会立法程序的；（三）其他必须由市人民代表大会制定地方性法规的。
按项核对地方立法事项
-/
def check_4aa6790e2e10_13 : Rule :=
  ⟨"下列事项由市人民代表大会制定地方性法规：", .legislation, ["规定本市特别重大事项的", "规定市人民代表大会及其常务委员会立法程序的", "其他必须由市人民代表大会制定地方性法规的"]⟩
theorem rule_4aa6790e2e10_13 (i : Nat) (e : Evidence) :
    review check_4aa6790e2e10_13 i e = positive check_4aa6790e2e10_13.mode ↔
    e.scope check_4aa6790e2e10_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_4aa6790e2e10_13 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_4aa6790e2e10_13 i e
example : tests check_4aa6790e2e10_13 =
    [.badIndex, .badIndex, .legislativeMatter, .legislativeMatter, .notMatched, .notMatched, .legislativeMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《辽阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813c47b545c
原文节选
第六条（节选）　城市总体规划按照下列规定组织编制和审批：（一）辽阳市城市总体规划由辽阳市人民政府组织编制，经本级人民代表大会常务委员会审议和省人民政府审查同意后，报国务院审批；（二）灯塔市城市总体规划由灯塔市人民政府组织编制，经本级人民代表大会常务委员会审议和辽阳市人民政府审查同意后，报省人民政府审批；（三）市域内跨县（市）区的城乡规划由市城乡规划主管部门组织编制，报市人民政府审批。
按项核对办理规定
-/
def check_bfe44ea86808_6 : Rule :=
  ⟨"城市总体规划按照下列规定组织编制和审批：", .standard, ["辽阳市城市总体规划由辽阳市人民政府组织编制，经本级人民代表大会常务委员会审议和省人民政府审查同意后，报国务院审批", "灯塔市城市总体规划由灯塔市人民政府组织编制，经本级人民代表大会常务委员会审议和辽阳市人民政府审查同意后，报省人民政府审批", "市域内跨县（市）区的城乡规划由市城乡规划主管部门组织编制，报市人民政府审批"]⟩
theorem rule_bfe44ea86808_6 (i : Nat) (e : Evidence) :
    review check_bfe44ea86808_6 i e = positive check_bfe44ea86808_6.mode ↔
    e.scope check_bfe44ea86808_6.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_bfe44ea86808_6 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_bfe44ea86808_6 i e
example : tests check_bfe44ea86808_6 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
