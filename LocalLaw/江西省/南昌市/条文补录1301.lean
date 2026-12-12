import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《南昌市中心城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b1c84017f43a1ea4300c8
原文节选
第三十五条（节选）　禁止携带犬只等宠物进入农贸市场。
直接禁止行为
-/
def check_738bdd90df0a_35 : Rule := ⟨.direct, "", "", "携带犬只等宠物进入农贸市场"⟩
theorem rule_738bdd90df0a_35 (e : Evidence) :
    review check_738bdd90df0a_35 e = .conflict ↔ conflictFacts check_738bdd90df0a_35 e :=
  conflict_iff check_738bdd90df0a_35 e
example : tests check_738bdd90df0a_35 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南昌市优化投资环境条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b5f2b5c7e
原文节选
第三十七条（节选）　行政管理部门依法实施日常行政管理，不得影响企业的正常生产经营活动；
直接禁止行为
-/
def check_f9422a839238_37 : Rule := ⟨.direct, "行政管理部门依法实施日常行政管理，", "", "影响企业的正常生产经营活动"⟩
theorem rule_f9422a839238_37 (e : Evidence) :
    review check_f9422a839238_37 e = .conflict ↔ conflictFacts check_f9422a839238_37 e :=
  conflict_iff check_f9422a839238_37 e
example : tests check_f9422a839238_37 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南昌市低碳发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017452bd8863109a
原文节选
第十二条（节选）　本市不得引进和建设温室气体排放高、环境污染重、资源消耗大的项目。
直接禁止行为
-/
def check_ee196aaff2f9_12 : Rule := ⟨.direct, "本市", "", "引进和建设温室气体排放高、环境污染重、资源消耗大的项目"⟩
theorem rule_ee196aaff2f9_12 (e : Evidence) :
    review check_ee196aaff2f9_12 e = .conflict ↔ conflictFacts check_ee196aaff2f9_12 e :=
  conflict_iff check_ee196aaff2f9_12 e
example : tests check_ee196aaff2f9_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南昌市低碳发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017452bd8863109a
原文节选
第三十五条（节选）　超市、商场、集贸市场等商品零售场所不得无偿或者变相无偿提供不可降解的塑料购物袋。
直接禁止行为
-/
def check_ee196aaff2f9_35 : Rule := ⟨.direct, "超市、商场、集贸市场等商品零售场所", "", "无偿或者变相无偿提供不可降解的塑料购物袋"⟩
theorem rule_ee196aaff2f9_35 (e : Evidence) :
    review check_ee196aaff2f9_35 e = .conflict ↔ conflictFacts check_ee196aaff2f9_35 e :=
  conflict_iff check_ee196aaff2f9_35 e
example : tests check_ee196aaff2f9_35 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南昌市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128155b025615
原文节选
第二十九条（节选）　借款人的借款期限加实际年龄一般不得超出其法定退休年龄。
直接禁止行为
-/
def check_f9e05c0efb2a_29 : Rule := ⟨.direct, "借款人的借款期限加实际年龄一般", "", "超出其法定退休年龄"⟩
theorem rule_f9e05c0efb2a_29 (e : Evidence) :
    review check_f9e05c0efb2a_29 e = .conflict ↔ conflictFacts check_f9e05c0efb2a_29 e :=
  conflict_iff check_f9e05c0efb2a_29 e
example : tests check_f9e05c0efb2a_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南昌市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128155b025615
原文节选
第三十一条（节选）　借款人提前偿还部分或者全部住房公积金贷款本息，受委托银行不得收取违约金。
直接禁止行为
-/
def check_f9e05c0efb2a_31 : Rule := ⟨.direct, "借款人提前偿还部分或者全部住房公积金贷款本息，受委托银行", "", "收取违约金"⟩
theorem rule_f9e05c0efb2a_31 (e : Evidence) :
    review check_f9e05c0efb2a_31 e = .conflict ↔ conflictFacts check_f9e05c0efb2a_31 e :=
  conflict_iff check_f9e05c0efb2a_31 e
