import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《无锡市产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ad879418f
原文节选
第二十一条（节选）　生产者、销售者不得伪造或者冒用认证标志、采用国际标准产品标志、许可证标记、商品条码、防伪标志或者其他表明产品质量状况的标志。
直接禁止行为
-/
def check_c211ec5f449d_21 : Rule := ⟨.direct, "生产者、销售者", "", "伪造或者冒用认证标志、采用国际标准产品标志、许可证标记、商品条码、防伪标志或者其他表明产品质量状况的标志"⟩
theorem rule_c211ec5f449d_21 (e : Evidence) :
    review check_c211ec5f449d_21 e = .conflict ↔ conflictFacts check_c211ec5f449d_21 e :=
  conflict_iff check_c211ec5f449d_21 e
example : tests check_c211ec5f449d_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《无锡市产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ad879418f
原文节选
第二十八条（节选）　被查封、扣押的产品，任何单位和个人不得擅自启封、转移、变卖、隐匿或者损毁。
擅自行为限制
-/
def check_c211ec5f449d_28 : Rule := ⟨.unilateral, "被查封、扣押的产品，任何单位和个人", "擅自", "启封、转移、变卖、隐匿或者损毁"⟩
theorem rule_c211ec5f449d_28 (e : Evidence) :
    review check_c211ec5f449d_28 e = .conflict ↔ conflictFacts check_c211ec5f449d_28 e :=
  conflict_iff check_c211ec5f449d_28 e
example : tests check_c211ec5f449d_28 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《无锡市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cdc7180dcb
原文节选
第十二条（节选）　双方协商代表不得相互兼任。
直接禁止行为
-/
def check_6678eb062d16_12 : Rule := ⟨.direct, "双方协商代表", "", "相互兼任"⟩
theorem rule_6678eb062d16_12 (e : Evidence) :
    review check_6678eb062d16_12 e = .conflict ↔ conflictFacts check_6678eb062d16_12 e :=
  conflict_iff check_6678eb062d16_12 e
example : tests check_6678eb062d16_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《无锡市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967ba584e74a60
原文节选
第三十五条（节选）　依法办理的政务服务事项，不得增设办理环节和申请资料。
直接禁止行为
-/
def check_fdb5285a6d90_35 : Rule := ⟨.direct, "依法办理的政务服务事项，", "", "增设办理环节和申请资料"⟩
theorem rule_fdb5285a6d90_35 (e : Evidence) :
    review check_fdb5285a6d90_35 e = .conflict ↔ conflictFacts check_fdb5285a6d90_35 e :=
  conflict_iff check_fdb5285a6d90_35 e
example : tests check_fdb5285a6d90_35 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《无锡市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc60e47a93b07
原文节选
第四十四条（节选）　禁止使用国家明令淘汰的耗水量高的生产工艺、用水设备和器具。
直接禁止行为
-/
def check_6c0c2b241c1d_44 : Rule := ⟨.direct, "", "", "使用国家明令淘汰的耗水量高的生产工艺、用水设备和器具"⟩
theorem rule_6c0c2b241c1d_44 (e : Evidence) :
    review check_6c0c2b241c1d_44 e = .conflict ↔ conflictFacts check_6c0c2b241c1d_44 e :=
  conflict_iff check_6c0c2b241c1d_44 e
example : tests check_6c0c2b241c1d_44 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《无锡市促进行业协会发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284332e502ab
原文节选
第十条（节选）　国家机关工作人员不得兼任行业协会的职务。
直接禁止行为
-/
def check_67a330f6da48_10 : Rule := ⟨.direct, "国家机关工作人员", "", "兼任行业协会的职务"⟩
theorem rule_67a330f6da48_10 (e : Evidence) :
    review check_67a330f6da48_10 e = .conflict ↔ conflictFacts check_67a330f6da48_10 e :=
  conflict_iff check_67a330f6da48_10 e
