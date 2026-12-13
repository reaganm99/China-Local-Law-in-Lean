import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《新乡市北部矿山生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f4c51bb23d7
原文节选
第十六条（节选）　修复的责任主体按照下列规定确定：（一）经依法批准的开发建设活动造成北部矿山生态环境破坏的，由开发建设单位负责修复；（二）因违法行为造成北部矿山生态环境破坏的，由造成破坏的单位或者个人负责修复；（三）责任主体无法确定的，由北部矿山所在地县级人民政府负责组织修复。
按项核对办理规定
-/
def check_01f1c77c94f8_16 : Rule :=
  ⟨"修复的责任主体按照下列规定确定：", .standard, ["经依法批准的开发建设活动造成北部矿山生态环境破坏的，由开发建设单位负责修复", "因违法行为造成北部矿山生态环境破坏的，由造成破坏的单位或者个人负责修复", "责任主体无法确定的，由北部矿山所在地县级人民政府负责组织修复"]⟩
theorem rule_01f1c77c94f8_16 (i : Nat) (e : Evidence) :
    review check_01f1c77c94f8_16 i e = positive check_01f1c77c94f8_16.mode ↔
    e.scope check_01f1c77c94f8_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_01f1c77c94f8_16 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_01f1c77c94f8_16 i e
example : tests check_01f1c77c94f8_16 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《新乡市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192acd7c7905ae7
原文节选
第十一条（节选）　县（市）、区古树名木主管部门按照下列标准划定古树名木保护范围：（一）散生古树名木保护范围不小于树冠垂直投影外五米；（二）古树群保护范围不小于林沿向外五米；（三）由于历史原因造成保护范围不足的，可以根据实际情况划定。
按项核对办理规定
-/
def check_41c80db29a2b_11 : Rule :=
  ⟨"县（市）、区古树名木主管部门按照下列标准划定古树名木保护范围：", .standard, ["散生古树名木保护范围不小于树冠垂直投影外五米", "古树群保护范围不小于林沿向外五米", "由于历史原因造成保护范围不足的，可以根据实际情况划定"]⟩
theorem rule_41c80db29a2b_11 (i : Nat) (e : Evidence) :
    review check_41c80db29a2b_11 i e = positive check_41c80db29a2b_11.mode ↔
    e.scope check_41c80db29a2b_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_41c80db29a2b_11 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_41c80db29a2b_11 i e
example : tests check_41c80db29a2b_11 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
