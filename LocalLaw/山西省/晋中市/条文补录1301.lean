import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《晋中市农村自建房屋质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd394d8ff575e
原文节选
第二十一条（节选）　禁止将不符合安全性能要求的农村自建房屋用作经营活动。
直接禁止行为
-/
def check_866070201625_21 : Rule := ⟨.direct, "", "", "将不符合安全性能要求的农村自建房屋用作经营活动"⟩
theorem rule_866070201625_21 (e : Evidence) :
    review check_866070201625_21 e = .conflict ↔ conflictFacts check_866070201625_21 e :=
  conflict_iff check_866070201625_21 e
example : tests check_866070201625_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《晋中市医疗废物管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747affa404133e
原文节选
第二十条（节选）　禁止采用工艺落后、不能保证安全和存在污染隐患的设施或者方法处置医疗废物。
直接禁止行为
-/
def check_d9b4fb1db304_20 : Rule := ⟨.direct, "", "", "采用工艺落后、不能保证安全和存在污染隐患的设施或者方法处置医疗废物"⟩
theorem rule_d9b4fb1db304_20 (e : Evidence) :
    review check_d9b4fb1db304_20 e = .conflict ↔ conflictFacts check_d9b4fb1db304_20 e :=
  conflict_iff check_d9b4fb1db304_20 e
example : tests check_d9b4fb1db304_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《晋中市国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a83a2e46d27b7
原文节选
第十五条（节选）　任何单位和个人未经批准不得占用国家湿地公园内的湿地。
须事先取得批准
-/
def check_fab9b548bbe1_15 : Rule := ⟨.prior .approval, "任何单位和个人未经批准", "未经批准", "占用国家湿地公园内的湿地"⟩
theorem rule_fab9b548bbe1_15 (e : Evidence) :
    review check_fab9b548bbe1_15 e = .conflict ↔ conflictFacts check_fab9b548bbe1_15 e :=
  conflict_iff check_fab9b548bbe1_15 e