example : tests check_67a330f6da48_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《无锡市促进行业协会发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284332e502ab
原文节选
第十二条（节选）　行业协会的正常活动与合法权益受法律保护，任何组织和个人不得非法干涉和侵害。
直接禁止行为
-/
def check_67a330f6da48_12 : Rule := ⟨.direct, "行业协会的正常活动与合法权益受法律保护，任何组织和个人", "", "非法干涉和侵害"⟩
theorem rule_67a330f6da48_12 (e : Evidence) :
    review check_67a330f6da48_12 e = .conflict ↔ conflictFacts check_67a330f6da48_12 e :=
  conflict_iff check_67a330f6da48_12 e
example : tests check_67a330f6da48_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《无锡市公路条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bb15ed1049a5
原文节选
第十一条（节选）　公路、公路用地和公路附属设施受法律保护，任何单位和个人不得破坏、损坏或者非法占用。
直接禁止行为
-/
def check_583625fa1c80_11 : Rule := ⟨.direct, "公路、公路用地和公路附属设施受法律保护，任何单位和个人", "", "破坏、损坏或者非法占用"⟩
theorem rule_583625fa1c80_11 (e : Evidence) :
    review check_583625fa1c80_11 e = .conflict ↔ conflictFacts check_583625fa1c80_11 e :=
  conflict_iff check_583625fa1c80_11 e
example : tests check_583625fa1c80_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《无锡市公路条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bb15ed1049a5
原文节选
第三十二条（节选）　禁止在公路两侧违规占用耕地建设绿化带。
直接禁止行为
-/
def check_583625fa1c80_32 : Rule := ⟨.direct, "", "", "在公路两侧违规占用耕地建设绿化带"⟩
theorem rule_583625fa1c80_32 (e : Evidence) :
    review check_583625fa1c80_32 e = .conflict ↔ conflictFacts check_583625fa1c80_32 e :=
  conflict_iff check_583625fa1c80_32 e
example : tests check_583625fa1c80_32 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《无锡市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612888fea34003
原文节选
第六条（节选）　养犬不得损害他人的合法权益。
直接禁止行为
-/
def check_5109e43796b2_6 : Rule := ⟨.direct, "养犬", "", "损害他人的合法权益"⟩
theorem rule_5109e43796b2_6 (e : Evidence) :
    review check_5109e43796b2_6 e = .conflict ↔ conflictFacts check_5109e43796b2_6 e :=
  conflict_iff check_5109e43796b2_6 e
example : tests check_5109e43796b2_6 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《无锡市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612888fea34003
原文节选
第十七条（节选）　禁止伪造、变造、涂改、转让、买卖与养犬和从事犬只经营活动相关的证件、证明。
直接禁止行为
-/
def check_5109e43796b2_17 : Rule := ⟨.direct, "", "", "伪造、变造、涂改、转让、买卖与养犬和从事犬只经营活动相关的证件、证明"⟩
theorem rule_5109e43796b2_17 (e : Evidence) :
    review check_5109e43796b2_17 e = .conflict ↔ conflictFacts check_5109e43796b2_17 e :=
  conflict_iff check_5109e43796b2_17 e
example : tests check_5109e43796b2_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《无锡市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c40db504f2
原文节选
第十五条（节选）　禁止涂改、伪造、租借、买卖出租汽车经营资格证、出租汽车车辆运营证或者出租汽车驾驶员资格证。
直接禁止行为
-/
def check_75b813b18933_15 : Rule := ⟨.direct, "", "", "涂改、伪造、租借、买卖出租汽车经营资格证、出租汽车车辆运营证或者出租汽车驾驶员资格证"⟩
theorem rule_75b813b18933_15 (e : Evidence) :
    review check_75b813b18933_15 e = .conflict ↔ conflictFacts check_75b813b18933_15 e :=
  conflict_iff check_75b813b18933_15 e
