import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《广西壮族自治区乡村规划建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c13af11f2dcb
原文节选
第二十条（节选）　经依法批准的乡村规划不得随意修改；
直接禁止行为
-/
def check_0506156c8070_20 : Rule := ⟨.direct, "经依法批准的乡村规划", "", "随意修改"⟩
theorem rule_0506156c8070_20 (e : Evidence) :
    review check_0506156c8070_20 e = .conflict ↔ conflictFacts check_0506156c8070_20 e :=
  conflict_iff check_0506156c8070_20 e
example : tests check_0506156c8070_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广西壮族自治区体育场地管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283edcae7e56
原文节选
第十四条（节选）　禁止任何单位和个人破坏或者非法侵占体育场地及其设施。
直接禁止行为
-/
def check_ad8573023733_14 : Rule := ⟨.direct, "", "", "任何单位和个人破坏或者非法侵占体育场地及其设施"⟩
theorem rule_ad8573023733_14 (e : Evidence) :
    review check_ad8573023733_14 e = .conflict ↔ conflictFacts check_ad8573023733_14 e :=
  conflict_iff check_ad8573023733_14 e
example : tests check_ad8573023733_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广西壮族自治区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552f4c10d6752
原文节选
第三十二条（节选）　禁止利用养老机构的场所、设施、设备开展与养老服务无关的活动。
直接禁止行为
-/
def check_9d2660b36a4d_32 : Rule := ⟨.direct, "", "", "利用养老机构的场所、设施、设备开展与养老服务无关的活动"⟩
theorem rule_9d2660b36a4d_32 (e : Evidence) :
    review check_9d2660b36a4d_32 e = .conflict ↔ conflictFacts check_9d2660b36a4d_32 e :=
  conflict_iff check_9d2660b36a4d_32 e
example : tests check_9d2660b36a4d_32 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广西壮族自治区农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e2674e2ab5
原文节选
第三十条（节选）　申请人在6个月内不得申请农业机械登记或者驾驶操作证件。
直接禁止行为
-/
def check_db16ac8789e5_30 : Rule := ⟨.direct, "申请人在6个月内", "", "申请农业机械登记或者驾驶操作证件"⟩
theorem rule_db16ac8789e5_30 (e : Evidence) :
    review check_db16ac8789e5_30 e = .conflict ↔ conflictFacts check_db16ac8789e5_30 e :=
  conflict_iff check_db16ac8789e5_30 e
example : tests check_db16ac8789e5_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广西壮族自治区农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d479d0c0b
原文节选
第九条（节选）　集体资产受法律保护，禁止任何组织和个人侵占、哄抢、私分、破坏、平调或者非法查封、扣押、冻结、没收。
直接禁止行为
-/
def check_7fdd8cbc6f7a_9 : Rule := ⟨.direct, "集体资产受法律保护，", "", "任何组织和个人侵占、哄抢、私分、破坏、平调或者非法查封、扣押、冻结、没收"⟩
theorem rule_7fdd8cbc6f7a_9 (e : Evidence) :
    review check_7fdd8cbc6f7a_9 e = .conflict ↔ conflictFacts check_7fdd8cbc6f7a_9 e :=
  conflict_iff check_7fdd8cbc6f7a_9 e
example : tests check_7fdd8cbc6f7a_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国公路法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef5a3dc103372
原文节选
第十六条（节选）　禁止将公路渡口码头作为横水渡、圩渡或者其他用途码头。
直接禁止行为
-/
def check_88f858509487_16 : Rule := ⟨.direct, "", "", "将公路渡口码头作为横水渡、圩渡或者其他用途码头"⟩
theorem rule_88f858509487_16 (e : Evidence) :
    review check_88f858509487_16 e = .conflict ↔ conflictFacts check_88f858509487_16 e :=
  conflict_iff check_88f858509487_16 e
example : tests check_88f858509487_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国公路法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef5a3dc103372
原文节选
第十七条（节选）　禁止不符合国家有关客、货运输装载技术规范的车辆进入高速公路。
直接禁止行为
-/
def check_88f858509487_17 : Rule := ⟨.direct, "", "", "不符合国家有关客、货运输装载技术规范的车辆进入高速公路"⟩
theorem rule_88f858509487_17 (e : Evidence) :
    review check_88f858509487_17 e = .conflict ↔ conflictFacts check_88f858509487_17 e :=
  conflict_iff check_88f858509487_17 e
