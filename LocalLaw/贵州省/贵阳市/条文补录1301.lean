import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《贵阳市住房租赁管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17c2a96db3410
原文节选
第二十条（节选）　房地产经纪人员不得以个人名义承接房地产经纪业务和收取费用。
直接禁止行为
-/
def check_ced654bb83db_20 : Rule := ⟨.direct, "房地产经纪人员", "", "以个人名义承接房地产经纪业务和收取费用"⟩
theorem rule_ced654bb83db_20 (e : Evidence) :
    review check_ced654bb83db_20 e = .conflict ↔ conflictFacts check_ced654bb83db_20 e :=
  conflict_iff check_ced654bb83db_20 e
example : tests check_ced654bb83db_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵阳市公园和绿化广场管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655d9d561d85
原文节选
第十二条（节选）　不得在公园内新设与公园管理无关的单位。
直接禁止行为
-/
def check_6ed1ba1ef240_12 : Rule := ⟨.direct, "", "", "在公园内新设与公园管理无关的单位"⟩
theorem rule_6ed1ba1ef240_12 (e : Evidence) :
    review check_6ed1ba1ef240_12 e = .conflict ↔ conflictFacts check_6ed1ba1ef240_12 e :=
  conflict_iff check_6ed1ba1ef240_12 e
example : tests check_6ed1ba1ef240_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵阳市公园和绿化广场管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655d9d561d85
原文节选
第十七条（节选）　必需路过公园内道路的车辆，不得在公园内滞留。
直接禁止行为
-/
def check_6ed1ba1ef240_17 : Rule := ⟨.direct, "必需路过公园内道路的车辆，", "", "在公园内滞留"⟩
theorem rule_6ed1ba1ef240_17 (e : Evidence) :
    review check_6ed1ba1ef240_17 e = .conflict ↔ conflictFacts check_6ed1ba1ef240_17 e :=
  conflict_iff check_6ed1ba1ef240_17 e
example : tests check_6ed1ba1ef240_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵阳市南明河保护规定》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a8dd278ae29ee
原文节选
第十八条（节选）　南明河干流、支流河道管理范围内，不得新建、改建、扩建废旧物回收处理场。
直接禁止行为
-/
def check_2ff558437581_18 : Rule := ⟨.direct, "南明河干流、支流河道管理范围内，", "", "新建、改建、扩建废旧物回收处理场"⟩
theorem rule_2ff558437581_18 (e : Evidence) :
    review check_2ff558437581_18 e = .conflict ↔ conflictFacts check_2ff558437581_18 e :=
  conflict_iff check_2ff558437581_18 e
example : tests check_2ff558437581_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵阳市城市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d193027132
原文节选
第十四条（节选）　禁止伪造、涂改、冒用经营资格证、车辆营运证。
直接禁止行为
-/
def check_77ce5fab741e_14 : Rule := ⟨.direct, "", "", "伪造、涂改、冒用经营资格证、车辆营运证"⟩
theorem rule_77ce5fab741e_14 (e : Evidence) :
    review check_77ce5fab741e_14 e = .conflict ↔ conflictFacts check_77ce5fab741e_14 e :=
  conflict_iff check_77ce5fab741e_14 e
example : tests check_77ce5fab741e_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵阳市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655b69f31d64
原文节选
第十八条（节选）　城市公共供水管网到达范围内，禁止新凿深井开采地下水。
直接禁止行为
-/
def check_09ed195d39de_18 : Rule := ⟨.direct, "城市公共供水管网到达范围内，", "", "新凿深井开采地下水"⟩
theorem rule_09ed195d39de_18 (e : Evidence) :
    review check_09ed195d39de_18 e = .conflict ↔ conflictFacts check_09ed195d39de_18 e :=
  conflict_iff check_09ed195d39de_18 e
example : tests check_09ed195d39de_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵阳市城镇养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019077e192171a01
原文节选
第三十八条（节选）　养犬人不得随意弃置死亡犬只。
直接禁止行为
-/
def check_36189ff49cb2_38 : Rule := ⟨.direct, "养犬人", "", "随意弃置死亡犬只"⟩
theorem rule_36189ff49cb2_38 (e : Evidence) :
    review check_36189ff49cb2_38 e = .conflict ↔ conflictFacts check_36189ff49cb2_38 e :=
  conflict_iff check_36189ff49cb2_38 e
example : tests check_36189ff49cb2_38 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵阳市城镇生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a065602dfa6626
原文节选
第十七条（节选）　住宿、旅游、餐饮、商场、超市、批发市场、农贸市场等的经营管理者和配送服务人员，不得向消费者主动提供一次性用品。
直接禁止行为
-/
def check_2e9920133357_17 : Rule := ⟨.direct, "住宿、旅游、餐饮、商场、超市、批发市场、农贸市场等的经营管理者和配送服务人员，", "", "向消费者主动提供一次性用品"⟩
theorem rule_2e9920133357_17 (e : Evidence) :
    review check_2e9920133357_17 e = .conflict ↔ conflictFacts check_2e9920133357_17 e :=
  conflict_iff check_2e9920133357_17 e
