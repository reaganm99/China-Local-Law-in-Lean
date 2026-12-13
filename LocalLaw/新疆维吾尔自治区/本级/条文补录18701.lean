import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《新疆维吾尔自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d718537c36248
原文节选
第七十三条（节选）　非机动车驾驶人有下列行为之一的，处警告或者30元罚款：（一）在道路上行驶，违反右侧通行规定的；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_bed1f4886268_73 : Rule :=
  ⟨"非机动车驾驶人有下列行为之一的，处警告或者30元罚款：", .includeItem, ["在道路上行驶，违反右侧通行规定的；"]⟩
theorem rule_bed1f4886268_73 (e : Evidence) :
    review check_bed1f4886268_73 1 e = positive check_bed1f4886268_73.mode ↔
    e.scope check_bed1f4886268_73.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_bed1f4886268_73 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_bed1f4886268_73 1 e
set_option maxRecDepth 4096 in
example : tests check_bed1f4886268_73 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_bed1f4886268_73 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d718537c36248
原文节选
第七十五条（节选）　驾驭畜力车上道路行驶有下列行为之一的，处警告或者10元罚款：\（一）违反禁限通行规定的；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_bed1f4886268_75 : Rule :=
  ⟨"驾驭畜力车上道路行驶有下列行为之一的，处警告或者10元罚款：", .includeItem, ["违反禁限通行规定的；"]⟩
theorem rule_bed1f4886268_75 (e : Evidence) :
    review check_bed1f4886268_75 1 e = positive check_bed1f4886268_75.mode ↔
    e.scope check_bed1f4886268_75.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_bed1f4886268_75 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_bed1f4886268_75 1 e
set_option maxRecDepth 4096 in
example : tests check_bed1f4886268_75 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_bed1f4886268_75 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d718537c36248
原文节选
第七十六条（节选）　机动车驾驶人有下列行为之一的，处警告或者20元罚款：（一）在车门、车厢没有关好时行车的；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_bed1f4886268_76 : Rule :=
  ⟨"机动车驾驶人有下列行为之一的，处警告或者20元罚款：", .includeItem, ["在车门、车厢没有关好时行车的；"]⟩
theorem rule_bed1f4886268_76 (e : Evidence) :
    review check_bed1f4886268_76 1 e = positive check_bed1f4886268_76.mode ↔
    e.scope check_bed1f4886268_76.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_bed1f4886268_76 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_bed1f4886268_76 1 e
set_option maxRecDepth 4096 in
example : tests check_bed1f4886268_76 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_bed1f4886268_76 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d718537c36248
原文节选
第八十二条（节选）　驾驶拼装或者已达到报废标准的机动车上道路行驶的，按下列规定处罚：\（一）属于营运客车的，处2000元罚款；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_bed1f4886268_82 : Rule :=
  ⟨"驾驶拼装或者已达到报废标准的机动车上道路行驶的，按下列规定处罚：", .includeItem, ["属于营运客车的，处2000元罚款；"]⟩
theorem rule_bed1f4886268_82 (e : Evidence) :
    review check_bed1f4886268_82 1 e = positive check_bed1f4886268_82.mode ↔
    e.scope check_bed1f4886268_82.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_bed1f4886268_82 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_bed1f4886268_82 1 e
set_option maxRecDepth 4096 in
example : tests check_bed1f4886268_82 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_bed1f4886268_82 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d718537c36248
原文节选
第八十四条（节选）　货运机动车超过核定载质量或者违反规定载客的，按下列规定处罚：\（一）超过核定载质量不到30%的，处200元罚款；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_bed1f4886268_84 : Rule :=
  ⟨"货运机动车超过核定载质量或者违反规定载客的，按下列规定处罚：", .includeItem, ["超过核定载质量不到30%的，处200元罚款；"]⟩
theorem rule_bed1f4886268_84 (e : Evidence) :
    review check_bed1f4886268_84 1 e = positive check_bed1f4886268_84.mode ↔
    e.scope check_bed1f4886268_84.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_bed1f4886268_84 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_bed1f4886268_84 1 e
set_option maxRecDepth 4096 in
example : tests check_bed1f4886268_84 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_bed1f4886268_84 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d718537c36248
原文节选
第八十五条（节选）　未取得机动车驾驶证、机动车驾驶证被吊销或者被暂扣期间驾驶机动车，或者将机动车交由未取得机动车驾驶证、机动车驾驶证被吊销或者被暂扣期间的人驾驶的，按照以下规定处罚：\（一）驾驶营运客车的，处2000元罚款；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_bed1f4886268_85 : Rule :=
  ⟨"未取得机动车驾驶证、机动车驾驶证被吊销或者被暂扣期间驾驶机动车，或者将机动车交由未取得机动车驾驶证、机动车驾驶证被吊销或者被暂扣期间的人驾驶的，按照以下规定处罚：", .includeItem, ["驾驶营运客车的，处2000元罚款；"]⟩
theorem rule_bed1f4886268_85 (e : Evidence) :
    review check_bed1f4886268_85 1 e = positive check_bed1f4886268_85.mode ↔
    e.scope check_bed1f4886268_85.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_bed1f4886268_85 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_bed1f4886268_85 1 e
set_option maxRecDepth 4096 in
example : tests check_bed1f4886268_85 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_bed1f4886268_85 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d718537c36248
原文节选
第八十六条（节选）　机动车在道路上行驶，违反限速规定的，按下列规定处罚：（一）时速超过限定时速不到10%的，给予警告；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_bed1f4886268_86 : Rule :=
  ⟨"机动车在道路上行驶，违反限速规定的，按下列规定处罚：", .includeItem, ["时速超过限定时速不到10%的，给予警告；"]⟩
theorem rule_bed1f4886268_86 (e : Evidence) :
    review check_bed1f4886268_86 1 e = positive check_bed1f4886268_86.mode ↔
    e.scope check_bed1f4886268_86.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_bed1f4886268_86 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_bed1f4886268_86 1 e
set_option maxRecDepth 4096 in
example : tests check_bed1f4886268_86 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_bed1f4886268_86 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《新疆维吾尔自治区通信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0de7c64f6522
原文节选
第二十六条（节选）　禁止实施下列危害通信设施安全的行为：（一）在通信设施安全保护范围内采砂、采石、取土、修筑沟渠、凿井、钻探或者修建粪池、牲畜圈、沼气池等；
列举首项与共同条件之按项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_3afcb192b6e7_26 : Rule :=
  ⟨"禁止实施下列危害通信设施安全的行为：", .ban, ["在通信设施安全保护范围内采砂、采石、取土、修筑沟渠、凿井、钻探或者修建粪池、牲畜圈、沼气池等；"]⟩
theorem rule_3afcb192b6e7_26 (e : Evidence) :
    review check_3afcb192b6e7_26 1 e = positive check_3afcb192b6e7_26.mode ↔
    e.scope check_3afcb192b6e7_26.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3afcb192b6e7_26 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_3afcb192b6e7_26 1 e
set_option maxRecDepth 4096 in
example : tests check_3afcb192b6e7_26 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_3afcb192b6e7_26 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
