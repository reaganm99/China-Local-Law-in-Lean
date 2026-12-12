import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《河南省烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e1d61019b67e8821b2408
原文节选
第三十一条（节选）　抽取样品、鉴别检验等费用不得向当事人收取。
直接禁止行为
-/
def check_c80d7d012819_31 : Rule := ⟨.direct, "抽取样品、鉴别检验等费用", "", "向当事人收取"⟩
theorem rule_c80d7d012819_31 (e : Evidence) :
    review check_c80d7d012819_31 e = .conflict ↔ conflictFacts check_c80d7d012819_31 e :=
  conflict_iff check_c80d7d012819_31 e
example : tests check_c80d7d012819_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194024608a42082
原文节选
第十七条（节选）　禁止个人从事燃气经营活动。
直接禁止行为
-/
def check_1132a22bf4fd_17 : Rule := ⟨.direct, "", "", "个人从事燃气经营活动"⟩
theorem rule_1132a22bf4fd_17 (e : Evidence) :
    review check_1132a22bf4fd_17 e = .conflict ↔ conflictFacts check_1132a22bf4fd_17 e :=
  conflict_iff check_1132a22bf4fd_17 e
example : tests check_1132a22bf4fd_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736bdd366c0031
原文节选
第十六条（节选）　城市市区公共场所、工作场所的室内区域和公共交通工具内禁止吸烟（含电子烟）。
直接禁止行为
-/
def check_7c426a115fcb_16 : Rule := ⟨.direct, "城市市区公共场所、工作场所的室内区域和公共交通工具内", "", "吸烟（含电子烟）"⟩
theorem rule_7c426a115fcb_16 (e : Evidence) :
    review check_7c426a115fcb_16 e = .conflict ↔ conflictFacts check_7c426a115fcb_16 e :=
  conflict_iff check_7c426a115fcb_16 e
example : tests check_7c426a115fcb_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f490f017b3356cd8c0612
原文节选
第五十八条（节选）　物业服务企业不得向业主收取手续费等额外费用。
直接禁止行为
-/
def check_f97e84ca3def_58 : Rule := ⟨.direct, "物业服务企业", "", "向业主收取手续费等额外费用"⟩
theorem rule_f97e84ca3def_58 (e : Evidence) :
    review check_f97e84ca3def_58 e = .conflict ↔ conflictFacts check_f97e84ca3def_58 e :=
  conflict_iff check_f97e84ca3def_58 e
example : tests check_f97e84ca3def_58 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省献血条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d993323e518e0
原文节选
第二十六条（节选）　禁止非法组织他人出卖血液。
直接禁止行为
-/
def check_0b11df94ac09_26 : Rule := ⟨.direct, "", "", "非法组织他人出卖血液"⟩
theorem rule_0b11df94ac09_26 (e : Evidence) :
    review check_0b11df94ac09_26 e = .conflict ↔ conflictFacts check_0b11df94ac09_26 e :=
  conflict_iff check_0b11df94ac09_26 e
example : tests check_0b11df94ac09_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省畜牧条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192acdaa0677fea
原文节选
第二十七条（节选）　不得超范围、超剂量使用兽药、饲料添加剂。
直接禁止行为
-/
def check_f4d2cdaac189_27 : Rule := ⟨.direct, "", "", "超范围、超剂量使用兽药、饲料添加剂"⟩
theorem rule_f4d2cdaac189_27 (e : Evidence) :
    review check_f4d2cdaac189_27 e = .conflict ↔ conflictFacts check_f4d2cdaac189_27 e :=
  conflict_iff check_f4d2cdaac189_27 e
example : tests check_f4d2cdaac189_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省畜牧条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192acdaa0677fea
原文节选
第二十八条（节选）　禁止伪造、变造或者重复使用畜禽标识。
直接禁止行为
-/
def check_f4d2cdaac189_28 : Rule := ⟨.direct, "", "", "伪造、变造或者重复使用畜禽标识"⟩
theorem rule_f4d2cdaac189_28 (e : Evidence) :
    review check_f4d2cdaac189_28 e = .conflict ↔ conflictFacts check_f4d2cdaac189_28 e :=
  conflict_iff check_f4d2cdaac189_28 e