example : tests check_fab9b548bbe1_15 =
    [.conflict, .notTriggered, .conflict, .pending, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《晋中市城市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018beabd6e70597a
原文节选
第二十九条（节选）　供热采暖系统不具备分户控制条件的，用户不得申请停止用热。
直接禁止行为
-/
def check_68e3f826fcbd_29 : Rule := ⟨.direct, "供热采暖系统不具备分户控制条件的，用户", "", "申请停止用热"⟩
theorem rule_68e3f826fcbd_29 (e : Evidence) :
    review check_68e3f826fcbd_29 e = .conflict ↔ conflictFacts check_68e3f826fcbd_29 e :=
  conflict_iff check_68e3f826fcbd_29 e
example : tests check_68e3f826fcbd_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《晋中市左权县红色文化遗址保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193059e4bd477d6
原文节选
第二十三条（节选）　禁止以歪曲、贬损、丑化、低俗化等方式利用红色文化遗址。
直接禁止行为
-/
def check_833689853cc3_23 : Rule := ⟨.direct, "", "", "以歪曲、贬损、丑化、低俗化等方式利用红色文化遗址"⟩
theorem rule_833689853cc3_23 (e : Evidence) :
    review check_833689853cc3_23 e = .conflict ↔ conflictFacts check_833689853cc3_23 e :=
  conflict_iff check_833689853cc3_23 e
example : tests check_833689853cc3_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《晋中市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017106735505786c
原文节选
第十五条（节选）　禁止乱堆乱倒垃圾、随处倾倒污水。
直接禁止行为
-/
def check_57b87593fd10_15 : Rule := ⟨.direct, "", "", "乱堆乱倒垃圾、随处倾倒污水"⟩
theorem rule_57b87593fd10_15 (e : Evidence) :
    review check_57b87593fd10_15 e = .conflict ↔ conflictFacts check_57b87593fd10_15 e :=
  conflict_iff check_57b87593fd10_15 e
example : tests check_57b87593fd10_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《晋中市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017106735505786c
原文节选
第十六条（节选）　禁止在托幼机构、中小学校等未成年人为主要活动人群的公共场所的室内外区域吸烟。
直接禁止行为
-/
def check_57b87593fd10_16 : Rule := ⟨.direct, "", "", "在托幼机构、中小学校等未成年人为主要活动人群的公共场所的室内外区域吸烟"⟩
theorem rule_57b87593fd10_16 (e : Evidence) :
    review check_57b87593fd10_16 e = .conflict ↔ conflictFacts check_57b87593fd10_16 e :=
  conflict_iff check_57b87593fd10_16 e
example : tests check_57b87593fd10_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《晋中市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017106735505786c
原文节选
第十七条（节选）　禁止露天焚烧秸秆、落叶、垃圾等产生烟尘污染的物质。
直接禁止行为
-/
def check_57b87593fd10_17 : Rule := ⟨.direct, "", "", "露天焚烧秸秆、落叶、垃圾等产生烟尘污染的物质"⟩
theorem rule_57b87593fd10_17 (e : Evidence) :
    review check_57b87593fd10_17 e = .conflict ↔ conflictFacts check_57b87593fd10_17 e :=
  conflict_iff check_57b87593fd10_17 e
example : tests check_57b87593fd10_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《晋中市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017106735505786c
原文节选
第十八条（节选）　车辆驾驶人或者乘车人不得向车外抛洒物品。
直接禁止行为
-/
def check_57b87593fd10_18 : Rule := ⟨.direct, "车辆驾驶人或者乘车人", "", "向车外抛洒物品"⟩
theorem rule_57b87593fd10_18 (e : Evidence) :
    review check_57b87593fd10_18 e = .conflict ↔ conflictFacts check_57b87593fd10_18 e :=
  conflict_iff check_57b87593fd10_18 e
example : tests check_57b87593fd10_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《晋中市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017106735505786c
原文节选
第十九条（节选）　禁止私搭乱建建筑物或者构筑物。
直接禁止行为
-/
def check_57b87593fd10_19 : Rule := ⟨.direct, "", "", "私搭乱建建筑物或者构筑物"⟩
theorem rule_57b87593fd10_19 (e : Evidence) :
    review check_57b87593fd10_19 e = .conflict ↔ conflictFacts check_57b87593fd10_19 e :=
  conflict_iff check_57b87593fd10_19 e
example : tests check_57b87593fd10_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《晋中市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017106735505786c
原文节选
第二十条（节选）　禁止在建筑物的阳台外、窗外、屋顶、平台等空间悬挂或者堆放危及他人安全的物品。
直接禁止行为
-/
def check_57b87593fd10_20 : Rule := ⟨.direct, "", "", "在建筑物的阳台外、窗外、屋顶、平台等空间悬挂或者堆放危及他人安全的物品"⟩
theorem rule_57b87593fd10_20 (e : Evidence) :
    review check_57b87593fd10_20 e = .conflict ↔ conflictFacts check_57b87593fd10_20 e :=
  conflict_iff check_57b87593fd10_20 e
example : tests check_57b87593fd10_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《晋中市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196ad97a00c04fa
原文节选
第十四条（节选）　禁止将已经分类投放的生活垃圾混合收集、混合运输、混合处理。
直接禁止行为
-/
def check_9dc24a9dc065_14 : Rule := ⟨.direct, "", "", "将已经分类投放的生活垃圾混合收集、混合运输、混合处理"⟩
theorem rule_9dc24a9dc065_14 (e : Evidence) :
    review check_9dc24a9dc065_14 e = .conflict ↔ conflictFacts check_9dc24a9dc065_14 e :=
  conflict_iff check_9dc24a9dc065_14 e
example : tests check_9dc24a9dc065_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《晋中市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cce699732132a
原文节选
第十条（节选）　禁止借用他人资质（资格）证书从事电梯安装、改造、修理活动。
直接禁止行为
-/
def check_8d97717d95e4_10 : Rule := ⟨.direct, "", "", "借用他人资质（资格）证书从事电梯安装、改造、修理活动"⟩
theorem rule_8d97717d95e4_10 (e : Evidence) :
    review check_8d97717d95e4_10 e = .conflict ↔ conflictFacts check_8d97717d95e4_10 e :=
  conflict_iff check_8d97717d95e4_10 e
example : tests check_8d97717d95e4_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《晋中市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169db78f8966f0a
原文节选
第十条（节选）　禁止任何单位和个人将餐厨废弃物、废弃油脂等非食品原料加工为食用油脂使用或销售。
直接禁止行为
-/
def check_ec05bfbecb8b_10 : Rule := ⟨.direct, "", "", "任何单位和个人将餐厨废弃物、废弃油脂等非食品原料加工为食用油脂使用或销售"⟩
theorem rule_ec05bfbecb8b_10 (e : Evidence) :
    review check_ec05bfbecb8b_10 e = .conflict ↔ conflictFacts check_ec05bfbecb8b_10 e :=
  conflict_iff check_ec05bfbecb8b_10 e
example : tests check_ec05bfbecb8b_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