example : tests check_75b813b18933_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《无锡市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c40db504f2
原文节选
第二十条（节选）　出租汽车经营者和出租汽车驾驶员不得将出租汽车交给无出租汽车驾驶员资格证和服务卡的人员驾驶运营。
直接禁止行为
-/
def check_75b813b18933_20 : Rule := ⟨.direct, "出租汽车经营者和出租汽车驾驶员", "", "将出租汽车交给无出租汽车驾驶员资格证和服务卡的人员驾驶运营"⟩
theorem rule_75b813b18933_20 (e : Evidence) :
    review check_75b813b18933_20 e = .conflict ↔ conflictFacts check_75b813b18933_20 e :=
  conflict_iff check_75b813b18933_20 e
example : tests check_75b813b18933_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《无锡市发展规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b723431a3571f
原文节选
第二十五条（节选）　不符合发展规划以及相关专项规划、区域规划产业政策或者重大生产力布局的投资项目，不得审批、核准。
直接禁止行为
-/
def check_f20523b276f8_25 : Rule := ⟨.direct, "不符合发展规划以及相关专项规划、区域规划产业政策或者重大生产力布局的投资项目，", "", "审批、核准"⟩
theorem rule_f20523b276f8_25 (e : Evidence) :
    review check_f20523b276f8_25 e = .conflict ↔ conflictFacts check_f20523b276f8_25 e :=
  conflict_iff check_f20523b276f8_25 e
example : tests check_f20523b276f8_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《无锡市和美乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc448680c30f7
原文节选
第九条（节选）　严格规范村庄撤并，不得违背农民意愿、违反法定程序撤并村庄。
直接禁止行为
-/
def check_11cef00b7965_9 : Rule := ⟨.direct, "严格规范村庄撤并，", "", "违背农民意愿、违反法定程序撤并村庄"⟩
theorem rule_11cef00b7965_9 (e : Evidence) :
    review check_11cef00b7965_9 e = .conflict ↔ conflictFacts check_11cef00b7965_9 e :=
  conflict_iff check_11cef00b7965_9 e
example : tests check_11cef00b7965_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《无锡市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3fabcdf39f2
原文节选
第二十九条（节选）　任何单位、组织和个人不得擅自命名、更名或者编排门牌号。
擅自行为限制
-/
def check_38bfce2b8504_29 : Rule := ⟨.unilateral, "任何单位、组织和个人", "擅自", "命名、更名或者编排门牌号"⟩
theorem rule_38bfce2b8504_29 (e : Evidence) :
    review check_38bfce2b8504_29 e = .conflict ↔ conflictFacts check_38bfce2b8504_29 e :=
  conflict_iff check_38bfce2b8504_29 e
example : tests check_38bfce2b8504_29 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《无锡市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3fabcdf39f2
原文节选
第三十条（节选）　被销名的地名不得再作为同类地名使用。
直接禁止行为
-/
def check_38bfce2b8504_30 : Rule := ⟨.direct, "被销名的地名", "", "再作为同类地名使用"⟩
theorem rule_38bfce2b8504_30 (e : Evidence) :
    review check_38bfce2b8504_30 e = .conflict ↔ conflictFacts check_38bfce2b8504_30 e :=
  conflict_iff check_38bfce2b8504_30 e
example : tests check_38bfce2b8504_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《无锡市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da0184329641ca1389
原文节选
第二十二条（节选）　不得破坏绿化用地的地形、地貌、水体和植被。
直接禁止行为
-/
def check_de93a6ce8d7a_22 : Rule := ⟨.direct, "", "", "破坏绿化用地的地形、地貌、水体和植被"⟩
theorem rule_de93a6ce8d7a_22 (e : Evidence) :
    review check_de93a6ce8d7a_22 e = .conflict ↔ conflictFacts check_de93a6ce8d7a_22 e :=
  conflict_iff check_de93a6ce8d7a_22 e