example : tests check_2e9920133357_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵阳市城镇生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a065602dfa6626
原文节选
第二十七条（节选）　禁止将已分类投放的生活垃圾混合收集、运输。
直接禁止行为
-/
def check_2e9920133357_27 : Rule := ⟨.direct, "", "", "将已分类投放的生活垃圾混合收集、运输"⟩
theorem rule_2e9920133357_27 (e : Evidence) :
    review check_2e9920133357_27 e = .conflict ↔ conflictFacts check_2e9920133357_27 e :=
  conflict_iff check_2e9920133357_27 e
example : tests check_2e9920133357_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵阳市市政设施管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d109d07103
原文节选
第九条（节选）　禁止盗窃、损毁、破坏市政设施的行为。
直接禁止行为
-/
def check_4af20b95db40_9 : Rule := ⟨.direct, "", "", "盗窃、损毁、破坏市政设施的行为"⟩
theorem rule_4af20b95db40_9 (e : Evidence) :
    review check_4af20b95db40_9 e = .conflict ↔ conflictFacts check_4af20b95db40_9 e :=
  conflict_iff check_4af20b95db40_9 e
example : tests check_4af20b95db40_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵阳市建设生态文明城市条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655e389b1d8f
原文节选
第十六条（节选）　各级人民政府以及有关部门，不得引进不符合生态保护法律法规、国家产业政策、生态文明城市建设规划、生态功能区划和强制性节能标准的项目。
直接禁止行为
-/
def check_870b444ca203_16 : Rule := ⟨.direct, "各级人民政府以及有关部门，", "", "引进不符合生态保护法律法规、国家产业政策、生态文明城市建设规划、生态功能区划和强制性节能标准的项目"⟩
theorem rule_870b444ca203_16 (e : Evidence) :
    review check_870b444ca203_16 e = .conflict ↔ conflictFacts check_870b444ca203_16 e :=
  conflict_iff check_870b444ca203_16 e
example : tests check_870b444ca203_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵阳市房屋专项维修资金管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cf14f69c10522
原文节选
第十七条（节选）　维修资金专项用于房屋共用部位、共用设施设备保修期满后的维修、更新和改造，不得挪作他用。
直接禁止行为
-/
def check_cc57744a5e67_17 : Rule := ⟨.direct, "维修资金专项用于房屋共用部位、共用设施设备保修期满后的维修、更新和改造，", "", "挪作他用"⟩
theorem rule_cc57744a5e67_17 (e : Evidence) :
    review check_cc57744a5e67_17 e = .conflict ↔ conflictFacts check_cc57744a5e67_17 e :=
  conflict_iff check_cc57744a5e67_17 e
example : tests check_cc57744a5e67_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵阳市房屋专项维修资金管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cf14f69c10522
原文节选
第三十一条（节选）　禁止将购买的国债用于质押、抵押等担保行为。
直接禁止行为
-/
def check_cc57744a5e67_31 : Rule := ⟨.direct, "", "", "将购买的国债用于质押、抵押等担保行为"⟩
theorem rule_cc57744a5e67_31 (e : Evidence) :
    review check_cc57744a5e67_31 e = .conflict ↔ conflictFacts check_cc57744a5e67_31 e :=
  conflict_iff check_cc57744a5e67_31 e
example : tests check_cc57744a5e67_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵阳市殡葬管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d3db6479ed
原文节选
第十条（节选）　禁止擅自将公益性公墓改变为经营性公墓。
擅自行为限制
-/
def check_db227fe0cec8_10 : Rule := ⟨.unilateral, "", "擅自", "将公益性公墓改变为经营性公墓"⟩
theorem rule_db227fe0cec8_10 (e : Evidence) :
    review check_db227fe0cec8_10 e = .conflict ↔ conflictFacts check_db227fe0cec8_10 e :=
  conflict_iff check_db227fe0cec8_10 e
example : tests check_db227fe0cec8_10 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵阳市殡葬管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d3db6479ed
原文节选
第十二条（节选）　农村公益性公墓不得提供给村民以外的其他人员使用。
直接禁止行为
-/
def check_db227fe0cec8_12 : Rule := ⟨.direct, "农村公益性公墓", "", "提供给村民以外的其他人员使用"⟩
theorem rule_db227fe0cec8_12 (e : Evidence) :
    review check_db227fe0cec8_12 e = .conflict ↔ conflictFacts check_db227fe0cec8_12 e :=
  conflict_iff check_db227fe0cec8_12 e
