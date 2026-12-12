import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《长治市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017345ec43cb17fe
原文节选
第二十三条（节选）　严禁遗弃、虐待犬只。
直接禁止行为
-/
def check_9dc1ad2a1490_23 : Rule := ⟨.direct, "", "", "遗弃、虐待犬只"⟩
theorem rule_9dc1ad2a1490_23 (e : Evidence) :
    review check_9dc1ad2a1490_23 e = .conflict ↔ conflictFacts check_9dc1ad2a1490_23 e :=
  conflict_iff check_9dc1ad2a1490_23 e
example : tests check_9dc1ad2a1490_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《长治市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017345ec43cb17fe
原文节选
第二十九条（节选）　禁止在重点管理区域内从事犬只经营性养殖生产活动。
直接禁止行为
-/
def check_9dc1ad2a1490_29 : Rule := ⟨.direct, "", "", "在重点管理区域内从事犬只经营性养殖生产活动"⟩
theorem rule_9dc1ad2a1490_29 (e : Evidence) :
    review check_9dc1ad2a1490_29 e = .conflict ↔ conflictFacts check_9dc1ad2a1490_29 e :=
  conflict_iff check_9dc1ad2a1490_29 e
example : tests check_9dc1ad2a1490_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《长治市农村自建房管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc770cb650751
原文节选
第二十八条（节选）　未通过竣工验收的农村自建房不得用于从事经营活动。
直接禁止行为
-/
def check_c6a002628e8d_28 : Rule := ⟨.direct, "未通过竣工验收的农村自建房", "", "用于从事经营活动"⟩
theorem rule_c6a002628e8d_28 (e : Evidence) :
    review check_c6a002628e8d_28 e = .conflict ↔ conflictFacts check_c6a002628e8d_28 e :=
  conflict_iff check_c6a002628e8d_28 e
example : tests check_c6a002628e8d_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《长治市国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea018147a21f142c5f
原文节选
第十一条（节选）　禁止擅自征收、占用国家湿地公园的土地。
擅自行为限制
-/
def check_812771473c87_11 : Rule := ⟨.unilateral, "", "擅自", "征收、占用国家湿地公园的土地"⟩
theorem rule_812771473c87_11 (e : Evidence) :
    review check_812771473c87_11 e = .conflict ↔ conflictFacts check_812771473c87_11 e :=
  conflict_iff check_812771473c87_11 e
example : tests check_812771473c87_11 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《长治市城市照明管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179cab7c2dd1101
原文节选
第二十七条（节选）　禁止擅自在城市道路照明设施上设置广告或者装饰物。
擅自行为限制
-/
def check_d4a65dce4aa6_27 : Rule := ⟨.unilateral, "", "擅自", "在城市道路照明设施上设置广告或者装饰物"⟩
theorem rule_d4a65dce4aa6_27 (e : Evidence) :
    review check_d4a65dce4aa6_27 e = .conflict ↔ conflictFacts check_d4a65dce4aa6_27 e :=
  conflict_iff check_d4a65dce4aa6_27 e
example : tests check_d4a65dce4aa6_27 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《长治市城市照明管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179cab7c2dd1101
原文节选
第三十六条（节选）　任何单位和个人不得在城市道路照明中使用多光源无控光器的低效灯具；
直接禁止行为
-/
def check_d4a65dce4aa6_36 : Rule := ⟨.direct, "任何单位和个人", "", "在城市道路照明中使用多光源无控光器的低效灯具"⟩
theorem rule_d4a65dce4aa6_36 (e : Evidence) :
    review check_d4a65dce4aa6_36 e = .conflict ↔ conflictFacts check_d4a65dce4aa6_36 e :=
  conflict_iff check_d4a65dce4aa6_36 e
example : tests check_d4a65dce4aa6_36 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《长治市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aa3fcc9f7339e
原文节选
第四十一条（节选）　尊重他人隐私，禁止在旅馆客房、集体宿舍以及公共浴室、更衣室、卫生间等场所安装监控摄像头。
直接禁止行为
-/
def check_44829883b391_41 : Rule := ⟨.direct, "尊重他人隐私，", "", "在旅馆客房、集体宿舍以及公共浴室、更衣室、卫生间等场所安装监控摄像头"⟩
theorem rule_44829883b391_41 (e : Evidence) :
    review check_44829883b391_41 e = .conflict ↔ conflictFacts check_44829883b391_41 e :=
  conflict_iff check_44829883b391_41 e