example : tests check_f9e05c0efb2a_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南昌市促进发展新型墙体材料条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017451c976860fa5
原文节选
第十一条（节选）　本市行政区域内禁止新建、扩建粘土砖生产企业；
直接禁止行为
-/
def check_7bbd16edca40_11 : Rule := ⟨.direct, "本市行政区域内", "", "新建、扩建粘土砖生产企业"⟩
theorem rule_7bbd16edca40_11 (e : Evidence) :
    review check_7bbd16edca40_11 e = .conflict ↔ conflictFacts check_7bbd16edca40_11 e :=
  conflict_iff check_7bbd16edca40_11 e
example : tests check_7bbd16edca40_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南昌市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818df2759a4
原文节选
第二十四条（节选）　禁止伪造、变造或者买卖犬只免疫证明、养犬登记证和犬只标识。
直接禁止行为
-/
def check_9646b249413f_24 : Rule := ⟨.direct, "", "", "伪造、变造或者买卖犬只免疫证明、养犬登记证和犬只标识"⟩
theorem rule_9646b249413f_24 (e : Evidence) :
    review check_9646b249413f_24 e = .conflict ↔ conflictFacts check_9646b249413f_24 e :=
  conflict_iff check_9646b249413f_24 e
example : tests check_9646b249413f_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南昌市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818df2759a4
原文节选
第四十三条（节选）　禁止在住宅小区、商住楼内或者占用道路、桥梁、人行天桥、地下通道等公共场所从事犬只销售、寄养、训练、美容等经营活动。
直接禁止行为
-/
def check_9646b249413f_43 : Rule := ⟨.direct, "", "", "在住宅小区、商住楼内或者占用道路、桥梁、人行天桥、地下通道等公共场所从事犬只销售、寄养、训练、美容等经营活动"⟩
theorem rule_9646b249413f_43 (e : Evidence) :
    review check_9646b249413f_43 e = .conflict ↔ conflictFacts check_9646b249413f_43 e :=
  conflict_iff check_9646b249413f_43 e
example : tests check_9646b249413f_43 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南昌市军山湖保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874bd9932a7
原文节选
第十六条（节选）　军山湖保护范围内禁止新建、改建、扩建畜禽养殖场。
直接禁止行为
-/
def check_ec0337586ab5_16 : Rule := ⟨.direct, "军山湖保护范围内", "", "新建、改建、扩建畜禽养殖场"⟩
theorem rule_ec0337586ab5_16 (e : Evidence) :
    review check_ec0337586ab5_16 e = .conflict ↔ conflictFacts check_ec0337586ab5_16 e :=
  conflict_iff check_ec0337586ab5_16 e
example : tests check_ec0337586ab5_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南昌市军山湖保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874bd9932a7
原文节选
第二十条（节选）　保护区内禁止新建、改建、扩建餐饮业项目。
直接禁止行为
-/
def check_ec0337586ab5_20 : Rule := ⟨.direct, "保护区内", "", "新建、改建、扩建餐饮业项目"⟩
theorem rule_ec0337586ab5_20 (e : Evidence) :
    review check_ec0337586ab5_20 e = .conflict ↔ conflictFacts check_ec0337586ab5_20 e :=
  conflict_iff check_ec0337586ab5_20 e
example : tests check_ec0337586ab5_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南昌市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010162f61ace3125b8
原文节选
第二十五条（节选）　任何个人和单位不得擅自设置、移动、遮挡、涂改或者损毁标志牌和保护标志牌。
擅自行为限制
-/
def check_1b54e1fab548_25 : Rule := ⟨.unilateral, "任何个人和单位", "擅自", "设置、移动、遮挡、涂改或者损毁标志牌和保护标志牌"⟩
theorem rule_1b54e1fab548_25 (e : Evidence) :
    review check_1b54e1fab548_25 e = .conflict ↔ conflictFacts check_1b54e1fab548_25 e :=
  conflict_iff check_1b54e1fab548_25 e
