import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《桂林市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01814820aac43a6e
原文节选
第十一条（节选）　禁止转让、伪造或者变造养犬登记证、免疫证明和犬牌。
直接禁止行为
-/
def check_01e2342ef382_11 : Rule := ⟨.direct, "", "", "转让、伪造或者变造养犬登记证、免疫证明和犬牌"⟩
theorem rule_01e2342ef382_11 (e : Evidence) :
    review check_01e2342ef382_11 e = .conflict ↔ conflictFacts check_01e2342ef382_11 e :=
  conflict_iff check_01e2342ef382_11 e
example : tests check_01e2342ef382_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《桂林市喀斯特景观资源可持续利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017df0fb7bfe2a92
原文节选
第十二条（节选）　喀斯特景观资源保护范围内禁止开山、采石、采砂、取土、开矿、毁林、开荒、修坟立碑等破坏喀斯特景观资源的活动。
直接禁止行为
-/
def check_1b515a7a18f3_12 : Rule := ⟨.direct, "喀斯特景观资源保护范围内", "", "开山、采石、采砂、取土、开矿、毁林、开荒、修坟立碑等破坏喀斯特景观资源的活动"⟩
theorem rule_1b515a7a18f3_12 (e : Evidence) :
    review check_1b515a7a18f3_12 e = .conflict ↔ conflictFacts check_1b515a7a18f3_12 e :=
  conflict_iff check_1b515a7a18f3_12 e
example : tests check_1b515a7a18f3_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《桂林市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176abf1c6033687
原文节选
第十条（节选）　已建成地下综合管廊的道路，不得擅自开挖铺设管线。
擅自行为限制
-/
def check_086cb1fe16be_10 : Rule := ⟨.unilateral, "已建成地下综合管廊的道路，", "擅自", "开挖铺设管线"⟩
theorem rule_086cb1fe16be_10 (e : Evidence) :
    review check_086cb1fe16be_10 e = .conflict ↔ conflictFacts check_086cb1fe16be_10 e :=
  conflict_iff check_086cb1fe16be_10 e
example : tests check_086cb1fe16be_10 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《桂林市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638aad0ce04bde
原文节选
第二十二条（节选）　在城市主要街道和重点区域建（构）筑物屋顶不得设置户外广告。
直接禁止行为
-/
def check_ce749d8b58c7_22 : Rule := ⟨.direct, "在城市主要街道和重点区域建（构）筑物屋顶", "", "设置户外广告"⟩
theorem rule_ce749d8b58c7_22 (e : Evidence) :
    review check_ce749d8b58c7_22 e = .conflict ↔ conflictFacts check_ce749d8b58c7_22 e :=
  conflict_iff check_ce749d8b58c7_22 e
example : tests check_ce749d8b58c7_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《桂林市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179d0f2f5a41e3c
原文节选
第二十二条（节选）　城市树木不得随意迁移。
直接禁止行为
-/
def check_745aa61d92a0_22 : Rule := ⟨.direct, "城市树木", "", "随意迁移"⟩
theorem rule_745aa61d92a0_22 (e : Evidence) :
    review check_745aa61d92a0_22 e = .conflict ↔ conflictFacts check_745aa61d92a0_22 e :=
  conflict_iff check_745aa61d92a0_22 e
example : tests check_745aa61d92a0_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《桂林市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179d0f2f5a41e3c
原文节选
第二十三条（节选）　城市树木不得随意修剪。
直接禁止行为
-/
def check_745aa61d92a0_23 : Rule := ⟨.direct, "城市树木", "", "随意修剪"⟩
theorem rule_745aa61d92a0_23 (e : Evidence) :
    review check_745aa61d92a0_23 e = .conflict ↔ conflictFacts check_745aa61d92a0_23 e :=
  conflict_iff check_745aa61d92a0_23 e
