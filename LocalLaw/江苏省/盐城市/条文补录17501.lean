import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《盐城市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0aa70b34290e
原文节选
第二十三条（节选）　居家社区养老服务内容主要包括：（一）日间照料、助餐、助浴、助行、助洁、助购、助医等生活照料服务；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_b2f8fe3a0bd9_23 : Rule :=
  ⟨"居家社区养老服务内容主要包括", .includeItem, ["日间照料、助餐、助浴、助行、助洁、助购、助医等生活照料服务"]⟩
theorem rule_b2f8fe3a0bd9_23 (e : Evidence) :
    review check_b2f8fe3a0bd9_23 1 e = positive check_b2f8fe3a0bd9_23.mode ↔
    e.scope check_b2f8fe3a0bd9_23.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b2f8fe3a0bd9_23 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_b2f8fe3a0bd9_23 1 e
set_option maxRecDepth 4096 in
example : tests check_b2f8fe3a0bd9_23 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_b2f8fe3a0bd9_23 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《盐城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858522e8e212c2
原文节选
第六条（节选）　市、县（市、区）人民政府相关主管部门和机构应当依法履行下列职责：（一）发展改革部门负责制定实行政府指导价管理的普通住宅前期物业费以及汽车停放费标准，并会同物业管理行政主管部门实施动态评估调整；
首项核对明列职责
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_f185a5f37f86_6 : Rule :=
  ⟨"市、县（市、区）人民政府相关主管部门和机构应当依法履行下列职责", .role, ["发展改革部门负责制定实行政府指导价管理的普通住宅前期物业费以及汽车停放费标准，并会同物业管理行政主管部门实施动态评估调整"]⟩
theorem rule_f185a5f37f86_6 (e : Evidence) :
    review check_f185a5f37f86_6 1 e = positive check_f185a5f37f86_6.mode ↔
    e.scope check_f185a5f37f86_6.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f185a5f37f86_6 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_f185a5f37f86_6 1 e
set_option maxRecDepth 4096 in
example : tests check_f185a5f37f86_6 =
    [.badIndex, .badIndex, .roleMatch, .roleMatch, .roleMatch, .roleMatch, .roleMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_f185a5f37f86_6 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《盐城市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084d934f50cf5
原文节选
第三十八条（节选）　本条例有关术语的含义：（一）畜禽养殖是指从事猪、牛、羊、兔、鸡、鸭、鹅、肉鸽等家畜、家禽人工饲养的活动，不包括经批准登记的信鸽养殖以及犬类等家庭宠物养殖。
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_7429da386683_38 : Rule :=
  ⟨"本条例有关术语的含义", .includeItem, ["畜禽养殖是指从事猪、牛、羊、兔、鸡、鸭、鹅、肉鸽等家畜、家禽人工饲养的活动，不包括经批准登记的信鸽养殖以及犬类等家庭宠物养殖"]⟩
theorem rule_7429da386683_38 (e : Evidence) :
    review check_7429da386683_38 1 e = positive check_7429da386683_38.mode ↔
    e.scope check_7429da386683_38.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7429da386683_38 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_7429da386683_38 1 e
set_option maxRecDepth 4096 in
example : tests check_7429da386683_38 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_7429da386683_38 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