example : tests check_db227fe0cec8_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵阳市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018488c0f8457283
原文节选
第二十八条（节选）　禁止销售和燃放孔明灯等无人控制载有明火的飞行器具。
直接禁止行为
-/
def check_cf892b4be120_28 : Rule := ⟨.direct, "", "", "销售和燃放孔明灯等无人控制载有明火的飞行器具"⟩
theorem rule_cf892b4be120_28 (e : Evidence) :
    review check_cf892b4be120_28 e = .conflict ↔ conflictFacts check_cf892b4be120_28 e :=
  conflict_iff check_cf892b4be120_28 e
example : tests check_cf892b4be120_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵阳市湿地公园保护管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0bf4c8f0de3
原文节选
第二十四条（节选）　禁止擅自搭棚、摆摊、设点以及在经营场所外兜售商品。
擅自行为限制
-/
def check_c73f9a51d1e1_24 : Rule := ⟨.unilateral, "", "擅自", "搭棚、摆摊、设点以及在经营场所外兜售商品"⟩
theorem rule_c73f9a51d1e1_24 (e : Evidence) :
    review check_c73f9a51d1e1_24 e = .conflict ↔ conflictFacts check_c73f9a51d1e1_24 e :=
  conflict_iff check_c73f9a51d1e1_24 e
example : tests check_c73f9a51d1e1_24 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d2b63a79c2
原文节选
第十八条（节选）　禁止伪造、倒卖、抵押、出租、出借、转让、涂改《燃气经营许可证》。
直接禁止行为
-/
def check_2daf069caf0e_18 : Rule := ⟨.direct, "", "", "伪造、倒卖、抵押、出租、出借、转让、涂改《燃气经营许可证》"⟩
theorem rule_2daf069caf0e_18 (e : Evidence) :
    review check_2daf069caf0e_18 e = .conflict ↔ conflictFacts check_2daf069caf0e_18 e :=
  conflict_iff check_2daf069caf0e_18 e
example : tests check_2daf069caf0e_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵阳市社区工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e508f5f9f
原文节选
第二十一条（节选）　政府职能部门和社区服务管理机构，不得向居（村）民委员会安排其自治职能之外的工作；
直接禁止行为
-/
def check_9eca3a134421_21 : Rule := ⟨.direct, "政府职能部门和社区服务管理机构，", "", "向居（村）民委员会安排其自治职能之外的工作"⟩
theorem rule_9eca3a134421_21 (e : Evidence) :
    review check_9eca3a134421_21 e = .conflict ↔ conflictFacts check_9eca3a134421_21 e :=
  conflict_iff check_9eca3a134421_21 e
example : tests check_9eca3a134421_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵阳市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a17c2777e37da8
原文节选
第二十五条（节选）　禁止擅自占用城镇绿地。
擅自行为限制
-/
def check_43158a6b936e_25 : Rule := ⟨.unilateral, "", "擅自", "占用城镇绿地"⟩
theorem rule_43158a6b936e_25 (e : Evidence) :
    review check_43158a6b936e_25 e = .conflict ↔ conflictFacts check_43158a6b936e_25 e :=
  conflict_iff check_43158a6b936e_25 e
example : tests check_43158a6b936e_25 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵阳市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017eee64fd7a7f4f
原文节选
第十五条（节选）　城市快速路和主干道的主道不得设置停车泊位。
直接禁止行为
-/
def check_ff29260a9f8b_15 : Rule := ⟨.direct, "城市快速路和主干道的主道", "", "设置停车泊位"⟩
theorem rule_ff29260a9f8b_15 (e : Evidence) :
    review check_ff29260a9f8b_15 e = .conflict ↔ conflictFacts check_ff29260a9f8b_15 e :=
  conflict_iff check_ff29260a9f8b_15 e
example : tests check_ff29260a9f8b_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵阳市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017eee64fd7a7f4f
原文节选
第三十六条（节选）　其他车辆不得挤占公交站（点）。
直接禁止行为
-/
def check_ff29260a9f8b_36 : Rule := ⟨.direct, "其他车辆", "", "挤占公交站（点）"⟩
theorem rule_ff29260a9f8b_36 (e : Evidence) :
    review check_ff29260a9f8b_36 e = .conflict ↔ conflictFacts check_ff29260a9f8b_36 e :=
  conflict_iff check_ff29260a9f8b_36 e
example : tests check_ff29260a9f8b_36 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵阳市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017eee64fd7a7f4f
原文节选
第三十七条（节选）　允许在特定路段、时间借用公交专用车道行驶的其他车辆，不得影响公交汽车通行。
直接禁止行为
-/
def check_ff29260a9f8b_37 : Rule := ⟨.direct, "允许在特定路段、时间借用公交专用车道行驶的其他车辆，", "", "影响公交汽车通行"⟩
theorem rule_ff29260a9f8b_37 (e : Evidence) :
    review check_ff29260a9f8b_37 e = .conflict ↔ conflictFacts check_ff29260a9f8b_37 e :=
  conflict_iff check_ff29260a9f8b_37 e
example : tests check_ff29260a9f8b_37 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
