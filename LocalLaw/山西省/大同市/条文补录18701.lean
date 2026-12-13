import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《大同市人民代表大会常务委员会加强同代表联系充分发挥代表作用的办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172fa1fa5131f39
原文节选
第七条（节选）　市人民代表大会常务委员会组织代表在人民代表大会闭会期间活动的主要形式是：（一）邀请部分市人民代表大会代表列席市人民代表大会常务委员会会议；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_342ec474b78a_7 : Rule :=
  ⟨"市人民代表大会常务委员会组织代表在人民代表大会闭会期间活动的主要形式是：", .includeItem, ["邀请部分市人民代表大会代表列席市人民代表大会常务委员会会议；"]⟩
theorem rule_342ec474b78a_7 (e : Evidence) :
    review check_342ec474b78a_7 1 e = positive check_342ec474b78a_7.mode ↔
    e.scope check_342ec474b78a_7.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_342ec474b78a_7 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_342ec474b78a_7 1 e
set_option maxRecDepth 4096 in
example : tests check_342ec474b78a_7 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_342ec474b78a_7 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《大同市建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f017471d31ac20446
原文节选
第三十条（节选）　住房城乡建设主管部门应当会同有关主管部门对既有公共建筑用能系统运行的节能实施监督管理：（一）建立和完善国家机关办公建筑和大型公共建筑的节能监管体系；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_f8c9cf8043e2_30 : Rule :=
  ⟨"住房城乡建设主管部门应当会同有关主管部门对既有公共建筑用能系统运行的节能实施监督管理：", .includeItem, ["建立和完善国家机关办公建筑和大型公共建筑的节能监管体系；"]⟩
theorem rule_f8c9cf8043e2_30 (e : Evidence) :
    review check_f8c9cf8043e2_30 1 e = positive check_f8c9cf8043e2_30.mode ↔
    e.scope check_f8c9cf8043e2_30.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f8c9cf8043e2_30 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_f8c9cf8043e2_30 1 e
set_option maxRecDepth 4096 in
example : tests check_f8c9cf8043e2_30 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_f8c9cf8043e2_30 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《大同市村民讨论决定重大事项条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280674f34827
原文节选
第十五条（节选）　并可以向人民政府或者有关部门反映，有关部门应当负责调查核实，责令纠正，并依法追究相关人员的责任：（一）应当经村民会议或者村民代表会议讨论决定的重大事项，未经村民会议或者村民代表会议讨论而作出决定的；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_4fa1d4f2493f_15 : Rule :=
  ⟨"并可以向人民政府或者有关部门反映，有关部门应当负责调查核实，责令纠正，并依法追究相关人员的责任：", .includeItem, ["应当经村民会议或者村民代表会议讨论决定的重大事项，未经村民会议或者村民代表会议讨论而作出决定的；"]⟩
theorem rule_4fa1d4f2493f_15 (e : Evidence) :
    review check_4fa1d4f2493f_15 1 e = positive check_4fa1d4f2493f_15.mode ↔
    e.scope check_4fa1d4f2493f_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_4fa1d4f2493f_15 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_4fa1d4f2493f_15 1 e
set_option maxRecDepth 4096 in
example : tests check_4fa1d4f2493f_15 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_4fa1d4f2493f_15 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
