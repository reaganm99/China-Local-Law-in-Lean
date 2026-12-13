import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《驻马店市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190a4565d0a6f2a
原文节选
第二十六条（节选）　禁止采用下列方式使计量装置少计量或者不计量使用燃气：（一）在管道燃气经营者或者其他单位、个人的燃气设施上擅自安装管线和设施用气的；（二）在燃气计量装置前接管或者绕越燃气计量装置用气的；（三）私自移动、改装、改造、损坏、拆除燃气计量装置用气的；（四）将燃气IC卡非法充值后用气的；（五）干扰燃气计量装置用气的；（六）篡改计量数据，或者影响数据传输用气的；（七）采用其他方式违规用气的。
按项核对明列禁止
-/
def check_7a125f218c58_26 : Rule :=
  ⟨"禁止采用下列方式使计量装置少计量或者不计量使用燃气：", .ban, ["在管道燃气经营者或者其他单位、个人的燃气设施上擅自安装管线和设施用气的", "在燃气计量装置前接管或者绕越燃气计量装置用气的", "私自移动、改装、改造、损坏、拆除燃气计量装置用气的", "将燃气IC卡非法充值后用气的", "干扰燃气计量装置用气的", "篡改计量数据，或者影响数据传输用气的", "采用其他方式违规用气的"]⟩
theorem rule_7a125f218c58_26 (i : Nat) (e : Evidence) :
    review check_7a125f218c58_26 i e = positive check_7a125f218c58_26.mode ↔
    e.scope check_7a125f218c58_26.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7a125f218c58_26 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_7a125f218c58_26 i e
example : tests check_7a125f218c58_26 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