example : tests check_f4d2cdaac189_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省畜牧条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192acdaa0677fea
原文节选
第三十二条（节选）　禁止买卖、加工、随意弃置病死畜禽和病害畜禽产品。
直接禁止行为
-/
def check_f4d2cdaac189_32 : Rule := ⟨.direct, "", "", "买卖、加工、随意弃置病死畜禽和病害畜禽产品"⟩
theorem rule_f4d2cdaac189_32 (e : Evidence) :
    review check_f4d2cdaac189_32 e = .conflict ↔ conflictFacts check_f4d2cdaac189_32 e :=
  conflict_iff check_f4d2cdaac189_32 e
example : tests check_f4d2cdaac189_32 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省盐业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03c5ad8c1ec5
原文节选
第八条（节选）　严禁任何单位和个人非法侵占、破坏盐资源。
直接禁止行为
-/
def check_8dffd0848354_8 : Rule := ⟨.direct, "", "", "任何单位和个人非法侵占、破坏盐资源"⟩
theorem rule_8dffd0848354_8 (e : Evidence) :
    review check_8dffd0848354_8 e = .conflict ↔ conflictFacts check_8dffd0848354_8 e :=
  conflict_iff check_8dffd0848354_8 e
example : tests check_8dffd0848354_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省盐业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03c5ad8c1ec5
原文节选
第十条（节选）　严禁无证生产食盐。
直接禁止行为
-/
def check_8dffd0848354_10 : Rule := ⟨.direct, "", "", "无证生产食盐"⟩
theorem rule_8dffd0848354_10 (e : Evidence) :
    review check_8dffd0848354_10 e = .conflict ↔ conflictFacts check_8dffd0848354_10 e :=
  conflict_iff check_8dffd0848354_10 e
example : tests check_8dffd0848354_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省盐业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03c5ad8c1ec5
原文节选
第二十一条（节选）　禁止伪造、涂改、出借、转让、重复使用和买卖准运证。
直接禁止行为
-/
def check_8dffd0848354_21 : Rule := ⟨.direct, "", "", "伪造、涂改、出借、转让、重复使用和买卖准运证"⟩
theorem rule_8dffd0848354_21 (e : Evidence) :
    review check_8dffd0848354_21 e = .conflict ↔ conflictFacts check_8dffd0848354_21 e :=
  conflict_iff check_8dffd0848354_21 e
example : tests check_8dffd0848354_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省盐业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03c5ad8c1ec5
原文节选
第二十三条（节选）　严禁无证经营食盐零售业务。
直接禁止行为
-/
def check_8dffd0848354_23 : Rule := ⟨.direct, "", "", "无证经营食盐零售业务"⟩
theorem rule_8dffd0848354_23 (e : Evidence) :
    review check_8dffd0848354_23 e = .conflict ↔ conflictFacts check_8dffd0848354_23 e :=
  conflict_iff check_8dffd0848354_23 e
example : tests check_8dffd0848354_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c89826c17b46
原文节选
第四十六条（节选）　任何单位和个人不得记录、采集、归集、披露、使用信用主体与国家和社会公共利益无关的个人隐私信息；
直接禁止行为
-/
def check_d26d6050f7b1_46 : Rule := ⟨.direct, "任何单位和个人", "", "记录、采集、归集、披露、使用信用主体与国家和社会公共利益无关的个人隐私信息"⟩
theorem rule_d26d6050f7b1_46 (e : Evidence) :
    review check_d26d6050f7b1_46 e = .conflict ↔ conflictFacts check_d26d6050f7b1_46 e :=
  conflict_iff check_d26d6050f7b1_46 e
example : tests check_d26d6050f7b1_46 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省禁止和限制不可降解一次性塑料制品规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040e0e7157f18
原文节选
第九条（节选）　农用薄膜销售者不得采购和销售未达到强制性国家标准的农用薄膜。
直接禁止行为
-/
def check_ac3f254e8c13_9 : Rule := ⟨.direct, "农用薄膜销售者", "", "采购和销售未达到强制性国家标准的农用薄膜"⟩
theorem rule_ac3f254e8c13_9 (e : Evidence) :
    review check_ac3f254e8c13_9 e = .conflict ↔ conflictFacts check_ac3f254e8c13_9 e :=
  conflict_iff check_ac3f254e8c13_9 e