example : tests check_1b54e1fab548_25 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南昌市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b0169498714a3
原文节选
第二十条（节选）　利用城建档案不得收取费用。
直接禁止行为
-/
def check_0749bcf5a78d_20 : Rule := ⟨.direct, "利用城建档案", "", "收取费用"⟩
theorem rule_0749bcf5a78d_20 (e : Evidence) :
    review check_0749bcf5a78d_20 e = .conflict ↔ conflictFacts check_0749bcf5a78d_20 e :=
  conflict_iff check_0749bcf5a78d_20 e
example : tests check_0749bcf5a78d_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南昌市城乡规划管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817503457e4
原文节选
第二十二条（节选）　城市规划区内一般不得新建架空线。
直接禁止行为
-/
def check_452da1ed019b_22 : Rule := ⟨.direct, "城市规划区内一般", "", "新建架空线"⟩
theorem rule_452da1ed019b_22 (e : Evidence) :
    review check_452da1ed019b_22 e = .conflict ↔ conflictFacts check_452da1ed019b_22 e :=
  conflict_iff check_452da1ed019b_22 e
example : tests check_452da1ed019b_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南昌市城市中小学校用地保护规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744df6dce50d5c
原文节选
第十一条（节选）　不得妨碍教学用房通风、采光或者危害学校环境和师生身心健康。
直接禁止行为
-/
def check_df496f307854_11 : Rule := ⟨.direct, "", "", "妨碍教学用房通风、采光或者危害学校环境和师生身心健康"⟩
theorem rule_df496f307854_11 (e : Evidence) :
    review check_df496f307854_11 e = .conflict ↔ conflictFacts check_df496f307854_11 e :=
  conflict_iff check_df496f307854_11 e
example : tests check_df496f307854_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南昌市城市中小学校用地保护规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744df6dce50d5c
原文节选
第十二条（节选）　禁止损毁中小学校围墙或者倚靠中小学校围墙搭建建筑物、构筑物和其他设施。
直接禁止行为
-/
def check_df496f307854_12 : Rule := ⟨.direct, "", "", "损毁中小学校围墙或者倚靠中小学校围墙搭建建筑物、构筑物和其他设施"⟩
theorem rule_df496f307854_12 (e : Evidence) :
    review check_df496f307854_12 e = .conflict ↔ conflictFacts check_df496f307854_12 e :=
  conflict_iff check_df496f307854_12 e
example : tests check_df496f307854_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南昌市城市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128752765330e
原文节选
第十八条（节选）　建设项目施工不得危害城市供水设施。
直接禁止行为
-/
def check_76fc65901529_18 : Rule := ⟨.direct, "建设项目施工", "", "危害城市供水设施"⟩
theorem rule_76fc65901529_18 (e : Evidence) :
    review check_76fc65901529_18 e = .conflict ↔ conflictFacts check_76fc65901529_18 e :=
  conflict_iff check_76fc65901529_18 e
example : tests check_76fc65901529_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南昌市城市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128752765330e
原文节选
第三十四条（节选）　消火栓不得用于与消防和抢险救援无关的事项。
直接禁止行为
-/
def check_76fc65901529_34 : Rule := ⟨.direct, "消火栓", "", "用于与消防和抢险救援无关的事项"⟩
theorem rule_76fc65901529_34 (e : Evidence) :
    review check_76fc65901529_34 e = .conflict ↔ conflictFacts check_76fc65901529_34 e :=
  conflict_iff check_76fc65901529_34 e
example : tests check_76fc65901529_34 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南昌市城市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128752765330e
原文节选
第三十八条（节选）　不得擅自拆除、停用节约用水设施。
擅自行为限制
-/
def check_76fc65901529_38 : Rule := ⟨.unilateral, "", "擅自", "拆除、停用节约用水设施"⟩
theorem rule_76fc65901529_38 (e : Evidence) :
    review check_76fc65901529_38 e = .conflict ↔ conflictFacts check_76fc65901529_38 e :=
  conflict_iff check_76fc65901529_38 e