example : tests check_88f858509487_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284177bd00f5
原文节选
第二十条（节选）　禁止投标人与招标人、投标人与投标人之间相互串通投标。
直接禁止行为
-/
def check_a840c81e489b_20 : Rule := ⟨.direct, "", "", "投标人与招标人、投标人与投标人之间相互串通投标"⟩
theorem rule_a840c81e489b_20 (e : Evidence) :
    review check_a840c81e489b_20 e = .conflict ↔ conflictFacts check_a840c81e489b_20 e :=
  conflict_iff check_a840c81e489b_20 e
example : tests check_a840c81e489b_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2181731e6
原文节选
第二十八条（节选）　任何部门、单位或者个人不得有强制教师捐资以及其他侵犯教师合法收入的行为。
直接禁止行为
-/
def check_dc5ccb12a94a_28 : Rule := ⟨.direct, "任何部门、单位或者个人", "", "有强制教师捐资以及其他侵犯教师合法收入的行为"⟩
theorem rule_dc5ccb12a94a_28 (e : Evidence) :
    review check_dc5ccb12a94a_28 e = .conflict ↔ conflictFacts check_dc5ccb12a94a_28 e :=
  conflict_iff check_dc5ccb12a94a_28 e
example : tests check_dc5ccb12a94a_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广西壮族自治区巴马盘阳河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7cb5516c3
原文节选
第二十九条（节选）　禁止在巴马盘阳河流域生产、销售或者在经营中使用一次性发泡餐盒、不可降解塑料袋等物品。
直接禁止行为
-/
def check_43f787d9297f_29 : Rule := ⟨.direct, "", "", "在巴马盘阳河流域生产、销售或者在经营中使用一次性发泡餐盒、不可降解塑料袋等物品"⟩
theorem rule_43f787d9297f_29 (e : Evidence) :
    review check_43f787d9297f_29 e = .conflict ↔ conflictFacts check_43f787d9297f_29 e :=
  conflict_iff check_43f787d9297f_29 e
example : tests check_43f787d9297f_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广西壮族自治区巴马盘阳河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7cb5516c3
原文节选
第三十二条（节选）　禁止在重点保护区域内河流的水体从事网箱养殖或者可能造成水体污染的其他养殖；
直接禁止行为
-/
def check_43f787d9297f_32 : Rule := ⟨.direct, "", "", "在重点保护区域内河流的水体从事网箱养殖或者可能造成水体污染的其他养殖"⟩
theorem rule_43f787d9297f_32 (e : Evidence) :
    review check_43f787d9297f_32 e = .conflict ↔ conflictFacts check_43f787d9297f_32 e :=
  conflict_iff check_43f787d9297f_32 e
example : tests check_43f787d9297f_32 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广西壮族自治区水文条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074ce81438fd
原文节选
第三十三条（节选）　禁止在水文监测环境保护范围的水域内从事养殖等影响水文监测的活动。
直接禁止行为
-/
def check_11b53b821def_33 : Rule := ⟨.direct, "", "", "在水文监测环境保护范围的水域内从事养殖等影响水文监测的活动"⟩
theorem rule_11b53b821def_33 (e : Evidence) :
    review check_11b53b821def_33 e = .conflict ↔ conflictFacts check_11b53b821def_33 e :=
  conflict_iff check_11b53b821def_33 e
example : tests check_11b53b821def_33 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广西壮族自治区渔港渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d3e7bd8b4721
原文节选
第十八条（节选）　禁止向渔港水域倾倒砂石、泥土、垃圾和其他废弃物。
直接禁止行为
-/
def check_ea0fab5e7bb2_18 : Rule := ⟨.direct, "", "", "向渔港水域倾倒砂石、泥土、垃圾和其他废弃物"⟩
theorem rule_ea0fab5e7bb2_18 (e : Evidence) :
    review check_ea0fab5e7bb2_18 e = .conflict ↔ conflictFacts check_ea0fab5e7bb2_18 e :=
  conflict_iff check_ea0fab5e7bb2_18 e
