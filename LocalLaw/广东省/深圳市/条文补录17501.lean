import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《深圳市停车场规划建设和机动车停放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018e88ed5ab86455
原文节选
第三十一条（节选）　下列区域不能设置道路临时停放路段：（一）有碍市容或者占用消防通道的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_e77d893e5646_31 : Rule :=
  ⟨"下列区域不能设置道路临时停放路段", .includeItem, ["有碍市容或者占用消防通道的"]⟩
theorem rule_e77d893e5646_31 (e : Evidence) :
    review check_e77d893e5646_31 1 e = positive check_e77d893e5646_31.mode ↔
    e.scope check_e77d893e5646_31.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e77d893e5646_31 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_e77d893e5646_31 1 e
set_option maxRecDepth 4096 in
example : tests check_e77d893e5646_31 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_e77d893e5646_31 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《深圳市安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017406027deb4eb1
原文节选
第三十三条（节选）　公共场所的管理责任单位，应当履行下列安全管理职责：（一）建立健全安全管理制度；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_622b7411ad0a_33 : Rule :=
  ⟨"公共场所的管理责任单位，应当履行下列安全管理职责", .duty, ["建立健全安全管理制度"]⟩
theorem rule_622b7411ad0a_33 (e : Evidence) :
    review check_622b7411ad0a_33 1 e = positive check_622b7411ad0a_33.mode ↔
    e.scope check_622b7411ad0a_33.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_622b7411ad0a_33 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_622b7411ad0a_33 1 e
set_option maxRecDepth 4096 in
example : tests check_622b7411ad0a_33 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_622b7411ad0a_33 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
