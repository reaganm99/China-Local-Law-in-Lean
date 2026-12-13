import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《南昌市中心城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b1c84017f43a1ea4300c8
原文节选
第二十三条（节选）　农贸市场开办者应当履行下列公共安全责任：（一）配备专（兼）职公共安全管理人员；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_738bdd90df0a_23 : Rule :=
  ⟨"农贸市场开办者应当履行下列公共安全责任", .duty, ["配备专（兼）职公共安全管理人员"]⟩
theorem rule_738bdd90df0a_23 (e : Evidence) :
    review check_738bdd90df0a_23 1 e = positive check_738bdd90df0a_23.mode ↔
    e.scope check_738bdd90df0a_23.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_738bdd90df0a_23 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_738bdd90df0a_23 1 e
set_option maxRecDepth 4096 in
example : tests check_738bdd90df0a_23 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_738bdd90df0a_23 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《南昌市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281bb7065ce2
原文节选
第二十七条（节选）　市、区有关部门按照下列分工，对建筑垃圾处置行为实施监督管理：（一）城市管理行政执法部门应当对建筑垃圾处置行为进行监督检查，依法对建筑垃圾处置违法行为实施处罚；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_d6e0ab594e11_27 : Rule :=
  ⟨"市、区有关部门按照下列分工，对建筑垃圾处置行为实施监督管理", .includeItem, ["城市管理行政执法部门应当对建筑垃圾处置行为进行监督检查，依法对建筑垃圾处置违法行为实施处罚"]⟩
theorem rule_d6e0ab594e11_27 (e : Evidence) :
    review check_d6e0ab594e11_27 1 e = positive check_d6e0ab594e11_27.mode ↔
    e.scope check_d6e0ab594e11_27.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d6e0ab594e11_27 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_d6e0ab594e11_27 1 e
set_option maxRecDepth 4096 in
example : tests check_d6e0ab594e11_27 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_d6e0ab594e11_27 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《南昌市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874b8e932a2
原文节选
第二十四条（节选）　城市道路范围内禁止下列行为：（一）擅自占用或者挖掘城市道路；
首项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_40c423ded152_24 : Rule :=
  ⟨"城市道路范围内禁止下列行为", .ban, ["擅自占用或者挖掘城市道路"]⟩
theorem rule_40c423ded152_24 (e : Evidence) :
    review check_40c423ded152_24 1 e = positive check_40c423ded152_24.mode ↔
    e.scope check_40c423ded152_24.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_40c423ded152_24 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_40c423ded152_24 1 e
set_option maxRecDepth 4096 in
example : tests check_40c423ded152_24 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_40c423ded152_24 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《南昌市娱乐场所治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a138836ea
原文节选
第二十九条（节选）　违反本条例第二十一条、第二十二条、第二十四条、第二十五条规定，人民警察有下列行为之一的，依法给予行政处分；构成犯罪的，依法追究刑事责任：（一）接到娱乐场所内有违法犯罪行为的举报后，不依法履行治安管理职责的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_5a1376be7a81_29 : Rule :=
  ⟨"违反本条例第二十一条、第二十二条、第二十四条、第二十五条规定，人民警察有下列行为之一的，依法给予行政处分；构成犯罪的，依法追究刑事责任", .includeItem, ["接到娱乐场所内有违法犯罪行为的举报后，不依法履行治安管理职责的"]⟩
theorem rule_5a1376be7a81_29 (e : Evidence) :
    review check_5a1376be7a81_29 1 e = positive check_5a1376be7a81_29.mode ↔
    e.scope check_5a1376be7a81_29.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_5a1376be7a81_29 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_5a1376be7a81_29 1 e
set_option maxRecDepth 4096 in
example : tests check_5a1376be7a81_29 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_5a1376be7a81_29 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《南昌市实施《中华人民共和国集会游行示威法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286775d5262e
原文节选
第十七条（节选）　未经省人民政府批准，在下列场所周边距离十米至三百米内，不得举行集会、游行、示威：（一）国宾下榻处；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_372f3d8903c5_17 : Rule :=
  ⟨"未经省人民政府批准，在下列场所周边距离十米至三百米内，不得举行集会、游行、示威", .includeItem, ["国宾下榻处"]⟩
theorem rule_372f3d8903c5_17 (e : Evidence) :
    review check_372f3d8903c5_17 1 e = positive check_372f3d8903c5_17.mode ↔
    e.scope check_372f3d8903c5_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_372f3d8903c5_17 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_372f3d8903c5_17 1 e
set_option maxRecDepth 4096 in
example : tests check_372f3d8903c5_17 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_372f3d8903c5_17 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《南昌市涉及国家安全事项建设项目管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817ebab588b
原文节选
第十一条（节选）　市国家安全机关对涉及国家安全事项建设项目的下列内容进行审查：（一）选址和用途；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_34ea27415a29_11 : Rule :=
  ⟨"市国家安全机关对涉及国家安全事项建设项目的下列内容进行审查", .includeItem, ["选址和用途"]⟩
theorem rule_34ea27415a29_11 (e : Evidence) :
    review check_34ea27415a29_11 1 e = positive check_34ea27415a29_11.mode ↔
    e.scope check_34ea27415a29_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_34ea27415a29_11 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_34ea27415a29_11 1 e
set_option maxRecDepth 4096 in
example : tests check_34ea27415a29_11 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_34ea27415a29_11 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《南昌市荣誉市民条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b1c84017f405769b436ec
原文节选
第十条（节选）　荣誉市民享有下列礼遇：（一）应邀列席南昌市人民代表大会、中国人民政治协商会议南昌市委员会的会议；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_84a2604601ac_10 : Rule :=
  ⟨"荣誉市民享有下列礼遇", .includeItem, ["应邀列席南昌市人民代表大会、中国人民政治协商会议南昌市委员会的会议"]⟩
theorem rule_84a2604601ac_10 (e : Evidence) :
    review check_84a2604601ac_10 1 e = positive check_84a2604601ac_10.mode ↔
    e.scope check_84a2604601ac_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_84a2604601ac_10 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_84a2604601ac_10 1 e
set_option maxRecDepth 4096 in
example : tests check_84a2604601ac_10 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_84a2604601ac_10 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