example : tests check_ac3f254e8c13_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省禁止赌博条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f03c51c414ab0
原文节选
第七条（节选）　有关行政主管部门对带有赌博性质的场所和经营活动，不得颁发有关证照。
直接禁止行为
-/
def check_0c0869e07a9b_7 : Rule := ⟨.direct, "有关行政主管部门对带有赌博性质的场所和经营活动，", "", "颁发有关证照"⟩
theorem rule_0c0869e07a9b_7 (e : Evidence) :
    review check_0c0869e07a9b_7 e = .conflict ↔ conflictFacts check_0c0869e07a9b_7 e :=
  conflict_iff check_0c0869e07a9b_7 e
example : tests check_0c0869e07a9b_7 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d66f20c27
原文节选
第四十四条（节选）　回收的资金纳入基金，不得挪作他用。
直接禁止行为
-/
def check_5f8c0b41b568_44 : Rule := ⟨.direct, "回收的资金纳入基金，", "", "挪作他用"⟩
theorem rule_5f8c0b41b568_44 (e : Evidence) :
    review check_5f8c0b41b568_44 e = .conflict ↔ conflictFacts check_5f8c0b41b568_44 e :=
  conflict_iff check_5f8c0b41b568_44 e
example : tests check_5f8c0b41b568_44 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70165d0eed8020053
原文节选
第十八条（节选）　子女或者其他亲属不得干涉老年人离婚、再婚以及婚后的生活。
直接禁止行为
-/
def check_74d5716a033c_18 : Rule := ⟨.direct, "子女或者其他亲属", "", "干涉老年人离婚、再婚以及婚后的生活"⟩
theorem rule_74d5716a033c_18 (e : Evidence) :
    review check_74d5716a033c_18 e = .conflict ↔ conflictFacts check_74d5716a033c_18 e :=
  conflict_iff check_74d5716a033c_18 e
example : tests check_74d5716a033c_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70165d0eed8020053
原文节选
第三十七条（节选）　公共养老服务设施未经县级以上人民政府批准，不得改变用途或者拆除；
须事先取得批准
-/
def check_74d5716a033c_37 : Rule := ⟨.prior .approval, "公共养老服务设施未经县级以上人民政府批准，", "未经县级以上人民政府批准", "改变用途或者拆除"⟩
theorem rule_74d5716a033c_37 (e : Evidence) :
    review check_74d5716a033c_37 e = .conflict ↔ conflictFacts check_74d5716a033c_37 e :=
  conflict_iff check_74d5716a033c_37 e
