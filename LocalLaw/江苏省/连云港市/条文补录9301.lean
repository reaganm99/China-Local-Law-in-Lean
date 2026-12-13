import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《连云港市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017a9da764c00bca
原文节选
第十四条（节选）　开办农贸市场，应当具备下列条件：（一）有符合农贸市场专项规划、建设和验收规范的场地、设施。（二）有相应的服务管理机构和专职的服务管理人员。（三）法律、法规规定的其他条件。
按项核对办理要求
-/
def check_066b49700ce5_14 : Rule :=
  ⟨"开办农贸市场，应当具备下列条件：", .duty, ["有符合农贸市场专项规划、建设和验收规范的场地、设施", "有相应的服务管理机构和专职的服务管理人员", "法律、法规规定的其他条件"]⟩
theorem rule_066b49700ce5_14 (i : Nat) (e : Evidence) :
    review check_066b49700ce5_14 i e = positive check_066b49700ce5_14.mode ↔
    e.scope check_066b49700ce5_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_066b49700ce5_14 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_066b49700ce5_14 i e
example : tests check_066b49700ce5_14 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