example : tests check_de93a6ce8d7a_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《无锡市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3f8a5126a90
原文节选
第二十七条（节选）　禁止占用快速路、主干路作为经营性场所和机动车停车场所；
直接禁止行为
-/
def check_c208b48f7dc5_27 : Rule := ⟨.direct, "", "", "占用快速路、主干路作为经营性场所和机动车停车场所"⟩
theorem rule_c208b48f7dc5_27 (e : Evidence) :
    review check_c208b48f7dc5_27 e = .conflict ↔ conflictFacts check_c208b48f7dc5_27 e :=
  conflict_iff check_c208b48f7dc5_27 e
example : tests check_c208b48f7dc5_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《无锡市外送快餐卫生管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612884de373cdf
原文节选
第十四条（节选）　禁止重复使用一次性使用的外送快餐容器、包装材料和食品用工具。
直接禁止行为
-/
def check_4d530027a2df_14 : Rule := ⟨.direct, "", "", "重复使用一次性使用的外送快餐容器、包装材料和食品用工具"⟩
theorem rule_4d530027a2df_14 (e : Evidence) :
    review check_4d530027a2df_14 e = .conflict ↔ conflictFacts check_4d530027a2df_14 e :=
  conflict_iff check_4d530027a2df_14 e
example : tests check_4d530027a2df_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《无锡市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168ac1775150a05
原文节选
第四十条（节选）　无其他法定事由、非经法定程序，用人单位不得解除劳动关系。
直接禁止行为
-/
def check_58f8394d5e5b_40 : Rule := ⟨.direct, "无其他法定事由、非经法定程序，用人单位", "", "解除劳动关系"⟩
theorem rule_58f8394d5e5b_40 (e : Evidence) :
    review check_58f8394d5e5b_40 e = .conflict ↔ conflictFacts check_58f8394d5e5b_40 e :=
  conflict_iff check_58f8394d5e5b_40 e
example : tests check_58f8394d5e5b_40 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《无锡市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168ac1775150a05
原文节选
第四十五条（节选）　禁止对见义勇为人员或者其近亲属实施恐吓、威胁、侮辱、殴打、诬告、陷害。
直接禁止行为
-/
def check_58f8394d5e5b_45 : Rule := ⟨.direct, "", "", "对见义勇为人员或者其近亲属实施恐吓、威胁、侮辱、殴打、诬告、陷害"⟩
theorem rule_58f8394d5e5b_45 (e : Evidence) :
    review check_58f8394d5e5b_45 e = .conflict ↔ conflictFacts check_58f8394d5e5b_45 e :=
  conflict_iff check_58f8394d5e5b_45 e
example : tests check_58f8394d5e5b_45 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《无锡市宜兴紫砂保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805727930ea3
原文节选
第八条（节选）　禁止无证开采、超范围开采、破坏性开采宜兴紫砂矿产资源等行为。
直接禁止行为
-/
def check_922c826c40d6_8 : Rule := ⟨.direct, "", "", "无证开采、超范围开采、破坏性开采宜兴紫砂矿产资源等行为"⟩
theorem rule_922c826c40d6_8 (e : Evidence) :
    review check_922c826c40d6_8 e = .conflict ↔ conflictFacts check_922c826c40d6_8 e :=
  conflict_iff check_922c826c40d6_8 e
example : tests check_922c826c40d6_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《无锡市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0805fab9270b9
原文节选
第三十三条（节选）　生活垃圾、建筑垃圾、园林绿化垃圾实施分类管理，任何单位和个人不得随意倾倒、堆放、丢弃、抛撒、遗撒或者焚烧。
直接禁止行为
-/
def check_c19bf90261c5_33 : Rule := ⟨.direct, "生活垃圾、建筑垃圾、园林绿化垃圾实施分类管理，任何单位和个人", "", "随意倾倒、堆放、丢弃、抛撒、遗撒或者焚烧"⟩
theorem rule_c19bf90261c5_33 (e : Evidence) :
    review check_c19bf90261c5_33 e = .conflict ↔ conflictFacts check_c19bf90261c5_33 e :=
  conflict_iff check_c19bf90261c5_33 e
