import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《石家庄市再生资源回收利用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019781e9abac0f29
原文节选
第二十条（节选）　再生资源回收经营者不得回收下列物品：（一）无报废证明的井盖、井篦等市政公用设施；
首项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_ec3a1caf3f7f_20 : Rule :=
  ⟨"再生资源回收经营者不得回收下列物品", .ban, ["无报废证明的井盖、井篦等市政公用设施"]⟩
theorem rule_ec3a1caf3f7f_20 (e : Evidence) :
    review check_ec3a1caf3f7f_20 1 e = positive check_ec3a1caf3f7f_20.mode ↔
    e.scope check_ec3a1caf3f7f_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ec3a1caf3f7f_20 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_ec3a1caf3f7f_20 1 e
set_option maxRecDepth 4096 in
example : tests check_ec3a1caf3f7f_20 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_ec3a1caf3f7f_20 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《石家庄市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291ac87460874
原文节选
第二十五条（节选）　在河道管理范围内，禁止从事下列活动：（一）修建围堤、阻水渠道、阻水道路；
首项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_9f9076951686_25 : Rule :=
  ⟨"在河道管理范围内，禁止从事下列活动", .ban, ["修建围堤、阻水渠道、阻水道路"]⟩
theorem rule_9f9076951686_25 (e : Evidence) :
    review check_9f9076951686_25 1 e = positive check_9f9076951686_25.mode ↔
    e.scope check_9f9076951686_25.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_9f9076951686_25 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_9f9076951686_25 1 e
set_option maxRecDepth 4096 in
example : tests check_9f9076951686_25 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_9f9076951686_25 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《石家庄市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291ac87460874
原文节选
第二十六条（节选）　禁止从事下列侵害水工程及堤防安全的活动：（一）在堤防、护堤地内放牧、晒粮、挖掘草皮、开展集市贸易；
首项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_9f9076951686_26 : Rule :=
  ⟨"禁止从事下列侵害水工程及堤防安全的活动", .ban, ["在堤防、护堤地内放牧、晒粮、挖掘草皮、开展集市贸易"]⟩
theorem rule_9f9076951686_26 (e : Evidence) :
    review check_9f9076951686_26 1 e = positive check_9f9076951686_26.mode ↔
    e.scope check_9f9076951686_26.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_9f9076951686_26 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_9f9076951686_26 1 e
set_option maxRecDepth 4096 in
example : tests check_9f9076951686_26 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_9f9076951686_26 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《石家庄市肉品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196186b6fe5388f
原文节选
第十二条（节选）　畜禽定点屠宰厂应当具备下列条件：（一）有与屠宰规模相适应、水质符合国家规定标准的水源条件；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_05399d7e0318_12 : Rule :=
  ⟨"畜禽定点屠宰厂应当具备下列条件", .duty, ["有与屠宰规模相适应、水质符合国家规定标准的水源条件"]⟩
theorem rule_05399d7e0318_12 (e : Evidence) :
    review check_05399d7e0318_12 1 e = positive check_05399d7e0318_12.mode ↔
    e.scope check_05399d7e0318_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_05399d7e0318_12 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_05399d7e0318_12 1 e
set_option maxRecDepth 4096 in
example : tests check_05399d7e0318_12 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_05399d7e0318_12 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《石家庄市肉品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196186b6fe5388f
原文节选
第十五条（节选）　畜禽定点屠宰厂（点）应依照国家有关规定和标准从事生产，并遵守下列规定：（一）不得给畜禽注水或者注入其它物质；
首项核对办理规定
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_05399d7e0318_15 : Rule :=
  ⟨"畜禽定点屠宰厂（点）应依照国家有关规定和标准从事生产，并遵守下列规定", .standard, ["不得给畜禽注水或者注入其它物质"]⟩
theorem rule_05399d7e0318_15 (e : Evidence) :
    review check_05399d7e0318_15 1 e = positive check_05399d7e0318_15.mode ↔
    e.scope check_05399d7e0318_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_05399d7e0318_15 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_05399d7e0318_15 1 e
set_option maxRecDepth 4096 in
example : tests check_05399d7e0318_15 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .standardMatch, .standardMatch, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_05399d7e0318_15 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《石家庄市肉品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196186b6fe5388f
原文节选
第十九条（节选）　县级人民政府组织相关部门制定猪、牛、羊、鸡以外的其它畜禽屠宰点设置规划，屠宰点应符合以下条件：（一）有固定场所，环境卫生整洁、水源符合国家饮用水标准；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_05399d7e0318_19 : Rule :=
  ⟨"县级人民政府组织相关部门制定猪、牛、羊、鸡以外的其它畜禽屠宰点设置规划，屠宰点应符合以下条件", .includeItem, ["有固定场所，环境卫生整洁、水源符合国家饮用水标准"]⟩
theorem rule_05399d7e0318_19 (e : Evidence) :
    review check_05399d7e0318_19 1 e = positive check_05399d7e0318_19.mode ↔
    e.scope check_05399d7e0318_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_05399d7e0318_19 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_05399d7e0318_19 1 e
set_option maxRecDepth 4096 in
example : tests check_05399d7e0318_19 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_05399d7e0318_19 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《石家庄市肉品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196186b6fe5388f
原文节选
第二十三条（节选）　禁止经营下列畜禽、肉品：（一）病死、毒死或死因不明的；
首项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_05399d7e0318_23 : Rule :=
  ⟨"禁止经营下列畜禽、肉品", .ban, ["病死、毒死或死因不明的"]⟩
theorem rule_05399d7e0318_23 (e : Evidence) :
    review check_05399d7e0318_23 1 e = positive check_05399d7e0318_23.mode ↔
    e.scope check_05399d7e0318_23.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_05399d7e0318_23 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_05399d7e0318_23 1 e
set_option maxRecDepth 4096 in
example : tests check_05399d7e0318_23 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_05399d7e0318_23 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《石家庄市肉品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196186b6fe5388f
原文节选
第三十六条（节选）　本条例下列用语的含义是：（一）畜禽是指猪、牛、羊、鸡等饲养动物；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_05399d7e0318_36 : Rule :=
  ⟨"本条例下列用语的含义是", .includeItem, ["畜禽是指猪、牛、羊、鸡等饲养动物"]⟩
theorem rule_05399d7e0318_36 (e : Evidence) :
    review check_05399d7e0318_36 1 e = positive check_05399d7e0318_36.mode ↔
    e.scope check_05399d7e0318_36.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_05399d7e0318_36 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_05399d7e0318_36 1 e
set_option maxRecDepth 4096 in
example : tests check_05399d7e0318_36 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_05399d7e0318_36 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