example : tests check_ea0fab5e7bb2_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广西壮族自治区渔港渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d3e7bd8b4721
原文节选
第二十六条（节选）　禁止渔业船舶超航区、超抗风等级作业。
直接禁止行为
-/
def check_ea0fab5e7bb2_26 : Rule := ⟨.direct, "", "", "渔业船舶超航区、超抗风等级作业"⟩
theorem rule_ea0fab5e7bb2_26 (e : Evidence) :
    review check_ea0fab5e7bb2_26 e = .conflict ↔ conflictFacts check_ea0fab5e7bb2_26 e :=
  conflict_iff check_ea0fab5e7bb2_26 e
example : tests check_ea0fab5e7bb2_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广西壮族自治区漓江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e289362177
原文节选
第三十八条（节选）　禁止在漓江流域生产、销售和在经营中使用一次性发泡餐盒、不可降解塑料袋等物品。
直接禁止行为
-/
def check_7f50d9566151_38 : Rule := ⟨.direct, "", "", "在漓江流域生产、销售和在经营中使用一次性发泡餐盒、不可降解塑料袋等物品"⟩
theorem rule_7f50d9566151_38 (e : Evidence) :
    review check_7f50d9566151_38 e = .conflict ↔ conflictFacts check_7f50d9566151_38 e :=
  conflict_iff check_7f50d9566151_38 e
example : tests check_7f50d9566151_38 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广西壮族自治区漓江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e289362177
原文节选
第三十九条（节选）　禁止在漓江风景名胜区内从事开山、采石、开矿等破坏地形、地貌、植被和景观的活动。
直接禁止行为
-/
def check_7f50d9566151_39 : Rule := ⟨.direct, "", "", "在漓江风景名胜区内从事开山、采石、开矿等破坏地形、地貌、植被和景观的活动"⟩
theorem rule_7f50d9566151_39 (e : Evidence) :
    review check_7f50d9566151_39 e = .conflict ↔ conflictFacts check_7f50d9566151_39 e :=
  conflict_iff check_7f50d9566151_39 e
example : tests check_7f50d9566151_39 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广西壮族自治区漓江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e289362177
原文节选
第五十五条（节选）　在漓江干流、主要支流、源头、水库保护范围内的水体，禁止网箱养殖以及可能造成水域污染的其他规模养殖；
直接禁止行为
-/
def check_7f50d9566151_55 : Rule := ⟨.direct, "在漓江干流、主要支流、源头、水库保护范围内的水体，", "", "网箱养殖以及可能造成水域污染的其他规模养殖"⟩
theorem rule_7f50d9566151_55 (e : Evidence) :
    review check_7f50d9566151_55 e = .conflict ↔ conflictFacts check_7f50d9566151_55 e :=
  conflict_iff check_7f50d9566151_55 e
example : tests check_7f50d9566151_55 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广西壮族自治区烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb61534513633
原文节选
第二十条（节选）　禁止窝藏或者违法收购、销售、携带、运输和邮寄走私的烟草专卖品。
直接禁止行为
-/
def check_4d61dcf6cbba_20 : Rule := ⟨.direct, "", "", "窝藏或者违法收购、销售、携带、运输和邮寄走私的烟草专卖品"⟩
theorem rule_4d61dcf6cbba_20 (e : Evidence) :
    review check_4d61dcf6cbba_20 e = .conflict ↔ conflictFacts check_4d61dcf6cbba_20 e :=
  conflict_iff check_4d61dcf6cbba_20 e
example : tests check_4d61dcf6cbba_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广西壮族自治区烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb61534513633
原文节选
第三十条（节选）　禁止伪造、转让、买卖、出租、出借许可证、准运证和供货发票。
直接禁止行为
-/
def check_4d61dcf6cbba_30 : Rule := ⟨.direct, "", "", "伪造、转让、买卖、出租、出借许可证、准运证和供货发票"⟩
theorem rule_4d61dcf6cbba_30 (e : Evidence) :
    review check_4d61dcf6cbba_30 e = .conflict ↔ conflictFacts check_4d61dcf6cbba_30 e :=
  conflict_iff check_4d61dcf6cbba_30 e