example : tests check_c19bf90261c5_33 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《无锡市建设工程安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da0184329772081394
原文节选
第九条（节选）　禁止建设单位将建设工程发包给不具备相应资质条件的承包单位。
直接禁止行为
-/
def check_ba9e1a2068c9_9 : Rule := ⟨.direct, "", "", "建设单位将建设工程发包给不具备相应资质条件的承包单位"⟩
theorem rule_ba9e1a2068c9_9 (e : Evidence) :
    review check_ba9e1a2068c9_9 e = .conflict ↔ conflictFacts check_ba9e1a2068c9_9 e :=
  conflict_iff check_ba9e1a2068c9_9 e
example : tests check_ba9e1a2068c9_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《无锡市建设工程安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da0184329772081394
原文节选
第四十六条（节选）　检查人员不得泄漏被检查单位的技术秘密和商业秘密。
直接禁止行为
-/
def check_ba9e1a2068c9_46 : Rule := ⟨.direct, "检查人员", "", "泄漏被检查单位的技术秘密和商业秘密"⟩
theorem rule_ba9e1a2068c9_46 (e : Evidence) :
    review check_ba9e1a2068c9_46 e = .conflict ↔ conflictFacts check_ba9e1a2068c9_46 e :=
  conflict_iff check_ba9e1a2068c9_46 e
example : tests check_ba9e1a2068c9_46 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《无锡市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f8f118351e31
原文节选
第二十九条（节选）　禁止任何形式的工程转包和违法分包。
直接禁止行为
-/
def check_baea46f1855e_29 : Rule := ⟨.direct, "", "", "任何形式的工程转包和违法分包"⟩
theorem rule_baea46f1855e_29 (e : Evidence) :
    review check_baea46f1855e_29 e = .conflict ↔ conflictFacts check_baea46f1855e_29 e :=
  conflict_iff check_baea46f1855e_29 e
example : tests check_baea46f1855e_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《无锡市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5f38035384b
原文节选
第十六条（节选）　住宅装修不得擅自在楼面结构层开凿、扩大洞口或者拆改楼面次梁、楼梯等次要构件。
擅自行为限制
-/
def check_f073d67d341c_16 : Rule := ⟨.unilateral, "住宅装修", "擅自", "在楼面结构层开凿、扩大洞口或者拆改楼面次梁、楼梯等次要构件"⟩
theorem rule_f073d67d341c_16 (e : Evidence) :
    review check_f073d67d341c_16 e = .conflict ↔ conflictFacts check_f073d67d341c_16 e :=
  conflict_iff check_f073d67d341c_16 e
example : tests check_f073d67d341c_16 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《无锡市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805f487d0ec7
原文节选
第十一条（节选）　排水单位和个人不得混接雨污管道。
直接禁止行为
-/
def check_949201351e5f_11 : Rule := ⟨.direct, "排水单位和个人", "", "混接雨污管道"⟩
theorem rule_949201351e5f_11 (e : Evidence) :
    review check_949201351e5f_11 e = .conflict ↔ conflictFacts check_949201351e5f_11 e :=
  conflict_iff check_949201351e5f_11 e
example : tests check_949201351e5f_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《无锡市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805f487d0ec7
原文节选
第十八条（节选）　在雨水、污水分流地区，不得将污水排入雨水管网。
直接禁止行为
-/
def check_949201351e5f_18 : Rule := ⟨.direct, "在雨水、污水分流地区，", "", "将污水排入雨水管网"⟩
theorem rule_949201351e5f_18 (e : Evidence) :
    review check_949201351e5f_18 e = .conflict ↔ conflictFacts check_949201351e5f_18 e :=
  conflict_iff check_949201351e5f_18 e