example : tests check_44829883b391_41 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《长治市漳河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860b075c3b2b8a
原文节选
第三十六条（节选）　禁止随意变更水源涵养林地和天然草甸用途。
直接禁止行为
-/
def check_c4f8107887d8_36 : Rule := ⟨.direct, "", "", "随意变更水源涵养林地和天然草甸用途"⟩
theorem rule_c4f8107887d8_36 (e : Evidence) :
    review check_c4f8107887d8_36 e = .conflict ↔ conflictFacts check_c4f8107887d8_36 e :=
  conflict_iff check_c4f8107887d8_36 e
example : tests check_c4f8107887d8_36 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《长治市漳泽湖生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b14018831bfe2125016
原文节选
第十二条（节选）　漳泽湖重点保护区内的道路、景观不得过度照明。
直接禁止行为
-/
def check_a782ba9ca328_12 : Rule := ⟨.direct, "漳泽湖重点保护区内的道路、景观", "", "过度照明"⟩
theorem rule_a782ba9ca328_12 (e : Evidence) :
    review check_a782ba9ca328_12 e = .conflict ↔ conflictFacts check_a782ba9ca328_12 e :=
  conflict_iff check_a782ba9ca328_12 e
example : tests check_a782ba9ca328_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《长治市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017810aff4ce2c23
原文节选
第二十六条（节选）　商品零售经营者不得使用或者向消费者提供不可降解的塑料购物袋。
直接禁止行为
-/
def check_49cfae28f287_26 : Rule := ⟨.direct, "商品零售经营者", "", "使用或者向消费者提供不可降解的塑料购物袋"⟩
theorem rule_49cfae28f287_26 (e : Evidence) :
    review check_49cfae28f287_26 e = .conflict ↔ conflictFacts check_49cfae28f287_26 e :=
  conflict_iff check_49cfae28f287_26 e
example : tests check_49cfae28f287_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《长治市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017810aff4ce2c23
原文节选
第三十六条（节选）　禁止将已分类投放的生活垃圾混合收集。
直接禁止行为
-/
def check_49cfae28f287_36 : Rule := ⟨.direct, "", "", "将已分类投放的生活垃圾混合收集"⟩
theorem rule_49cfae28f287_36 (e : Evidence) :
    review check_49cfae28f287_36 e = .conflict ↔ conflictFacts check_49cfae28f287_36 e :=
  conflict_iff check_49cfae28f287_36 e
example : tests check_49cfae28f287_36 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《长治市见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dd4eb066547d9
原文节选
第十七条（节选）　禁止通过弄虚作假等手段骗取见义勇为荣誉称号、奖金。
直接禁止行为
-/
def check_510a1c28f8af_17 : Rule := ⟨.direct, "", "", "通过弄虚作假等手段骗取见义勇为荣誉称号、奖金"⟩
theorem rule_510a1c28f8af_17 (e : Evidence) :
    review check_510a1c28f8af_17 e = .conflict ↔ conflictFacts check_510a1c28f8af_17 e :=
  conflict_iff check_510a1c28f8af_17 e
example : tests check_510a1c28f8af_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《长治市辛安泉饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b84ede7685d
原文节选
第二十三条（节选）　任何单位和个人，不得侵占、损坏或者人为干扰监测设施以及监控设备。
直接禁止行为
-/
def check_2d76088cec0c_23 : Rule := ⟨.direct, "任何单位和个人，", "", "侵占、损坏或者人为干扰监测设施以及监控设备"⟩
theorem rule_2d76088cec0c_23 (e : Evidence) :
    review check_2d76088cec0c_23 e = .conflict ↔ conflictFacts check_2d76088cec0c_23 e :=
  conflict_iff check_2d76088cec0c_23 e
example : tests check_2d76088cec0c_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
