import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《福建省农业投资条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841d5240155
原文节选
第十三条（节选）　各级财政预算内农业基建投资主要用于：（一）各级国民经济和社会发展计划确定的重大农业基础设施、重点农业基建项目和农业社会化服务体系建设；
原列首项的适用要件与按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_f9c95c2d7e41_13 : Rule :=
  ⟨"各级财政预算内农业基建投资主要用于", .includeItem, ["各级国民经济和社会发展计划确定的重大农业基础设施、重点农业基建项目和农业社会化服务体系建设"]⟩
theorem rule_f9c95c2d7e41_13 (e : Evidence) :
    review check_f9c95c2d7e41_13 1 e = positive check_f9c95c2d7e41_13.mode ↔
    e.scope check_f9c95c2d7e41_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f9c95c2d7e41_13 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_f9c95c2d7e41_13 1 e
set_option maxRecDepth 4096 in
example : tests check_f9c95c2d7e41_13 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_f9c95c2d7e41_13 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《福建省土地登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801a8f1432d
原文节选
第八条（节选）　土地登记申请人为：（一）国有土地使用权的，为使用国有土地的单位或个人；
原列首项的适用要件与按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_2e6325da2d62_8 : Rule :=
  ⟨"土地登记申请人为", .includeItem, ["国有土地使用权的，为使用国有土地的单位或个人"]⟩
theorem rule_2e6325da2d62_8 (e : Evidence) :
    review check_2e6325da2d62_8 1 e = positive check_2e6325da2d62_8.mode ↔
    e.scope check_2e6325da2d62_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2e6325da2d62_8 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_2e6325da2d62_8 1 e
set_option maxRecDepth 4096 in
example : tests check_2e6325da2d62_8 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_2e6325da2d62_8 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《福建省城镇企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a3e8536fc
原文节选
第二十五条（节选）　职工和城镇个体劳动者或退休人员死亡后个人账户的继承：（一）职工和城镇个体劳动者退休前死亡的，按其个人账户储存额中的个人缴纳部分予以继承。
原列首项的适用要件与按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_ba140424a521_25 : Rule :=
  ⟨"职工和城镇个体劳动者或退休人员死亡后个人账户的继承", .includeItem, ["职工和城镇个体劳动者退休前死亡的，按其个人账户储存额中的个人缴纳部分予以继承"]⟩
theorem rule_ba140424a521_25 (e : Evidence) :
    review check_ba140424a521_25 1 e = positive check_ba140424a521_25.mode ↔
    e.scope check_ba140424a521_25.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ba140424a521_25 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_ba140424a521_25 1 e
set_option maxRecDepth 4096 in
example : tests check_ba140424a521_25 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_ba140424a521_25 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《福建省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f87152390c
原文节选
第三十条（节选）　见义勇为经费用途：(一)表彰、奖励、慰问见义勇为人员；
原列首项的适用要件与按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_0f8ef197873c_30 : Rule :=
  ⟨"见义勇为经费用途", .includeItem, ["表彰、奖励、慰问见义勇为人员"]⟩
theorem rule_0f8ef197873c_30 (e : Evidence) :
    review check_0f8ef197873c_30 1 e = positive check_0f8ef197873c_30.mode ↔
    e.scope check_0f8ef197873c_30.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0f8ef197873c_30 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_0f8ef197873c_30 1 e
set_option maxRecDepth 4096 in
example : tests check_0f8ef197873c_30 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_0f8ef197873c_30 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《福建省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9f4a13ab9
原文节选
第二十四条（节选）　地方各级人民政府和有关部门应当为残疾人接受教育提供资助：(一)对就读于普通高中和中等职业学校的残疾学生实行免费教育；
原列首项的适用要件与按项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_1b7ae0a399a8_24 : Rule :=
  ⟨"地方各级人民政府和有关部门应当为残疾人接受教育提供资助", .duty, ["对就读于普通高中和中等职业学校的残疾学生实行免费教育"]⟩
theorem rule_1b7ae0a399a8_24 (e : Evidence) :
    review check_1b7ae0a399a8_24 1 e = positive check_1b7ae0a399a8_24.mode ↔
    e.scope check_1b7ae0a399a8_24.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1b7ae0a399a8_24 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_1b7ae0a399a8_24 1 e
set_option maxRecDepth 4096 in
example : tests check_1b7ae0a399a8_24 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_1b7ae0a399a8_24 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《福建省森林和野生动物类型自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016998f59978689a
原文节选
第十条（节选）　具备以下条件之一的，可以建立自然保护小区（点）：（一）典型的自然生态系统区域，以及已经遭受破坏但经保护能够恢复的同类自然生态系统区域；
原列首项的适用要件与按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_8c2a5e439b99_10 : Rule :=
  ⟨"具备以下条件之一的，可以建立自然保护小区（点）", .includeItem, ["典型的自然生态系统区域，以及已经遭受破坏但经保护能够恢复的同类自然生态系统区域"]⟩
theorem rule_8c2a5e439b99_10 (e : Evidence) :
    review check_8c2a5e439b99_10 1 e = positive check_8c2a5e439b99_10.mode ↔
    e.scope check_8c2a5e439b99_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_8c2a5e439b99_10 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_8c2a5e439b99_10 1 e
set_option maxRecDepth 4096 in
example : tests check_8c2a5e439b99_10 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_8c2a5e439b99_10 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《福建省航道条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd82033e83
原文节选
第十七条（节选）　禁止下列影响通航和破坏航道的行为：(一)在内河航道及海域航道功能区内进行水产养殖、设置固定渔具；
原列首项的适用要件与按项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_8279be21f511_17 : Rule :=
  ⟨"禁止下列影响通航和破坏航道的行为", .ban, ["在内河航道及海域航道功能区内进行水产养殖、设置固定渔具"]⟩
theorem rule_8279be21f511_17 (e : Evidence) :
    review check_8279be21f511_17 1 e = positive check_8279be21f511_17.mode ↔
    e.scope check_8279be21f511_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_8279be21f511_17 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_8279be21f511_17 1 e
set_option maxRecDepth 4096 in
example : tests check_8279be21f511_17 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_8279be21f511_17 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《福建省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800531641a1
原文节选
第二十一条（节选）　禁止在风景名胜区内进行下列活动：(一)开山、采石、开矿、开荒、采砂、取土、修坟立碑、刻字、围湖造田、填海造地等破坏景物、水体、林草植被和地形地貌的活动；
原列首项的适用要件与按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_73e408255b19_21 : Rule :=
  ⟨"禁止在风景名胜区内进行下列活动", .includeItem, ["开山、采石、开矿、开荒、采砂、取土、修坟立碑、刻字、围湖造田、填海造地等破坏景物、水体、林草植被和地形地貌的活动"]⟩
theorem rule_73e408255b19_21 (e : Evidence) :
    review check_73e408255b19_21 1 e = positive check_73e408255b19_21.mode ↔
    e.scope check_73e408255b19_21.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_73e408255b19_21 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_73e408255b19_21 1 e
set_option maxRecDepth 4096 in
example : tests check_73e408255b19_21 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_73e408255b19_21 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