example : tests check_74d5716a033c_37 =
    [.conflict, .notTriggered, .conflict, .pending, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975dc5a4e9016c
原文节选
第三十九条（节选）　用人单位不得设置妨碍职业学校毕业生平等就业、公平竞争的报考、录用、聘用条件。
直接禁止行为
-/
def check_c0c90a627d25_39 : Rule := ⟨.direct, "用人单位", "", "设置妨碍职业学校毕业生平等就业、公平竞争的报考、录用、聘用条件"⟩
theorem rule_c0c90a627d25_39 (e : Evidence) :
    review check_c0c90a627d25_39 e = .conflict ↔ conflictFacts check_c0c90a627d25_39 e :=
  conflict_iff check_c0c90a627d25_39 e
example : tests check_c0c90a627d25_39 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省职业病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d0a177c81
原文节选
第十条（节选）　不得安排有职业禁忌症者从事所禁忌的作业。
直接禁止行为
-/
def check_4b98b7353f48_10 : Rule := ⟨.direct, "", "", "安排有职业禁忌症者从事所禁忌的作业"⟩
theorem rule_4b98b7353f48_10 (e : Evidence) :
    review check_4b98b7353f48_10 e = .conflict ↔ conflictFacts check_4b98b7353f48_10 e :=
  conflict_iff check_4b98b7353f48_10 e
example : tests check_4b98b7353f48_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fe4cb7368
原文节选
第十四条（节选）　禁止使用国家明令淘汰的用能设备、生产工艺。
直接禁止行为
-/
def check_2c3736ee30c7_14 : Rule := ⟨.direct, "", "", "使用国家明令淘汰的用能设备、生产工艺"⟩
theorem rule_2c3736ee30c7_14 (e : Evidence) :
    review check_2c3736ee30c7_14 e = .conflict ↔ conflictFacts check_2c3736ee30c7_14 e :=
  conflict_iff check_2c3736ee30c7_14 e
example : tests check_2c3736ee30c7_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fe4cb7368
原文节选
第三十五条（节选）　禁止伪造、冒用节能产品认证标志。
直接禁止行为
-/
def check_2c3736ee30c7_35 : Rule := ⟨.direct, "", "", "伪造、冒用节能产品认证标志"⟩
theorem rule_2c3736ee30c7_35 (e : Evidence) :
    review check_2c3736ee30c7_35 e = .conflict ↔ conflictFacts check_2c3736ee30c7_35 e :=
  conflict_iff check_2c3736ee30c7_35 e
example : tests check_2c3736ee30c7_35 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c67e490748
原文节选
第十条（节选）　行政执法机关及其行政执法人员依法行使行政执法权受法律保护，任何单位和个人不得干预、拒绝或者阻碍。
直接禁止行为
-/
def check_65b80b004d44_10 : Rule := ⟨.direct, "行政执法机关及其行政执法人员依法行使行政执法权受法律保护，任何单位和个人", "", "干预、拒绝或者阻碍"⟩
theorem rule_65b80b004d44_10 (e : Evidence) :
    review check_65b80b004d44_10 e = .conflict ↔ conflictFacts check_65b80b004d44_10 e :=
  conflict_iff check_65b80b004d44_10 e
example : tests check_65b80b004d44_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省街道人大工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195c741f8da3282
原文节选
第六条（节选）　人大街道工委组成人员一般不得担任国家行政机关、监察机关、审判机关和检察机关的职务。
直接禁止行为
-/
def check_b24ce65ddeb5_6 : Rule := ⟨.direct, "人大街道工委组成人员一般", "", "担任国家行政机关、监察机关、审判机关和检察机关的职务"⟩
theorem rule_b24ce65ddeb5_6 (e : Evidence) :
    review check_b24ce65ddeb5_6 e = .conflict ↔ conflictFacts check_b24ce65ddeb5_6 e :=
  conflict_iff check_b24ce65ddeb5_6 e
example : tests check_b24ce65ddeb5_6 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df35d91e10
原文节选
第九条（节选）　公安机关交通管理部门聘用的协助维护道路交通秩序的人员，不得行使交通警察的行政执法权。
直接禁止行为
-/
def check_3964195a0ce9_9 : Rule := ⟨.direct, "公安机关交通管理部门聘用的协助维护道路交通秩序的人员，", "", "行使交通警察的行政执法权"⟩
theorem rule_3964195a0ce9_9 (e : Evidence) :
    review check_3964195a0ce9_9 e = .conflict ↔ conflictFacts check_3964195a0ce9_9 e :=
  conflict_iff check_3964195a0ce9_9 e
example : tests check_3964195a0ce9_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df35d91e10
原文节选
第十七条（节选）　投入使用的停车场不得擅自停止使用或者改作他用。
擅自行为限制
-/
def check_3964195a0ce9_17 : Rule := ⟨.unilateral, "投入使用的停车场", "擅自", "停止使用或者改作他用"⟩
theorem rule_3964195a0ce9_17 (e : Evidence) :
    review check_3964195a0ce9_17 e = .conflict ↔ conflictFacts check_3964195a0ce9_17 e :=
  conflict_iff check_3964195a0ce9_17 e
example : tests check_3964195a0ce9_17 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df35d91e10
原文节选
第十八条（节选）　其他单位和个人不得设置、占用、撤销道路停车泊位。
直接禁止行为
-/
def check_3964195a0ce9_18 : Rule := ⟨.direct, "其他单位和个人", "", "设置、占用、撤销道路停车泊位"⟩
theorem rule_3964195a0ce9_18 (e : Evidence) :
    review check_3964195a0ce9_18 e = .conflict ↔ conflictFacts check_3964195a0ce9_18 e :=
  conflict_iff check_3964195a0ce9_18 e
example : tests check_3964195a0ce9_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b67eb1e2e25e5
原文节选
第二十三条（节选）　经营快递业务的企业不得委托未依法取得快递业务经营许可的企业或者个人经营快递业务。
直接禁止行为
-/
def check_4bce119aadf3_23 : Rule := ⟨.direct, "经营快递业务的企业", "", "委托未依法取得快递业务经营许可的企业或者个人经营快递业务"⟩
theorem rule_4bce119aadf3_23 (e : Evidence) :
    review check_4bce119aadf3_23 e = .conflict ↔ conflictFacts check_4bce119aadf3_23 e :=
  conflict_iff check_4bce119aadf3_23 e
example : tests check_4bce119aadf3_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b67eb1e2e25e5
原文节选
第三十六条（节选）　邮政企业、快递企业及其从业人员不得出售、泄露或者非法提供邮政服务、快递服务过程中知悉的用户信息。
直接禁止行为
-/
def check_4bce119aadf3_36 : Rule := ⟨.direct, "邮政企业、快递企业及其从业人员", "", "出售、泄露或者非法提供邮政服务、快递服务过程中知悉的用户信息"⟩
theorem rule_4bce119aadf3_36 (e : Evidence) :
    review check_4bce119aadf3_36 e = .conflict ↔ conflictFacts check_4bce119aadf3_36 e :=
  conflict_iff check_4bce119aadf3_36 e
example : tests check_4bce119aadf3_36 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省野生植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040df17a47f02
原文节选
第六条（节选）　禁止破坏、毁损野生植物及其生长环境。
直接禁止行为
-/
def check_172c9066cf00_6 : Rule := ⟨.direct, "", "", "破坏、毁损野生植物及其生长环境"⟩
theorem rule_172c9066cf00_6 (e : Evidence) :
    review check_172c9066cf00_6 e = .conflict ↔ conflictFacts check_172c9066cf00_6 e :=
  conflict_iff check_172c9066cf00_6 e
example : tests check_172c9066cf00_6 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省野生植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040df17a47f02
原文节选
第十一条（节选）　禁止采集国家一级保护野生植物。
直接禁止行为
-/
def check_172c9066cf00_11 : Rule := ⟨.direct, "", "", "采集国家一级保护野生植物"⟩
theorem rule_172c9066cf00_11 (e : Evidence) :
    review check_172c9066cf00_11 e = .conflict ↔ conflictFacts check_172c9066cf00_11 e :=
  conflict_iff check_172c9066cf00_11 e
example : tests check_172c9066cf00_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省野生植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040df17a47f02
原文节选
第十三条（节选）　严禁超采和采用灭绝性的方法进行采集。
直接禁止行为
-/
def check_172c9066cf00_13 : Rule := ⟨.direct, "", "", "超采和采用灭绝性的方法进行采集"⟩
theorem rule_172c9066cf00_13 (e : Evidence) :
    review check_172c9066cf00_13 e = .conflict ↔ conflictFacts check_172c9066cf00_13 e :=
  conflict_iff check_172c9066cf00_13 e
example : tests check_172c9066cf00_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省野生植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040df17a47f02
原文节选
第十四条（节选）　禁止出售、收购国家一级保护野生植物。
直接禁止行为
-/
def check_172c9066cf00_14 : Rule := ⟨.direct, "", "", "出售、收购国家一级保护野生植物"⟩
theorem rule_172c9066cf00_14 (e : Evidence) :
    review check_172c9066cf00_14 e = .conflict ↔ conflictFacts check_172c9066cf00_14 e :=
  conflict_iff check_172c9066cf00_14 e
example : tests check_172c9066cf00_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省野生植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040df17a47f02
原文节选
第十八条（节选）　禁止外国人在本省行政区域内采集或者收购省重点保护野生植物及其种质资源。
直接禁止行为
-/
def check_172c9066cf00_18 : Rule := ⟨.direct, "", "", "外国人在本省行政区域内采集或者收购省重点保护野生植物及其种质资源"⟩
theorem rule_172c9066cf00_18 (e : Evidence) :
    review check_172c9066cf00_18 e = .conflict ↔ conflictFacts check_172c9066cf00_18 e :=
  conflict_iff check_172c9066cf00_18 e
example : tests check_172c9066cf00_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省露天矿山综合治理和生态修复条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187c5efc4a013f4
原文节选
第二十一条（节选）　严禁借生态修复、地质灾害防治、消除安全隐患等名义非法采矿。
直接禁止行为
-/
def check_b8bf1e4c36dc_21 : Rule := ⟨.direct, "", "", "借生态修复、地质灾害防治、消除安全隐患等名义非法采矿"⟩
theorem rule_b8bf1e4c36dc_21 (e : Evidence) :
    review check_b8bf1e4c36dc_21 e = .conflict ↔ conflictFacts check_b8bf1e4c36dc_21 e :=
  conflict_iff check_b8bf1e4c36dc_21 e
example : tests check_b8bf1e4c36dc_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省露天矿山综合治理和生态修复条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187c5efc4a013f4
原文节选
第二十二条（节选）　露天矿山生态修复不得对矿区以及周边生态环境造成新的破坏。
直接禁止行为
-/
def check_b8bf1e4c36dc_22 : Rule := ⟨.direct, "露天矿山生态修复", "", "对矿区以及周边生态环境造成新的破坏"⟩
theorem rule_b8bf1e4c36dc_22 (e : Evidence) :
    review check_b8bf1e4c36dc_22 e = .conflict ↔ conflictFacts check_b8bf1e4c36dc_22 e :=
  conflict_iff check_b8bf1e4c36dc_22 e
example : tests check_b8bf1e4c36dc_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec00542bb2
原文节选
第三十九条（节选）　禁止以歪曲、贬损等方式使用非物质文化遗产。
直接禁止行为
-/
def check_29e69fa4323d_39 : Rule := ⟨.direct, "", "", "以歪曲、贬损等方式使用非物质文化遗产"⟩
theorem rule_29e69fa4323d_39 (e : Evidence) :
    review check_29e69fa4323d_39 e = .conflict ↔ conflictFacts check_29e69fa4323d_39 e :=
  conflict_iff check_29e69fa4323d_39 e
example : tests check_29e69fa4323d_39 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省革命文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b408344986f31
原文节选
第二十八条（节选）　禁止国有文物收藏单位将馆藏革命文物赠与、出租或者出售给其他单位、个人。
直接禁止行为
-/
def check_79fafb9e3bc0_28 : Rule := ⟨.direct, "", "", "国有文物收藏单位将馆藏革命文物赠与、出租或者出售给其他单位、个人"⟩
theorem rule_79fafb9e3bc0_28 (e : Evidence) :
    review check_79fafb9e3bc0_28 e = .conflict ↔ conflictFacts check_79fafb9e3bc0_28 e :=
  conflict_iff check_79fafb9e3bc0_28 e
example : tests check_79fafb9e3bc0_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省食品小作坊、小经营店和小摊点管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128303b1873c4
原文节选
第十五条（节选）　禁止小作坊、小经营店和小摊点生产销售腐败变质、油脂酸败、霉变生虫、掺假掺杂、超过保质期或者被包装材料、容器、运输工具等污染的食品。
直接禁止行为
-/
def check_a3d89c95c867_15 : Rule := ⟨.direct, "", "", "小作坊、小经营店和小摊点生产销售腐败变质、油脂酸败、霉变生虫、掺假掺杂、超过保质期或者被包装材料、容器、运输工具等污染的食品"⟩
theorem rule_a3d89c95c867_15 (e : Evidence) :
    review check_a3d89c95c867_15 e = .conflict ↔ conflictFacts check_a3d89c95c867_15 e :=
  conflict_iff check_a3d89c95c867_15 e
example : tests check_a3d89c95c867_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省高标准粮田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4d53b23dc
原文节选
第二十八条（节选）　高标准粮田一经确定，不得擅自改变用途。
擅自行为限制
-/
def check_5a858afb2679_28 : Rule := ⟨.unilateral, "高标准粮田一经确定，", "擅自", "改变用途"⟩
theorem rule_5a858afb2679_28 (e : Evidence) :
    review check_5a858afb2679_28 e = .conflict ↔ conflictFacts check_5a858afb2679_28 e :=
  conflict_iff check_5a858afb2679_28 e
example : tests check_5a858afb2679_28 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187c5c8a103124d
原文节选
第二十四条（节选）　行人、非机动车、拖拉机、轮式专用机械车、履带车、铰接式客车、全挂拖斗车、摩托车、三轮机动车、悬挂试车号牌和教练车号牌的车辆以及设计最高时速低于七十公里的机动车，不得进入高速公路。
直接禁止行为
-/
def check_36a9e4726305_24 : Rule := ⟨.direct, "行人、非机动车、拖拉机、轮式专用机械车、履带车、铰接式客车、全挂拖斗车、摩托车、三轮机动车、悬挂试车号牌和教练车号牌的车辆以及设计最高时速低于七十公里的机动车，", "", "进入高速公路"⟩
theorem rule_36a9e4726305_24 (e : Evidence) :
    review check_36a9e4726305_24 e = .conflict ↔ conflictFacts check_36a9e4726305_24 e :=
  conflict_iff check_36a9e4726305_24 e
example : tests check_36a9e4726305_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省黄河工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194ddeb137c0359
原文节选
第十六条（节选）　禁止擅自在黄河河道内修建阻水、挑水工程。
擅自行为限制
-/
def check_c05832e41427_16 : Rule := ⟨.unilateral, "", "擅自", "在黄河河道内修建阻水、挑水工程"⟩
theorem rule_c05832e41427_16 (e : Evidence) :
    review check_c05832e41427_16 e = .conflict ↔ conflictFacts check_c05832e41427_16 e :=
  conflict_iff check_c05832e41427_16 e
example : tests check_c05832e41427_16 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省黄河工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194ddeb137c0359
原文节选
第二十九条（节选）　禁止乱砍滥伐黄河工程管理范围内的树木。
直接禁止行为
-/
def check_c05832e41427_29 : Rule := ⟨.direct, "", "", "乱砍滥伐黄河工程管理范围内的树木"⟩
theorem rule_c05832e41427_29 (e : Evidence) :
    review check_c05832e41427_29 e = .conflict ↔ conflictFacts check_c05832e41427_29 e :=
  conflict_iff check_c05832e41427_29 e
example : tests check_c05832e41427_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省黄河工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194ddeb137c0359
原文节选
第三十一条（节选）　禁止破坏、损毁黄河工程的通讯线路、水文监测、测量等工程设施及黄河工程上的备防石和抢险料物。
直接禁止行为
-/
def check_c05832e41427_31 : Rule := ⟨.direct, "", "", "破坏、损毁黄河工程的通讯线路、水文监测、测量等工程设施及黄河工程上的备防石和抢险料物"⟩
theorem rule_c05832e41427_31 (e : Evidence) :
    review check_c05832e41427_31 e = .conflict ↔ conflictFacts check_c05832e41427_31 e :=
  conflict_iff check_c05832e41427_31 e
example : tests check_c05832e41427_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省黄河河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187c5f564a614e8
原文节选
第三十六条（节选）　禁止在黄河主河槽内、控导、护滩工程护坝地和堤防工程安全保护区内建设开发项目。
直接禁止行为
-/
def check_af5bc69ebd3e_36 : Rule := ⟨.direct, "", "", "在黄河主河槽内、控导、护滩工程护坝地和堤防工程安全保护区内建设开发项目"⟩
theorem rule_af5bc69ebd3e_36 (e : Evidence) :
    review check_af5bc69ebd3e_36 e = .conflict ↔ conflictFacts check_af5bc69ebd3e_36 e :=
  conflict_iff check_af5bc69ebd3e_36 e
example : tests check_af5bc69ebd3e_36 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省黄河河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187c5f564a614e8
原文节选
第三十八条（节选）　黄河历史上留下的旧堤、旧坝、原有工程设施等，禁止擅自填堵、占用或者拆毁。
擅自行为限制
-/
def check_af5bc69ebd3e_38 : Rule := ⟨.unilateral, "黄河历史上留下的旧堤、旧坝、原有工程设施等，", "擅自", "填堵、占用或者拆毁"⟩
theorem rule_af5bc69ebd3e_38 (e : Evidence) :
    review check_af5bc69ebd3e_38 e = .conflict ↔ conflictFacts check_af5bc69ebd3e_38 e :=
  conflict_iff check_af5bc69ebd3e_38 e
example : tests check_af5bc69ebd3e_38 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省黄河河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187c5f564a614e8
原文节选
第四十条（节选）　护堤、护岸、护坝林木由黄河河道主管机关组织营造和管理，其他任何单位和个人不得侵占、砍伐或者破坏。
直接禁止行为
-/
def check_af5bc69ebd3e_40 : Rule := ⟨.direct, "护堤、护岸、护坝林木由黄河河道主管机关组织营造和管理，其他任何单位和个人", "", "侵占、砍伐或者破坏"⟩
theorem rule_af5bc69ebd3e_40 (e : Evidence) :
    review check_af5bc69ebd3e_40 e = .conflict ↔ conflictFacts check_af5bc69ebd3e_40 e :=
  conflict_iff check_af5bc69ebd3e_40 e
example : tests check_af5bc69ebd3e_40 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省黄河河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187c5f564a614e8
原文节选
第四十二条（节选）　禁止在黄河河道禁采区和禁采期从事采砂活动。
直接禁止行为
-/
def check_af5bc69ebd3e_42 : Rule := ⟨.direct, "", "", "在黄河河道禁采区和禁采期从事采砂活动"⟩
theorem rule_af5bc69ebd3e_42 (e : Evidence) :
    review check_af5bc69ebd3e_42 e = .conflict ↔ conflictFacts check_af5bc69ebd3e_42 e :=
  conflict_iff check_af5bc69ebd3e_42 e
example : tests check_af5bc69ebd3e_42 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省黄河河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187c5f564a614e8
原文节选
第四十四条（节选）　禁止损毁堤防、控导、护岸、闸坝等水工程建筑物和防汛设施、通信设施、水文监测和测量设施、河岸地质监测设施以及照明设施等。
直接禁止行为
-/
def check_af5bc69ebd3e_44 : Rule := ⟨.direct, "", "", "损毁堤防、控导、护岸、闸坝等水工程建筑物和防汛设施、通信设施、水文监测和测量设施、河岸地质监测设施以及照明设施等"⟩
theorem rule_af5bc69ebd3e_44 (e : Evidence) :
    review check_af5bc69ebd3e_44 e = .conflict ↔ conflictFacts check_af5bc69ebd3e_44 e :=
  conflict_iff check_af5bc69ebd3e_44 e
example : tests check_af5bc69ebd3e_44 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省黄河防汛条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019405f7e3251c18
原文节选
第三十一条（节选）　在黄河伏秋汛期，不得架设新的浮桥。
直接禁止行为
-/
def check_ae42efeacc0d_31 : Rule := ⟨.direct, "在黄河伏秋汛期，", "", "架设新的浮桥"⟩
theorem rule_ae42efeacc0d_31 (e : Evidence) :
    review check_ae42efeacc0d_31 e = .conflict ↔ conflictFacts check_ae42efeacc0d_31 e :=
  conflict_iff check_ae42efeacc0d_31 e
example : tests check_ae42efeacc0d_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南省黄河防汛条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019405f7e3251c18
原文节选
第三十八条（节选）　依法启用滞洪区，任何单位和个人不得阻拦、拖延；
直接禁止行为
-/
def check_ae42efeacc0d_38 : Rule := ⟨.direct, "依法启用滞洪区，任何单位和个人", "", "阻拦、拖延"⟩
theorem rule_ae42efeacc0d_38 (e : Evidence) :
    review check_ae42efeacc0d_38 e = .conflict ↔ conflictFacts check_ae42efeacc0d_38 e :=
  conflict_iff check_ae42efeacc0d_38 e
example : tests check_ae42efeacc0d_38 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
