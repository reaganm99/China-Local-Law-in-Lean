import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《大理白族自治州民宿管理和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b070fcddc3297
原文节选
第十四条（节选）　开展民宿经营活动，应当取得以下证照并办理相关手续：（一）营业执照；（二）卫生许可证；（三）特种行业许可证；（四）兼营食品销售和餐饮服务的，应当取得食品经营许可证；（五）法律、法规规定的其他相关手续。
按项核对办理要求
-/
def check_49f3d306932f_14 : Rule :=
  ⟨"开展民宿经营活动，应当取得以下证照并办理相关手续：", .duty, ["营业执照", "卫生许可证", "特种行业许可证", "兼营食品销售和餐饮服务的，应当取得食品经营许可证", "法律、法规规定的其他相关手续"]⟩
theorem rule_49f3d306932f_14 (i : Nat) (e : Evidence) :
    review check_49f3d306932f_14 i e = positive check_49f3d306932f_14.mode ↔
    e.scope check_49f3d306932f_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_49f3d306932f_14 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_49f3d306932f_14 i e
example : tests check_49f3d306932f_14 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
