import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《昆明市学校安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2095431d4
原文节选
第八条（节选）　学校应当履行下列职责：（一）制定并落实安全管理工作岗位责任制；
首项核对明列职责
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_fe97ab6ebb28_8 : Rule :=
  ⟨"学校应当履行下列职责", .role, ["制定并落实安全管理工作岗位责任制"]⟩
theorem rule_fe97ab6ebb28_8 (e : Evidence) :
    review check_fe97ab6ebb28_8 1 e = positive check_fe97ab6ebb28_8.mode ↔
    e.scope check_fe97ab6ebb28_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_fe97ab6ebb28_8 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_fe97ab6ebb28_8 1 e
set_option maxRecDepth 4096 in
example : tests check_fe97ab6ebb28_8 =
    [.badIndex, .badIndex, .roleMatch, .roleMatch, .roleMatch, .roleMatch, .roleMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_fe97ab6ebb28_8 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《昆明市机动车客运行业治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d327ed125d
原文节选
第十三条（节选）　客运机动车应当符合下列规定:（一）保持车辆机械性能良好；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_2ef9a32d987f_13 : Rule :=
  ⟨"客运机动车应当符合下列规定", .duty, ["保持车辆机械性能良好"]⟩
theorem rule_2ef9a32d987f_13 (e : Evidence) :
    review check_2ef9a32d987f_13 1 e = positive check_2ef9a32d987f_13.mode ↔
    e.scope check_2ef9a32d987f_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2ef9a32d987f_13 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_2ef9a32d987f_13 1 e
set_option maxRecDepth 4096 in
example : tests check_2ef9a32d987f_13 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_2ef9a32d987f_13 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《昆明市消防条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae1f1b56f3e
原文节选
第七条（节选）　消防救援机构应当履行下列消防工作职责：（一）执行消防法律、法规，实施消防监督检查，依法处理消防违法行为，督促整改火灾隐患；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_30b2145e9465_7 : Rule :=
  ⟨"消防救援机构应当履行下列消防工作职责", .duty, ["执行消防法律、法规，实施消防监督检查，依法处理消防违法行为，督促整改火灾隐患"]⟩
theorem rule_30b2145e9465_7 (e : Evidence) :
    review check_30b2145e9465_7 1 e = positive check_30b2145e9465_7.mode ↔
    e.scope check_30b2145e9465_7.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_30b2145e9465_7 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_30b2145e9465_7 1 e
set_option maxRecDepth 4096 in
example : tests check_30b2145e9465_7 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_30b2145e9465_7 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《昆明市消防条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae1f1b56f3e
原文节选
第十一条（节选）　村（居）民委员会应当履行下列消防职责：（一）健全消防安全管理制度，确定消防安全管理人员，制定防火安全公约；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_30b2145e9465_11 : Rule :=
  ⟨"村（居）民委员会应当履行下列消防职责", .duty, ["健全消防安全管理制度，确定消防安全管理人员，制定防火安全公约"]⟩
theorem rule_30b2145e9465_11 (e : Evidence) :
    review check_30b2145e9465_11 1 e = positive check_30b2145e9465_11.mode ↔
    e.scope check_30b2145e9465_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_30b2145e9465_11 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_30b2145e9465_11 1 e
set_option maxRecDepth 4096 in
example : tests check_30b2145e9465_11 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_30b2145e9465_11 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