example : tests check_4d61dcf6cbba_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广西壮族自治区爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca9d17d30351
原文节选
第二十四条（节选）　禁止熟食销售人员直接用手接触食品。
直接禁止行为
-/
def check_ffdad61ffdf1_24 : Rule := ⟨.direct, "", "", "熟食销售人员直接用手接触食品"⟩
theorem rule_ffdad61ffdf1_24 (e : Evidence) :
    review check_ffdad61ffdf1_24 e = .conflict ↔ conflictFacts check_ffdad61ffdf1_24 e :=
  conflict_iff check_ffdad61ffdf1_24 e
example : tests check_ffdad61ffdf1_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广西壮族自治区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0b8119a4d93
原文节选
第二十九条（节选）　禁止向岩溶洼地、溶洞、漏斗、天窗、裂隙和地下河排放污水。
直接禁止行为
-/
def check_bb557d6e4999_29 : Rule := ⟨.direct, "", "", "向岩溶洼地、溶洞、漏斗、天窗、裂隙和地下河排放污水"⟩
theorem rule_bb557d6e4999_29 (e : Evidence) :
    review check_bb557d6e4999_29 e = .conflict ↔ conflictFacts check_bb557d6e4999_29 e :=
  conflict_iff check_bb557d6e4999_29 e
example : tests check_bb557d6e4999_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广西壮族自治区电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016361724dcb2dad
原文节选
第三十八条（节选）　禁止收购、出售、使用无合法来源证明的电信设备、器材。
直接禁止行为
-/
def check_26eca55bd551_38 : Rule := ⟨.direct, "", "", "收购、出售、使用无合法来源证明的电信设备、器材"⟩
theorem rule_26eca55bd551_38 (e : Evidence) :
    review check_26eca55bd551_38 e = .conflict ↔ conflictFacts check_26eca55bd551_38 e :=
  conflict_iff check_26eca55bd551_38 e
example : tests check_26eca55bd551_38 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广西壮族自治区计量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e09e171f7f
原文节选
第二十六条（节选）　不得擅自处理、转移被质量技术监督行政部门登记保存的有关计量违法的物品。
擅自行为限制
-/
def check_0e9ac936dafa_26 : Rule := ⟨.unilateral, "", "擅自", "处理、转移被质量技术监督行政部门登记保存的有关计量违法的物品"⟩
theorem rule_0e9ac936dafa_26 (e : Evidence) :
    review check_0e9ac936dafa_26 e = .conflict ↔ conflictFacts check_0e9ac936dafa_26 e :=
  conflict_iff check_0e9ac936dafa_26 e
example : tests check_0e9ac936dafa_26 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广西壮族自治区铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cdb330acd4ef0
原文节选
第三十三条（节选）　在电气化铁路接触网及其支柱上不得违反规定附挂通信、有线电视电缆等设施设备。
直接禁止行为
-/
def check_2defe9659d0d_33 : Rule := ⟨.direct, "在电气化铁路接触网及其支柱上", "", "违反规定附挂通信、有线电视电缆等设施设备"⟩
theorem rule_2defe9659d0d_33 (e : Evidence) :
    review check_2defe9659d0d_33 e = .conflict ↔ conflictFacts check_2defe9659d0d_33 e :=
  conflict_iff check_2defe9659d0d_33 e
example : tests check_2defe9659d0d_33 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广西壮族自治区风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5aac2252c2b
原文节选
第三十三条（节选）　对没有安全保障的区域，不得开展游览活动。
直接禁止行为
-/
def check_ad85c9b891b0_33 : Rule := ⟨.direct, "对没有安全保障的区域，", "", "开展游览活动"⟩
theorem rule_ad85c9b891b0_33 (e : Evidence) :
    review check_ad85c9b891b0_33 e = .conflict ↔ conflictFacts check_ad85c9b891b0_33 e :=
  conflict_iff check_ad85c9b891b0_33 e
example : tests check_ad85c9b891b0_33 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