example : tests check_76fc65901529_38 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南昌市城市公共汽车电车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287acadc3749
原文节选
第十九条（节选）　任何单位或者个人不得涂改、伪造、转借《线路经营权证书》。
直接禁止行为
-/
def check_abe2e8cb0423_19 : Rule := ⟨.direct, "任何单位或者个人", "", "涂改、伪造、转借《线路经营权证书》"⟩
theorem rule_abe2e8cb0423_19 (e : Evidence) :
    review check_abe2e8cb0423_19 e = .conflict ↔ conflictFacts check_abe2e8cb0423_19 e :=
  conflict_iff check_abe2e8cb0423_19 e
example : tests check_abe2e8cb0423_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南昌市城市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876cc4b34b9
原文节选
第十二条（节选）　任何车辆未经批准不得用于出租汽车经营活动；
须事先取得批准
-/
def check_0f9b0e745a36_12 : Rule := ⟨.prior .approval, "任何车辆未经批准", "未经批准", "用于出租汽车经营活动"⟩
theorem rule_0f9b0e745a36_12 (e : Evidence) :
    review check_0f9b0e745a36_12 e = .conflict ↔ conflictFacts check_0f9b0e745a36_12 e :=
  conflict_iff check_0f9b0e745a36_12 e
example : tests check_0f9b0e745a36_12 =
    [.conflict, .notTriggered, .conflict, .pending, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南昌市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744deaa3e00ce1
原文节选
第十一条（节选）　禁止在建筑物、构筑物和其他设施以及树木上涂写、刻画。
直接禁止行为
-/
def check_839286ba6fc9_11 : Rule := ⟨.direct, "", "", "在建筑物、构筑物和其他设施以及树木上涂写、刻画"⟩
theorem rule_839286ba6fc9_11 (e : Evidence) :
    review check_839286ba6fc9_11 e = .conflict ↔ conflictFacts check_839286ba6fc9_11 e :=
  conflict_iff check_839286ba6fc9_11 e
example : tests check_839286ba6fc9_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南昌市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744deaa3e00ce1
原文节选
第十五条（节选）　禁止在主、次干道两侧人行道进行麻将、扑克、棋类等有碍市容的活动。
直接禁止行为
-/
def check_839286ba6fc9_15 : Rule := ⟨.direct, "", "", "在主、次干道两侧人行道进行麻将、扑克、棋类等有碍市容的活动"⟩
theorem rule_839286ba6fc9_15 (e : Evidence) :
    review check_839286ba6fc9_15 e = .conflict ↔ conflictFacts check_839286ba6fc9_15 e :=
  conflict_iff check_839286ba6fc9_15 e
example : tests check_839286ba6fc9_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南昌市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281bb7065ce2
原文节选
第十一条（节选）　建筑垃圾综合利用企业，不得采用列入国家淘汰名录的技术、工艺和设备进行生产。
直接禁止行为
-/
def check_d6e0ab594e11_11 : Rule := ⟨.direct, "建筑垃圾综合利用企业，", "", "采用列入国家淘汰名录的技术、工艺和设备进行生产"⟩
theorem rule_d6e0ab594e11_11 (e : Evidence) :
    review check_d6e0ab594e11_11 e = .conflict ↔ conflictFacts check_d6e0ab594e11_11 e :=
  conflict_iff check_d6e0ab594e11_11 e
example : tests check_d6e0ab594e11_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南昌市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281bb7065ce2
原文节选
第十五条（节选）　禁止伪造、涂改、买卖、出租、出借、转让建筑垃圾处置证。
直接禁止行为
-/
def check_d6e0ab594e11_15 : Rule := ⟨.direct, "", "", "伪造、涂改、买卖、出租、出借、转让建筑垃圾处置证"⟩
theorem rule_d6e0ab594e11_15 (e : Evidence) :
    review check_d6e0ab594e11_15 e = .conflict ↔ conflictFacts check_d6e0ab594e11_15 e :=
  conflict_iff check_d6e0ab594e11_15 e
example : tests check_d6e0ab594e11_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南昌市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281bb7065ce2
原文节选
第二十六条（节选）　建筑垃圾消纳场不得擅自关闭或者拒绝消纳建筑垃圾。
擅自行为限制
-/
def check_d6e0ab594e11_26 : Rule := ⟨.unilateral, "建筑垃圾消纳场", "擅自", "关闭或者拒绝消纳建筑垃圾"⟩
theorem rule_d6e0ab594e11_26 (e : Evidence) :
    review check_d6e0ab594e11_26 e = .conflict ↔ conflictFacts check_d6e0ab594e11_26 e :=
  conflict_iff check_d6e0ab594e11_26 e
example : tests check_d6e0ab594e11_26 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南昌市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280935c84b1e
原文节选
第二十五条（节选）　禁止从建筑物、构筑物或者车辆内向外抛掷废弃物。
直接禁止行为
-/
def check_9618c25b6bd6_25 : Rule := ⟨.direct, "", "", "从建筑物、构筑物或者车辆内向外抛掷废弃物"⟩
theorem rule_9618c25b6bd6_25 (e : Evidence) :
    review check_9618c25b6bd6_25 e = .conflict ↔ conflictFacts check_9618c25b6bd6_25 e :=
  conflict_iff check_9618c25b6bd6_25 e
example : tests check_9618c25b6bd6_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南昌市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280935c84b1e
原文节选
第三十二条（节选）　禁止任何单位和个人进入查封的施工现场施工。
直接禁止行为
-/
def check_9618c25b6bd6_32 : Rule := ⟨.direct, "", "", "任何单位和个人进入查封的施工现场施工"⟩
theorem rule_9618c25b6bd6_32 (e : Evidence) :
    review check_9618c25b6bd6_32 e = .conflict ↔ conflictFacts check_9618c25b6bd6_32 e :=
  conflict_iff check_9618c25b6bd6_32 e
example : tests check_9618c25b6bd6_32 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南昌市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280935c84b1e
原文节选
第三十三条（节选）　禁止擅自利用楼道、阳台、屋顶等搭建建筑物、构筑物或者其他设施。
擅自行为限制
-/
def check_9618c25b6bd6_33 : Rule := ⟨.unilateral, "", "擅自", "利用楼道、阳台、屋顶等搭建建筑物、构筑物或者其他设施"⟩
theorem rule_9618c25b6bd6_33 (e : Evidence) :
    review check_9618c25b6bd6_33 e = .conflict ↔ conflictFacts check_9618c25b6bd6_33 e :=
  conflict_iff check_9618c25b6bd6_33 e
example : tests check_9618c25b6bd6_33 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南昌市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280935c84b1e
原文节选
第四十二条（节选）　在市人民政府划定的区域内，禁止摩托车通行。
直接禁止行为
-/
def check_9618c25b6bd6_42 : Rule := ⟨.direct, "在市人民政府划定的区域内，", "", "摩托车通行"⟩
theorem rule_9618c25b6bd6_42 (e : Evidence) :
    review check_9618c25b6bd6_42 e = .conflict ↔ conflictFacts check_9618c25b6bd6_42 e :=
  conflict_iff check_9618c25b6bd6_42 e
example : tests check_9618c25b6bd6_42 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南昌市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280935c84b1e
原文节选
第四十三条（节选）　禁止在城市道路、住宅区的公共区域搭设灵棚、停放遗体、摆设花圈挽幛、吹奏丧事鼓乐、抛撒冥纸、焚烧祭品。
直接禁止行为
-/
def check_9618c25b6bd6_43 : Rule := ⟨.direct, "", "", "在城市道路、住宅区的公共区域搭设灵棚、停放遗体、摆设花圈挽幛、吹奏丧事鼓乐、抛撒冥纸、焚烧祭品"⟩
theorem rule_9618c25b6bd6_43 (e : Evidence) :
    review check_9618c25b6bd6_43 e = .conflict ↔ conflictFacts check_9618c25b6bd6_43 e :=
  conflict_iff check_9618c25b6bd6_43 e
example : tests check_9618c25b6bd6_43 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南昌市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874b8e932a2
原文节选
第九条（节选）　新建的城市道路原则上不得设置架空线。
直接禁止行为
-/
def check_40c423ded152_9 : Rule := ⟨.direct, "新建的城市道路原则上", "", "设置架空线"⟩
theorem rule_40c423ded152_9 (e : Evidence) :
    review check_40c423ded152_9 e = .conflict ↔ conflictFacts check_40c423ded152_9 e :=
  conflict_iff check_40c423ded152_9 e
example : tests check_40c423ded152_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南昌市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874b8e932a2
原文节选
第十九条（节选）　在作业期和养护期内，任何单位和个人不得擅自拆除围挡。
擅自行为限制
-/
def check_40c423ded152_19 : Rule := ⟨.unilateral, "在作业期和养护期内，任何单位和个人", "擅自", "拆除围挡"⟩
theorem rule_40c423ded152_19 (e : Evidence) :
    review check_40c423ded152_19 e = .conflict ↔ conflictFacts check_40c423ded152_19 e :=
  conflict_iff check_40c423ded152_19 e
example : tests check_40c423ded152_19 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南昌市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874b8e932a2
原文节选
第二十八条（节选）　城市道路占用费和挖掘修复费用于城市道路养护、维修和管理，不得挪用和减免。
直接禁止行为
-/
def check_40c423ded152_28 : Rule := ⟨.direct, "城市道路占用费和挖掘修复费用于城市道路养护、维修和管理，", "", "挪用和减免"⟩
theorem rule_40c423ded152_28 (e : Evidence) :
    review check_40c423ded152_28 e = .conflict ↔ conflictFacts check_40c423ded152_28 e :=
  conflict_iff check_40c423ded152_28 e
example : tests check_40c423ded152_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南昌市城市防洪条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873a805319e
原文节选
第十九条（节选）　任何单位和个人不得擅自填堵原有的河道沟汊、湖塘洼淀或者废除原有防洪圩堤；
擅自行为限制
-/
def check_0baf3510cd0c_19 : Rule := ⟨.unilateral, "任何单位和个人", "擅自", "填堵原有的河道沟汊、湖塘洼淀或者废除原有防洪圩堤"⟩
theorem rule_0baf3510cd0c_19 (e : Evidence) :
    review check_0baf3510cd0c_19 e = .conflict ↔ conflictFacts check_0baf3510cd0c_19 e :=
  conflict_iff check_0baf3510cd0c_19 e
example : tests check_0baf3510cd0c_19 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南昌市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170f0b27dce526f
原文节选
第十三条（节选）　居家养老服务设施非经法定程序不得改变用途或者拆除；
直接禁止行为
-/
def check_4883b5fc2504_13 : Rule := ⟨.direct, "居家养老服务设施非经法定程序", "", "改变用途或者拆除"⟩
theorem rule_4883b5fc2504_13 (e : Evidence) :
    review check_4883b5fc2504_13 e = .conflict ↔ conflictFacts check_4883b5fc2504_13 e :=
  conflict_iff check_4883b5fc2504_13 e
example : tests check_4883b5fc2504_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南昌市工业园区环境保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017452d2b9720e0d
原文节选
第七条（节选）　禁止在饮用水水源保护区、自然保护区、风景名胜区以及其他环境敏感区设立工业园区。
直接禁止行为
-/
def check_6c695ef1562d_7 : Rule := ⟨.direct, "", "", "在饮用水水源保护区、自然保护区、风景名胜区以及其他环境敏感区设立工业园区"⟩
theorem rule_6c695ef1562d_7 (e : Evidence) :
    review check_6c695ef1562d_7 e = .conflict ↔ conflictFacts check_6c695ef1562d_7 e :=
  conflict_iff check_6c695ef1562d_7 e
example : tests check_6c695ef1562d_7 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南昌市工业节约能源监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817555157e8
原文节选
第六条（节选）　实施节能监察不得向被监察单位收取费用。
直接禁止行为
-/
def check_91690f3dd64b_6 : Rule := ⟨.direct, "实施节能监察", "", "向被监察单位收取费用"⟩
theorem rule_91690f3dd64b_6 (e : Evidence) :
    review check_91690f3dd64b_6 e = .conflict ↔ conflictFacts check_91690f3dd64b_6 e :=
  conflict_iff check_91690f3dd64b_6 e
example : tests check_91690f3dd64b_6 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南昌市拥军优属条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128756498334d
原文节选
第二十七条（节选）　探亲假不得计入带薪年休假的假期。
直接禁止行为
-/
def check_608bec242744_27 : Rule := ⟨.direct, "探亲假", "", "计入带薪年休假的假期"⟩
theorem rule_608bec242744_27 (e : Evidence) :
    review check_608bec242744_27 e = .conflict ↔ conflictFacts check_608bec242744_27 e :=
  conflict_iff check_608bec242744_27 e
example : tests check_608bec242744_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南昌市水资源条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818db53599f
原文节选
第二十九条（节选）　城乡建设不得填堵具有调蓄、灌溉功能的塘堰、洼地、沟汊；
直接禁止行为
-/
def check_05eb593f5e0d_29 : Rule := ⟨.direct, "城乡建设", "", "填堵具有调蓄、灌溉功能的塘堰、洼地、沟汊"⟩
theorem rule_05eb593f5e0d_29 (e : Evidence) :
    review check_05eb593f5e0d_29 e = .conflict ↔ conflictFacts check_05eb593f5e0d_29 e :=
  conflict_iff check_05eb593f5e0d_29 e
example : tests check_05eb593f5e0d_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南昌市消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b11205c25
原文节选
第十七条（节选）　建筑物、构筑物不得使用易燃或者可燃材料夹芯板。
直接禁止行为
-/
def check_41fd782ea5b0_17 : Rule := ⟨.direct, "建筑物、构筑物", "", "使用易燃或者可燃材料夹芯板"⟩
theorem rule_41fd782ea5b0_17 (e : Evidence) :
    review check_41fd782ea5b0_17 e = .conflict ↔ conflictFacts check_41fd782ea5b0_17 e :=
  conflict_iff check_41fd782ea5b0_17 e
example : tests check_41fd782ea5b0_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南昌市消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b11205c25
原文节选
第三十一条（节选）　禁止违反消防安全用电要求私拉电线和插座给电动自行车充电。
直接禁止行为
-/
def check_41fd782ea5b0_31 : Rule := ⟨.direct, "", "", "违反消防安全用电要求私拉电线和插座给电动自行车充电"⟩
theorem rule_41fd782ea5b0_31 (e : Evidence) :
    review check_41fd782ea5b0_31 e = .conflict ↔ conflictFacts check_41fd782ea5b0_31 e :=
  conflict_iff check_41fd782ea5b0_31 e
example : tests check_41fd782ea5b0_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南昌市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287d57553886
原文节选
第三十一条（节选）　禁止生产、销售和使用不符合国家标准的燃气燃烧器具。
直接禁止行为
-/
def check_dfc427545f59_31 : Rule := ⟨.direct, "", "", "生产、销售和使用不符合国家标准的燃气燃烧器具"⟩
theorem rule_dfc427545f59_31 (e : Evidence) :
    review check_dfc427545f59_31 e = .conflict ↔ conflictFacts check_dfc427545f59_31 e :=
  conflict_iff check_dfc427545f59_31 e
example : tests check_dfc427545f59_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南昌市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287d57553886
原文节选
第三十三条（节选）　燃气主管部门或者燃气经营企业不得限定用户购买其指定的燃气燃烧器具、家用燃气泄漏报警器和燃气泄漏安全保护装置及其附属设施。
直接禁止行为
-/
def check_dfc427545f59_33 : Rule := ⟨.direct, "燃气主管部门或者燃气经营企业", "", "限定用户购买其指定的燃气燃烧器具、家用燃气泄漏报警器和燃气泄漏安全保护装置及其附属设施"⟩
theorem rule_dfc427545f59_33 (e : Evidence) :
    review check_dfc427545f59_33 e = .conflict ↔ conflictFacts check_dfc427545f59_33 e :=
  conflict_iff check_dfc427545f59_33 e
example : tests check_dfc427545f59_33 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南昌市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce864f71c3fa2
原文节选
第十五条（节选）　禁止伪造、变造或者使用伪造、变造、失效的电动自行车登记证和号牌。
直接禁止行为
-/
def check_fc47150c1b83_15 : Rule := ⟨.direct, "", "", "伪造、变造或者使用伪造、变造、失效的电动自行车登记证和号牌"⟩
theorem rule_fc47150c1b83_15 (e : Evidence) :
    review check_fc47150c1b83_15 e = .conflict ↔ conflictFacts check_fc47150c1b83_15 e :=
  conflict_iff check_fc47150c1b83_15 e
example : tests check_fc47150c1b83_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南昌市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce864f71c3fa2
原文节选
第十九条（节选）　公安机关交通管理部门办理电动自行车登记、上牌、信息采集、拓印编号、补领登记证或者换领号牌，不得收取任何费用。
直接禁止行为
-/
def check_fc47150c1b83_19 : Rule := ⟨.direct, "公安机关交通管理部门办理电动自行车登记、上牌、信息采集、拓印编号、补领登记证或者换领号牌，", "", "收取任何费用"⟩
theorem rule_fc47150c1b83_19 (e : Evidence) :
    review check_fc47150c1b83_19 e = .conflict ↔ conflictFacts check_fc47150c1b83_19 e :=
  conflict_iff check_fc47150c1b83_19 e
example : tests check_fc47150c1b83_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南昌市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce864f71c3fa2
原文节选
第三十三条（节选）　改建或者扩建城市道路，不得挤占非机动车道。
直接禁止行为
-/
def check_fc47150c1b83_33 : Rule := ⟨.direct, "改建或者扩建城市道路，", "", "挤占非机动车道"⟩
theorem rule_fc47150c1b83_33 (e : Evidence) :
    review check_fc47150c1b83_33 e = .conflict ↔ conflictFacts check_fc47150c1b83_33 e :=
  conflict_iff check_fc47150c1b83_33 e
example : tests check_fc47150c1b83_33 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南昌市粉煤灰综合利用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b2a2729ad
原文节选
第十四条（节选）　本市城市规划区内禁止生产、使用实心粘土砖。
直接禁止行为
-/
def check_9c8449e245f8_14 : Rule := ⟨.direct, "本市城市规划区内", "", "生产、使用实心粘土砖"⟩
theorem rule_9c8449e245f8_14 (e : Evidence) :
    review check_9c8449e245f8_14 e = .conflict ↔ conflictFacts check_9c8449e245f8_14 e :=
  conflict_iff check_9c8449e245f8_14 e
example : tests check_9c8449e245f8_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南昌市职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817defc587c
原文节选
第十四条（节选）　职业学校不得擅自增加收费项目和提高收费标准。
擅自行为限制
-/
def check_d4e08f31507b_14 : Rule := ⟨.unilateral, "职业学校", "擅自", "增加收费项目和提高收费标准"⟩
theorem rule_d4e08f31507b_14 (e : Evidence) :
    review check_d4e08f31507b_14 e = .conflict ↔ conflictFacts check_d4e08f31507b_14 e :=
  conflict_iff check_d4e08f31507b_14 e
example : tests check_d4e08f31507b_14 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南昌市职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817defc587c
原文节选
第十八条（节选）　职业学校和职业培训机构的校舍、场地、设施和其他财产受法律保护，任何组织、个人不得侵占、破坏。
直接禁止行为
-/
def check_d4e08f31507b_18 : Rule := ⟨.direct, "职业学校和职业培训机构的校舍、场地、设施和其他财产受法律保护，任何组织、个人", "", "侵占、破坏"⟩
theorem rule_d4e08f31507b_18 (e : Evidence) :
    review check_d4e08f31507b_18 e = .conflict ↔ conflictFacts check_d4e08f31507b_18 e :=
  conflict_iff check_d4e08f31507b_18 e
example : tests check_d4e08f31507b_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