example : tests check_949201351e5f_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《无锡市水资源节约利用条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a199bbb606778a
原文节选
第二十条（节选）　禁止生产、销售或者在生产经营中使用国家明令淘汰的耗水量高的技术、工艺、设备和产品。
直接禁止行为
-/
def check_27c77244cd8b_20 : Rule := ⟨.direct, "", "", "生产、销售或者在生产经营中使用国家明令淘汰的耗水量高的技术、工艺、设备和产品"⟩
theorem rule_27c77244cd8b_20 (e : Evidence) :
    review check_27c77244cd8b_20 e = .conflict ↔ conflictFacts check_27c77244cd8b_20 e :=
  conflict_iff check_27c77244cd8b_20 e
example : tests check_27c77244cd8b_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《无锡市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b30218130802
原文节选
第三十四条（节选）　禁止违法利用、占用河道岸线。
直接禁止行为
-/
def check_5aba2b9d4b26_34 : Rule := ⟨.direct, "", "", "违法利用、占用河道岸线"⟩
theorem rule_5aba2b9d4b26_34 (e : Evidence) :
    review check_5aba2b9d4b26_34 e = .conflict ↔ conflictFacts check_5aba2b9d4b26_34 e :=
  conflict_iff check_5aba2b9d4b26_34 e
example : tests check_5aba2b9d4b26_34 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《无锡市测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3fbd8cb6adc
原文节选
第十九条（节选）　涉及国家安全、国家秘密等不适宜公开招标的测绘项目，不得公开招标。
直接禁止行为
-/
def check_e4502911af3b_19 : Rule := ⟨.direct, "涉及国家安全、国家秘密等不适宜公开招标的测绘项目，", "", "公开招标"⟩
theorem rule_e4502911af3b_19 (e : Evidence) :
    review check_e4502911af3b_19 e = .conflict ↔ conflictFacts check_e4502911af3b_19 e :=
  conflict_iff check_e4502911af3b_19 e
example : tests check_e4502911af3b_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《无锡市测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3fbd8cb6adc
原文节选
第二十六条（节选）　测绘单位不得向测绘质量监督检验机构隐瞒真实情况、提供虚假材料或者伪造资料。
直接禁止行为
-/
def check_e4502911af3b_26 : Rule := ⟨.direct, "测绘单位", "", "向测绘质量监督检验机构隐瞒真实情况、提供虚假材料或者伪造资料"⟩
theorem rule_e4502911af3b_26 (e : Evidence) :
    review check_e4502911af3b_26 e = .conflict ↔ conflictFacts check_e4502911af3b_26 e :=
  conflict_iff check_e4502911af3b_26 e
example : tests check_e4502911af3b_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《无锡市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d62bae86f53
原文节选
第五条（节选）　机关、团体、企业、事业等单位不得以签订协议等形式转移消防安全责任。
直接禁止行为
-/
def check_93335003cc38_5 : Rule := ⟨.direct, "机关、团体、企业、事业等单位", "", "以签订协议等形式转移消防安全责任"⟩
theorem rule_93335003cc38_5 (e : Evidence) :
    review check_93335003cc38_5 e = .conflict ↔ conflictFacts check_93335003cc38_5 e :=
  conflict_iff check_93335003cc38_5 e
example : tests check_93335003cc38_5 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《无锡市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d62bae86f53
原文节选
第二十二条（节选）　禁止在建筑物地下一层以下开设歌舞娱乐放映游艺、剧本杀、密室逃脱等场所。
直接禁止行为
-/
def check_93335003cc38_22 : Rule := ⟨.direct, "", "", "在建筑物地下一层以下开设歌舞娱乐放映游艺、剧本杀、密室逃脱等场所"⟩
theorem rule_93335003cc38_22 (e : Evidence) :
    review check_93335003cc38_22 e = .conflict ↔ conflictFacts check_93335003cc38_22 e :=
  conflict_iff check_93335003cc38_22 e
