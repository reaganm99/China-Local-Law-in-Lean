import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《湖南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f26411414c8a
原文节选
第十一条（节选）　省人民代表大会预备会议的议程为：（一）选举省人民代表大会会议主席团和秘书长；
原列首项的适用要件与按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_af71b7de1f3a_11 : Rule :=
  ⟨"省人民代表大会预备会议的议程为", .includeItem, ["选举省人民代表大会会议主席团和秘书长"]⟩
theorem rule_af71b7de1f3a_11 (e : Evidence) :
    review check_af71b7de1f3a_11 1 e = positive check_af71b7de1f3a_11.mode ↔
    e.scope check_af71b7de1f3a_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_af71b7de1f3a_11 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_af71b7de1f3a_11 1 e
set_option maxRecDepth 4096 in
example : tests check_af71b7de1f3a_11 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_af71b7de1f3a_11 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《湖南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f26411414c8a
原文节选
第十五条（节选）　主席团第一次会议的议程为：（一）推选主席团常务主席；
原列首项的适用要件与按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_af71b7de1f3a_15 : Rule :=
  ⟨"主席团第一次会议的议程为", .includeItem, ["推选主席团常务主席"]⟩
theorem rule_af71b7de1f3a_15 (e : Evidence) :
    review check_af71b7de1f3a_15 1 e = positive check_af71b7de1f3a_15.mode ↔
    e.scope check_af71b7de1f3a_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_af71b7de1f3a_15 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_af71b7de1f3a_15 1 e
set_option maxRecDepth 4096 in
example : tests check_af71b7de1f3a_15 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_af71b7de1f3a_15 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《湖南省促进学生心理健康条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301976232010f0610
原文节选
第四条（节选）　促进学生心理健康应当践行社会主义核心价值观，树立科学的人才观、成才观、教育观，注重德育、智育、体育、美育、劳动教育等五育相融合，培养学生热爱生活、珍视生命、乐观自信、积极向上的心理品质：（一）坚持立德树人，发挥英雄模范、劳动模范、道德模范作用，推动思想政治教育小课堂和社会大课堂有效融合，将德育融入学生成长各环节，引导学生树立正确的世界观、人生观、价值观；
原列首项的适用要件与按项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_f33475c3527e_4 : Rule :=
  ⟨"促进学生心理健康应当践行社会主义核心价值观，树立科学的人才观、成才观、教育观，注重德育、智育、体育、美育、劳动教育等五育相融合，培养学生热爱生活、珍视生命、乐观自信、积极向上的心理品质", .duty, ["坚持立德树人，发挥英雄模范、劳动模范、道德模范作用，推动思想政治教育小课堂和社会大课堂有效融合，将德育融入学生成长各环节，引导学生树立正确的世界观、人生观、价值观"]⟩
theorem rule_f33475c3527e_4 (e : Evidence) :
    review check_f33475c3527e_4 1 e = positive check_f33475c3527e_4.mode ↔
    e.scope check_f33475c3527e_4.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f33475c3527e_4 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_f33475c3527e_4 1 e
set_option maxRecDepth 4096 in
example : tests check_f33475c3527e_4 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_f33475c3527e_4 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《湖南省紫鹊界梯田梅山龙宫风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017693a34cf4187b
原文节选
第十二条（节选）　在风景名胜区内，禁止下列行为：（一）烧山、开山、采石、开矿、开荒、修坟立碑等破坏景观、植被和地形地貌的行为；
原列首项的适用要件与按项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_702541819ee8_12 : Rule :=
  ⟨"在风景名胜区内，禁止下列行为", .ban, ["烧山、开山、采石、开矿、开荒、修坟立碑等破坏景观、植被和地形地貌的行为"]⟩
theorem rule_702541819ee8_12 (e : Evidence) :
    review check_702541819ee8_12 1 e = positive check_702541819ee8_12.mode ↔
    e.scope check_702541819ee8_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_702541819ee8_12 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_702541819ee8_12 1 e
set_option maxRecDepth 4096 in
example : tests check_702541819ee8_12 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_702541819ee8_12 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《湖南省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176936dfe001600
原文节选
第十八条（节选）　风景名胜区内禁止进行下列活动：（一）开山、采石、开矿、围湖造地、开荒、毁损溶洞资源、修坟立碑等破坏景观、植被和地形地貌的活动；
原列首项的适用要件与按项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_5c502569772d_18 : Rule :=
  ⟨"风景名胜区内禁止进行下列活动", .ban, ["开山、采石、开矿、围湖造地、开荒、毁损溶洞资源、修坟立碑等破坏景观、植被和地形地貌的活动"]⟩
theorem rule_5c502569772d_18 (e : Evidence) :
    review check_5c502569772d_18 1 e = positive check_5c502569772d_18.mode ↔
    e.scope check_5c502569772d_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_5c502569772d_18 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_5c502569772d_18 1 e
set_option maxRecDepth 4096 in
example : tests check_5c502569772d_18 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_5c502569772d_18 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
