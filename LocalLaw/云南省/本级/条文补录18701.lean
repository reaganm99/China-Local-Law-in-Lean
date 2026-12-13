import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《云南省城市民族工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd1f261be4
原文节选
第十三条（节选）　经城市人民政府民族事务主管部门认定，符合下列条件之一的企业，可以向城市人民政府及其有关部门申请贷款贴息。（一）民族贸易企业、民族用品定点生产企业和以少数民族为主要服务对象的从事食品生产、加工、经营的企业；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_68a1d5296313_13 : Rule :=
  ⟨"经城市人民政府民族事务主管部门认定，符合下列条件之一的企业，可以向城市人民政府及其有关部门申请贷款贴息。", .includeItem, ["民族贸易企业、民族用品定点生产企业和以少数民族为主要服务对象的从事食品生产、加工、经营的企业；"]⟩
theorem rule_68a1d5296313_13 (e : Evidence) :
    review check_68a1d5296313_13 1 e = positive check_68a1d5296313_13.mode ↔
    e.scope check_68a1d5296313_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_68a1d5296313_13 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_68a1d5296313_13 1 e
set_option maxRecDepth 4096 in
example : tests check_68a1d5296313_13 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_68a1d5296313_13 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