example : tests check_93335003cc38_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《无锡市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d62bae86f53
原文节选
第三十三条（节选）　车间、仓库、商场、市场和公共娱乐场所内不得安排住宿。
直接禁止行为
-/
def check_93335003cc38_33 : Rule := ⟨.direct, "车间、仓库、商场、市场和公共娱乐场所内", "", "安排住宿"⟩
theorem rule_93335003cc38_33 (e : Evidence) :
    review check_93335003cc38_33 e = .conflict ↔ conflictFacts check_93335003cc38_33 e :=
  conflict_iff check_93335003cc38_33 e
example : tests check_93335003cc38_33 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《无锡市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f814214030a
原文节选
第十三条（节选）　湿地保护规划是湿地保护、利用、管理的依据，任何单位和个人不得擅自修改或者调整。
擅自行为限制
-/
def check_11af47361a40_13 : Rule := ⟨.unilateral, "湿地保护规划是湿地保护、利用、管理的依据，任何单位和个人", "擅自", "修改或者调整"⟩
theorem rule_11af47361a40_13 (e : Evidence) :
    review check_11af47361a40_13 e = .conflict ↔ conflictFacts check_11af47361a40_13 e :=
  conflict_iff check_11af47361a40_13 e
example : tests check_11af47361a40_13 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《无锡市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc5fc5d783a3d
原文节选
第四十七条（节选）　物业管理区域内的公建配套设施不得擅自改变使用功能。
擅自行为限制
-/
def check_0ff0fc08b1af_47 : Rule := ⟨.unilateral, "物业管理区域内的公建配套设施", "擅自", "改变使用功能"⟩
theorem rule_0ff0fc08b1af_47 (e : Evidence) :
    review check_0ff0fc08b1af_47 e = .conflict ↔ conflictFacts check_0ff0fc08b1af_47 e :=
  conflict_iff check_0ff0fc08b1af_47 e
example : tests check_0ff0fc08b1af_47 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《无锡市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a48f8f02661
原文节选
第三十三条（节选）　电梯维护保养单位未经电梯使用单位同意，不得转包、分包维护保养业务。
须事先取得同意
-/
def check_899c1a097606_33 : Rule := ⟨.prior .consent, "电梯维护保养单位未经电梯使用单位同意，", "未经电梯使用单位同意", "转包、分包维护保养业务"⟩
theorem rule_899c1a097606_33 (e : Evidence) :
    review check_899c1a097606_33 e = .conflict ↔ conflictFacts check_899c1a097606_33 e :=
  conflict_iff check_899c1a097606_33 e
