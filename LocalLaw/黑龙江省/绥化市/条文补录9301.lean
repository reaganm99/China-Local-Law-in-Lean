import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《绥化市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bf0b058ac73a3
原文节选
第三十七条（节选）　任何单位和个人不得将符合下列情形的废弃机动车在道路、广场等公共区域或者公共停车设施内停放：（一）失去驾驶功能的机动车；（二）经依法认定为报废的机动车；（三）经依法认定为无主的机动车；（四）其他可以视为废弃机动车的情形。
按项核对明列禁止
-/
def check_ccd3b0747a7a_37 : Rule :=
  ⟨"任何单位和个人不得将符合下列情形的废弃机动车在道路、广场等公共区域或者公共停车设施内停放：", .ban, ["失去驾驶功能的机动车", "经依法认定为报废的机动车", "经依法认定为无主的机动车", "其他可以视为废弃机动车的情形"]⟩
theorem rule_ccd3b0747a7a_37 (i : Nat) (e : Evidence) :
    review check_ccd3b0747a7a_37 i e = positive check_ccd3b0747a7a_37.mode ↔
    e.scope check_ccd3b0747a7a_37.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ccd3b0747a7a_37 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_ccd3b0747a7a_37 i e
example : tests check_ccd3b0747a7a_37 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