example : tests check_745aa61d92a0_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《桂林市旅游市场秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a255263835e17
原文节选
第十三条（节选）　景区景点不得为未填报旅游电子行程单的旅游团队提供团队优惠价格。
直接禁止行为
-/
def check_21f5f5333ce7_13 : Rule := ⟨.direct, "景区景点", "", "为未填报旅游电子行程单的旅游团队提供团队优惠价格"⟩
theorem rule_21f5f5333ce7_13 (e : Evidence) :
    review check_21f5f5333ce7_13 e = .conflict ↔ conflictFacts check_21f5f5333ce7_13 e :=
  conflict_iff check_21f5f5333ce7_13 e
example : tests check_21f5f5333ce7_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《桂林市旅游市场秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a255263835e17
原文节选
第十九条（节选）　购物场所或者另行付费旅游项目经营者不得以回扣、佣金、人头费、奖励等名义贿赂旅行社及其工作人员或者委派的导游。
直接禁止行为
-/
def check_21f5f5333ce7_19 : Rule := ⟨.direct, "购物场所或者另行付费旅游项目经营者", "", "以回扣、佣金、人头费、奖励等名义贿赂旅行社及其工作人员或者委派的导游"⟩
theorem rule_21f5f5333ce7_19 (e : Evidence) :
    review check_21f5f5333ce7_19 e = .conflict ↔ conflictFacts check_21f5f5333ce7_19 e :=
  conflict_iff check_21f5f5333ce7_19 e
example : tests check_21f5f5333ce7_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《桂林市漓江洲岛滩涂保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ed0a7515e4d
原文节选
第五条（节选）　经依法批准利用洲岛、滩涂开展非营利性文体休闲旅游活动项目的，经营管理者不得破坏河道行洪和自然景观。
直接禁止行为
-/
def check_72284afa040c_5 : Rule := ⟨.direct, "经依法批准利用洲岛、滩涂开展非营利性文体休闲旅游活动项目的，经营管理者", "", "破坏河道行洪和自然景观"⟩
theorem rule_72284afa040c_5 (e : Evidence) :
    review check_72284afa040c_5 e = .conflict ↔ conflictFacts check_72284afa040c_5 e :=
  conflict_iff check_72284afa040c_5 e
example : tests check_72284afa040c_5 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《桂林市石刻保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824f4e2674c
原文节选
第十一条（节选）　任何单位、组织和个人不得擅自移动、拆除、损毁石刻保护标志和界碑界桩。
擅自行为限制
-/
def check_3054a57c1cae_11 : Rule := ⟨.unilateral, "任何单位、组织和个人", "擅自", "移动、拆除、损毁石刻保护标志和界碑界桩"⟩
theorem rule_3054a57c1cae_11 (e : Evidence) :
    review check_3054a57c1cae_11 e = .conflict ↔ conflictFacts check_3054a57c1cae_11 e :=
  conflict_iff check_3054a57c1cae_11 e
example : tests check_3054a57c1cae_11 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《桂林市红军长征湘江战役红色资源保护传承规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c32ce718118b3
原文节选
第十四条（节选）　禁止在红军长征湘江战役红色资源保护范围内设立经营性娱乐场所。
直接禁止行为
-/
def check_dc4a1faa0598_14 : Rule := ⟨.direct, "", "", "在红军长征湘江战役红色资源保护范围内设立经营性娱乐场所"⟩
theorem rule_dc4a1faa0598_14 (e : Evidence) :
    review check_dc4a1faa0598_14 e = .conflict ↔ conflictFacts check_dc4a1faa0598_14 e :=
  conflict_iff check_dc4a1faa0598_14 e
example : tests check_dc4a1faa0598_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《桂林市青狮潭水库饮用水水源保护管理规定》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb01863ab490ce55d7
原文节选
第十三条（节选）　禁止在饮用水水源保护区范围内新种植速生桉树等轮伐期不足十年的用材林。
直接禁止行为
-/
def check_d6a1c16629ae_13 : Rule := ⟨.direct, "", "", "在饮用水水源保护区范围内新种植速生桉树等轮伐期不足十年的用材林"⟩
theorem rule_d6a1c16629ae_13 (e : Evidence) :
    review check_d6a1c16629ae_13 e = .conflict ↔ conflictFacts check_d6a1c16629ae_13 e :=
  conflict_iff check_d6a1c16629ae_13 e
example : tests check_d6a1c16629ae_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