example : tests check_899c1a097606_33 =
    [.conflict, .notTriggered, .conflict, .pending, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《无锡市社会医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d551a2d25be2
原文节选
第十六条（节选）　社会医疗机构不得利用义诊、医疗咨询等活动推销药品和医疗器械；
直接禁止行为
-/
def check_ae5cdf40cfd9_16 : Rule := ⟨.direct, "社会医疗机构", "", "利用义诊、医疗咨询等活动推销药品和医疗器械"⟩
theorem rule_ae5cdf40cfd9_16 (e : Evidence) :
    review check_ae5cdf40cfd9_16 e = .conflict ↔ conflictFacts check_ae5cdf40cfd9_16 e :=
  conflict_iff check_ae5cdf40cfd9_16 e
example : tests check_ae5cdf40cfd9_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《无锡市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584e6d2ec132b
原文节选
第五十五条（节选）　有关部门不得擅自将自身权责事项派交镇人民政府（街道办事处）、村（居）民委员会承担。
擅自行为限制
-/
def check_db966d46a0bc_55 : Rule := ⟨.unilateral, "有关部门", "擅自", "将自身权责事项派交镇人民政府（街道办事处）、村（居）民委员会承担"⟩
theorem rule_db966d46a0bc_55 (e : Evidence) :
    review check_db966d46a0bc_55 e = .conflict ↔ conflictFacts check_db966d46a0bc_55 e :=
  conflict_iff check_db966d46a0bc_55 e
example : tests check_db966d46a0bc_55 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《无锡市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584e6d2ec132b
原文节选
第七十一条（节选）　在社会治理工作中获取的个人信息不得用于其他用途。
直接禁止行为
-/
def check_db966d46a0bc_71 : Rule := ⟨.direct, "在社会治理工作中获取的个人信息", "", "用于其他用途"⟩
theorem rule_db966d46a0bc_71 (e : Evidence) :
    review check_db966d46a0bc_71 e = .conflict ↔ conflictFacts check_db966d46a0bc_71 e :=
  conflict_iff check_db966d46a0bc_71 e
example : tests check_db966d46a0bc_71 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《无锡市蔬菜基地条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf88ba0f65
原文节选
第十八条（节选）　不得伪造蔬菜生产记录。
直接禁止行为
-/
def check_94962c93f18d_18 : Rule := ⟨.direct, "", "", "伪造蔬菜生产记录"⟩
theorem rule_94962c93f18d_18 (e : Evidence) :
    review check_94962c93f18d_18 e = .conflict ↔ conflictFacts check_94962c93f18d_18 e :=
  conflict_iff check_94962c93f18d_18 e
example : tests check_94962c93f18d_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《无锡市蔬菜基地条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf88ba0f65
原文节选
第三十条（节选）　禁止任何单位和个人在蔬菜质量安全保护距离范围内设立危及蔬菜质量安全的项目。
直接禁止行为
-/
def check_94962c93f18d_30 : Rule := ⟨.direct, "", "", "任何单位和个人在蔬菜质量安全保护距离范围内设立危及蔬菜质量安全的项目"⟩
theorem rule_94962c93f18d_30 (e : Evidence) :
    review check_94962c93f18d_30 e = .conflict ↔ conflictFacts check_94962c93f18d_30 e :=
  conflict_iff check_94962c93f18d_30 e
example : tests check_94962c93f18d_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《无锡市蠡湖景区条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf3ae22844d4
原文节选
第十六条（节选）　禁止非经营性船舶从事或者变相从事经营活动。
直接禁止行为
-/
def check_1c39d13e45bf_16 : Rule := ⟨.direct, "", "", "非经营性船舶从事或者变相从事经营活动"⟩
theorem rule_1c39d13e45bf_16 (e : Evidence) :
    review check_1c39d13e45bf_16 e = .conflict ↔ conflictFacts check_1c39d13e45bf_16 e :=
  conflict_iff check_1c39d13e45bf_16 e
example : tests check_1c39d13e45bf_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《无锡市蠡湖景区条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf3ae22844d4
原文节选
第二十九条（节选）　禁止在蠡湖景区内非指定区域垂钓、游泳。
直接禁止行为
-/
def check_1c39d13e45bf_29 : Rule := ⟨.direct, "", "", "在蠡湖景区内非指定区域垂钓、游泳"⟩
theorem rule_1c39d13e45bf_29 (e : Evidence) :
    review check_1c39d13e45bf_29 e = .conflict ↔ conflictFacts check_1c39d13e45bf_29 e :=
  conflict_iff check_1c39d13e45bf_29 e
example : tests check_1c39d13e45bf_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《无锡市蠡湖景区条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf3ae22844d4
原文节选
第三十条（节选）　蠡湖景区水域内禁止清洗机动车辆、洗涤残留有毒有害污染物的物品、倾倒废弃物等影响和破坏水环境的行为。
直接禁止行为
-/
def check_1c39d13e45bf_30 : Rule := ⟨.direct, "蠡湖景区水域内", "", "清洗机动车辆、洗涤残留有毒有害污染物的物品、倾倒废弃物等影响和破坏水环境的行为"⟩
theorem rule_1c39d13e45bf_30 (e : Evidence) :
    review check_1c39d13e45bf_30 e = .conflict ↔ conflictFacts check_1c39d13e45bf_30 e :=
  conflict_iff check_1c39d13e45bf_30 e
example : tests check_1c39d13e45bf_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
