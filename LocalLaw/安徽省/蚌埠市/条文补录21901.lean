import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《蚌埠市龙子湖景区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0853cafb23a2d
原文节选
第十九条（节选）　市经济开发区管理机构和龙子湖区、蚌山区人民政府及其有关部门、乡镇人民政府应当采取下列措施，加强农业环境保护和农村环境综合整治，减少对土壤、水体的污染和破坏，减轻农业面源污染景区水体：（一）疏浚整治河塘，治理黑臭水体；
原列首项的适用要件与按项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_71a5902281b4_19 : Rule :=
  ⟨"市经济开发区管理机构和龙子湖区、蚌山区人民政府及其有关部门、乡镇人民政府应当采取下列措施，加强农业环境保护和农村环境综合整治，减少对土壤、水体的污染和破坏，减轻农业面源污染景区水体", .duty, ["疏浚整治河塘，治理黑臭水体"]⟩
theorem rule_71a5902281b4_19 (e : Evidence) :
    review check_71a5902281b4_19 1 e = positive check_71a5902281b4_19.mode ↔
    e.scope check_71a5902281b4_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_71a5902281b4_19 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_71a5902281b4_19 1 e
set_option maxRecDepth 4096 in
example : tests check_71a5902281b4_19 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_71a5902281b4_19 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
