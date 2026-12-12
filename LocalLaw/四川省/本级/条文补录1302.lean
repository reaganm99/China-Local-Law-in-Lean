import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《四川省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288428de3c5d
原文节选
第四十条（节选）　禁止任何单位或者个人向航道、港口水域内倾倒泥土、砂石、垃圾或者其他废弃物。
直接禁止行为
-/
def check_034771c40f9d_40 : Rule := ⟨.direct, "", "", "任何单位或者个人向航道、港口水域内倾倒泥土、砂石、垃圾或者其他废弃物"⟩
theorem rule_034771c40f9d_40 (e : Evidence) :
    review check_034771c40f9d_40 e = .conflict ↔ conflictFacts check_034771c40f9d_40 e :=
  conflict_iff check_034771c40f9d_40 e
example : tests check_034771c40f9d_40 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省水文条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b21d4453ed0
原文节选
第十一条（节选）　设立专用水文测站，不得与国家基本水文测站重复；
直接禁止行为
-/
def check_4a58e0a5b1a2_11 : Rule := ⟨.direct, "设立专用水文测站，", "", "与国家基本水文测站重复"⟩
theorem rule_4a58e0a5b1a2_11 (e : Evidence) :
    review check_4a58e0a5b1a2_11 e = .conflict ↔ conflictFacts check_4a58e0a5b1a2_11 e :=
  conflict_iff check_4a58e0a5b1a2_11 e
example : tests check_4a58e0a5b1a2_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省水文条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b21d4453ed0
原文节选
第二十九条（节选）　其他单位和个人不得向社会发布水文情报预报。
直接禁止行为
-/
def check_4a58e0a5b1a2_29 : Rule := ⟨.direct, "其他单位和个人", "", "向社会发布水文情报预报"⟩
theorem rule_4a58e0a5b1a2_29 (e : Evidence) :
    review check_4a58e0a5b1a2_29 e = .conflict ↔ conflictFacts check_4a58e0a5b1a2_29 e :=
  conflict_iff check_4a58e0a5b1a2_29 e
example : tests check_4a58e0a5b1a2_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128856ee83d4e
原文节选
第十二条（节选）　托运人不得委托三无船舶装运货物；
直接禁止行为
-/
def check_5395ba9b949f_12 : Rule := ⟨.direct, "托运人", "", "委托三无船舶装运货物"⟩
theorem rule_5395ba9b949f_12 (e : Evidence) :
    review check_5395ba9b949f_12 e = .conflict ↔ conflictFacts check_5395ba9b949f_12 e :=
  conflict_iff check_5395ba9b949f_12 e
example : tests check_5395ba9b949f_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128856ee83d4e
原文节选
第十五条（节选）　航道及航道设施受国家法律保护，任何单位或个人不得侵占和破坏。
直接禁止行为
-/
def check_5395ba9b949f_15 : Rule := ⟨.direct, "航道及航道设施受国家法律保护，任何单位或个人", "", "侵占和破坏"⟩
theorem rule_5395ba9b949f_15 (e : Evidence) :
    review check_5395ba9b949f_15 e = .conflict ↔ conflictFacts check_5395ba9b949f_15 e :=
  conflict_iff check_5395ba9b949f_15 e
example : tests check_5395ba9b949f_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省沱江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d75834673bb
原文节选
第十七条（节选）　禁止违反生态环境准入清单规定进行生产建设活动。
直接禁止行为
-/
def check_faf4e3e98b56_17 : Rule := ⟨.direct, "", "", "违反生态环境准入清单规定进行生产建设活动"⟩
theorem rule_faf4e3e98b56_17 (e : Evidence) :
    review check_faf4e3e98b56_17 e = .conflict ↔ conflictFacts check_faf4e3e98b56_17 e :=
  conflict_iff check_faf4e3e98b56_17 e
example : tests check_faf4e3e98b56_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省沱江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d75834673bb
原文节选
第二十条（节选）　禁止在地下水禁采区取用地下水。
直接禁止行为
-/
def check_faf4e3e98b56_20 : Rule := ⟨.direct, "", "", "在地下水禁采区取用地下水"⟩
theorem rule_faf4e3e98b56_20 (e : Evidence) :
    review check_faf4e3e98b56_20 e = .conflict ↔ conflictFacts check_faf4e3e98b56_20 e :=
  conflict_iff check_faf4e3e98b56_20 e
example : tests check_faf4e3e98b56_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省沱江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d75834673bb
原文节选
第三十五条（节选）　禁止在沱江干流岸线1公里范围内新建、扩建化工园区和化工项目。
直接禁止行为
-/
def check_faf4e3e98b56_35 : Rule := ⟨.direct, "", "", "在沱江干流岸线1公里范围内新建、扩建化工园区和化工项目"⟩
theorem rule_faf4e3e98b56_35 (e : Evidence) :
    review check_faf4e3e98b56_35 e = .conflict ↔ conflictFacts check_faf4e3e98b56_35 e :=
  conflict_iff check_faf4e3e98b56_35 e
example : tests check_faf4e3e98b56_35 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省沱江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d75834673bb
原文节选
第四十条（节选）　禁止向水体倾倒船舶垃圾。
直接禁止行为
-/
def check_faf4e3e98b56_40 : Rule := ⟨.direct, "", "", "向水体倾倒船舶垃圾"⟩
theorem rule_faf4e3e98b56_40 (e : Evidence) :
    review check_faf4e3e98b56_40 e = .conflict ↔ conflictFacts check_faf4e3e98b56_40 e :=
  conflict_iff check_faf4e3e98b56_40 e
example : tests check_faf4e3e98b56_40 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省沱江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d75834673bb
原文节选
第四十四条（节选）　在饮用水水源保护区内，禁止设置排污口。
直接禁止行为
-/
def check_faf4e3e98b56_44 : Rule := ⟨.direct, "在饮用水水源保护区内，", "", "设置排污口"⟩
theorem rule_faf4e3e98b56_44 (e : Evidence) :
    review check_faf4e3e98b56_44 e = .conflict ↔ conflictFacts check_faf4e3e98b56_44 e :=
  conflict_iff check_faf4e3e98b56_44 e
example : tests check_faf4e3e98b56_44 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601735015415a1c7c
原文节选
第四十条（节选）　涉及国家安全、国家秘密等不适宜公开招标的测绘项目，不得公开招标。
直接禁止行为
-/
def check_1e26ca2df728_40 : Rule := ⟨.direct, "涉及国家安全、国家秘密等不适宜公开招标的测绘项目，", "", "公开招标"⟩
theorem rule_1e26ca2df728_40 (e : Evidence) :
    review check_1e26ca2df728_40 e = .conflict ↔ conflictFacts check_1e26ca2df728_40 e :=
  conflict_iff check_1e26ca2df728_40 e
example : tests check_1e26ca2df728_40 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887dd933f33
原文节选
第三十一条（节选）　接受消费者委托的中介业经营者，不得采取欺诈、胁迫、贿赂等违法手段从事中介活动。
直接禁止行为
-/
def check_4ba3cd5029e6_31 : Rule := ⟨.direct, "接受消费者委托的中介业经营者，", "", "采取欺诈、胁迫、贿赂等违法手段从事中介活动"⟩
theorem rule_4ba3cd5029e6_31 (e : Evidence) :
    review check_4ba3cd5029e6_31 e = .conflict ↔ conflictFacts check_4ba3cd5029e6_31 e :=
  conflict_iff check_4ba3cd5029e6_31 e
example : tests check_4ba3cd5029e6_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df0cbfff1da7
原文节选
第三十七条（节选）　禁止携带电动自行车、电动摩托车及其蓄电池进入电梯轿厢；
直接禁止行为
-/
def check_f0d06874fe7c_37 : Rule := ⟨.direct, "", "", "携带电动自行车、电动摩托车及其蓄电池进入电梯轿厢"⟩
theorem rule_f0d06874fe7c_37 (e : Evidence) :
    review check_f0d06874fe7c_37 e = .conflict ↔ conflictFacts check_f0d06874fe7c_37 e :=
  conflict_iff check_f0d06874fe7c_37 e
example : tests check_f0d06874fe7c_37 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省涉案财物价格鉴证管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288518ed3d0a
原文节选
第十条（节选）　价格鉴证机构、价格鉴证人员不得泄露价格鉴证涉及的国家秘密、商业秘密和个人隐私。
直接禁止行为
-/
def check_c5d6f5f885ee_10 : Rule := ⟨.direct, "价格鉴证机构、价格鉴证人员", "", "泄露价格鉴证涉及的国家秘密、商业秘密和个人隐私"⟩
theorem rule_c5d6f5f885ee_10 (e : Evidence) :
    review check_c5d6f5f885ee_10 e = .conflict ↔ conflictFacts check_c5d6f5f885ee_10 e :=
  conflict_iff check_c5d6f5f885ee_10 e
example : tests check_c5d6f5f885ee_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a78866ea785a
原文节选
第二十二条（节选）　禁止个人从事管道燃气经营活动。
直接禁止行为
-/
def check_ce5c5d4d2554_22 : Rule := ⟨.direct, "", "", "个人从事管道燃气经营活动"⟩
theorem rule_ce5c5d4d2554_22 (e : Evidence) :
    review check_ce5c5d4d2554_22 e = .conflict ↔ conflictFacts check_ce5c5d4d2554_22 e :=
  conflict_iff check_ce5c5d4d2554_22 e
example : tests check_ce5c5d4d2554_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d3ebe43a4
原文节选
第十九条（节选）　未依法进行环境影响评价的开发利用规划，不得组织实施；
直接禁止行为
-/
def check_e344322d1fe5_19 : Rule := ⟨.direct, "未依法进行环境影响评价的开发利用规划，", "", "组织实施"⟩
theorem rule_e344322d1fe5_19 (e : Evidence) :
    review check_e344322d1fe5_19 e = .conflict ↔ conflictFacts check_e344322d1fe5_19 e :=
  conflict_iff check_e344322d1fe5_19 e
example : tests check_e344322d1fe5_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01631ee046d24101
原文节选
第二十九条（节选）　禁止任何单位和个人出售、收购、运输无合法来源证明的废旧电信设施。
直接禁止行为
-/
def check_6a83c535926b_29 : Rule := ⟨.direct, "", "", "任何单位和个人出售、收购、运输无合法来源证明的废旧电信设施"⟩
theorem rule_6a83c535926b_29 (e : Evidence) :
    review check_6a83c535926b_29 e = .conflict ↔ conflictFacts check_6a83c535926b_29 e :=
  conflict_iff check_6a83c535926b_29 e
example : tests check_6a83c535926b_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821e0a163b7
原文节选
第二十八条（节选）　禁止采取破坏性的采矿方法开采矿产资源。
直接禁止行为
-/
def check_0f49f4e0d995_28 : Rule := ⟨.direct, "", "", "采取破坏性的采矿方法开采矿产资源"⟩
theorem rule_0f49f4e0d995_28 (e : Evidence) :
    review check_0f49f4e0d995_28 e = .conflict ↔ conflictFacts check_0f49f4e0d995_28 e :=
  conflict_iff check_0f49f4e0d995_28 e
example : tests check_0f49f4e0d995_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821e0a163b7
原文节选
第三十条（节选）　禁止任何单位或个人收购、销售、运输违法采出的矿产品。
直接禁止行为
-/
def check_0f49f4e0d995_30 : Rule := ⟨.direct, "", "", "任何单位或个人收购、销售、运输违法采出的矿产品"⟩
theorem rule_0f49f4e0d995_30 (e : Evidence) :
    review check_0f49f4e0d995_30 e = .conflict ↔ conflictFacts check_0f49f4e0d995_30 e :=
  conflict_iff check_0f49f4e0d995_30 e
example : tests check_0f49f4e0d995_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a266c55e6113c
原文节选
第五十九条（节选）　信用服务机构不得通过虚假宣传、承诺评价等级等方式承揽业务。
直接禁止行为
-/
def check_cce8bf4aba01_59 : Rule := ⟨.direct, "信用服务机构", "", "通过虚假宣传、承诺评价等级等方式承揽业务"⟩
theorem rule_cce8bf4aba01_59 (e : Evidence) :
    review check_cce8bf4aba01_59 e = .conflict ↔ conflictFacts check_cce8bf4aba01_59 e :=
  conflict_iff check_cce8bf4aba01_59 e
example : tests check_cce8bf4aba01_59 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181c839c6e84541
原文节选
第四十七条（节选）　任何组织或者个人未经红十字会授权不得使用红十字标志、名称以及相近似的标志、名称。
须事先办理手续
-/
def check_1228c84fcc44_47 : Rule := ⟨.prior .procedure, "任何组织或者个人未经红十字会授权", "未经红十字会授权", "使用红十字标志、名称以及相近似的标志、名称"⟩
theorem rule_1228c84fcc44_47 (e : Evidence) :
    review check_1228c84fcc44_47 e = .conflict ↔ conflictFacts check_1228c84fcc44_47 e :=
  conflict_iff check_1228c84fcc44_47 e
example : tests check_1228c84fcc44_47 =
    [.conflict, .notTriggered, .conflict, .pending, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817a7ad2e7017a8a208c8a20f0
原文节选
第十八条（节选）　禁止刻划、涂污、损坏遗址、遗迹、纪念设施、代表性实物等红色物质资源。
直接禁止行为
-/
def check_0896c3aaf8a9_18 : Rule := ⟨.direct, "", "", "刻划、涂污、损坏遗址、遗迹、纪念设施、代表性实物等红色物质资源"⟩
theorem rule_0896c3aaf8a9_18 (e : Evidence) :
    review check_0896c3aaf8a9_18 e = .conflict ↔ conflictFacts check_0896c3aaf8a9_18 e :=
  conflict_iff check_0896c3aaf8a9_18 e
example : tests check_0896c3aaf8a9_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817a7ad2e7017a8a208c8a20f0
原文节选
第四十一条（节选）　禁止以歪曲、丑化、亵渎、否定等方式利用红色资源。
直接禁止行为
-/
def check_0896c3aaf8a9_41 : Rule := ⟨.direct, "", "", "以歪曲、丑化、亵渎、否定等方式利用红色资源"⟩
theorem rule_0896c3aaf8a9_41 (e : Evidence) :
    review check_0896c3aaf8a9_41 e = .conflict ↔ conflictFacts check_0896c3aaf8a9_41 e :=
  conflict_iff check_0896c3aaf8a9_41 e
example : tests check_0896c3aaf8a9_41 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省统计管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c90d38070dbc
原文节选
第二十二条（节选）　任何地方、部门、单位的负责人不得对拒绝、抵制篡改统计资料、弄虚作假行为的统计人员进行打击报复。
直接禁止行为
-/
def check_931a7814ace7_22 : Rule := ⟨.direct, "任何地方、部门、单位的负责人", "", "对拒绝、抵制篡改统计资料、弄虚作假行为的统计人员进行打击报复"⟩
theorem rule_931a7814ace7_22 (e : Evidence) :
    review check_931a7814ace7_22 e = .conflict ↔ conflictFacts check_931a7814ace7_22 e :=
  conflict_iff check_931a7814ace7_22 e
example : tests check_931a7814ace7_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601930063dfb64209
原文节选
第二十六条（节选）　禁止无证经营、加工木竹材和收购无证木竹材。
直接禁止行为
-/
def check_1da57659e7a6_26 : Rule := ⟨.direct, "", "", "无证经营、加工木竹材和收购无证木竹材"⟩
theorem rule_1da57659e7a6_26 (e : Evidence) :
    review check_1da57659e7a6_26 e = .conflict ↔ conflictFacts check_1da57659e7a6_26 e :=
  conflict_iff check_1da57659e7a6_26 e
example : tests check_1da57659e7a6_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601930063dfb64209
原文节选
第三十四条（节选）　禁止在25度以上陡坡地、河岸地新开垦种植农作物。
直接禁止行为
-/
def check_1da57659e7a6_34 : Rule := ⟨.direct, "", "", "在25度以上陡坡地、河岸地新开垦种植农作物"⟩
theorem rule_1da57659e7a6_34 (e : Evidence) :
    review check_1da57659e7a6_34 e = .conflict ↔ conflictFacts check_1da57659e7a6_34 e :=
  conflict_iff check_1da57659e7a6_34 e
example : tests check_1da57659e7a6_34 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601930063dfb64209
原文节选
第三十五条（节选）　禁止擅自在林地、草地和园林绿地内取土、采石、开挖、堆积毁坏植被。
擅自行为限制
-/
def check_1da57659e7a6_35 : Rule := ⟨.unilateral, "", "擅自", "在林地、草地和园林绿地内取土、采石、开挖、堆积毁坏植被"⟩
theorem rule_1da57659e7a6_35 (e : Evidence) :
    review check_1da57659e7a6_35 e = .conflict ↔ conflictFacts check_1da57659e7a6_35 e :=
  conflict_iff check_1da57659e7a6_35 e
example : tests check_1da57659e7a6_35 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601930063dfb64209
原文节选
第三十九条（节选）　木竹制品的原材料已提取或者交纳育林费的，在其销售环节中不得再提取或者交纳育林费。
直接禁止行为
-/
def check_1da57659e7a6_39 : Rule := ⟨.direct, "木竹制品的原材料已提取或者交纳育林费的，在其销售环节中", "", "再提取或者交纳育林费"⟩
theorem rule_1da57659e7a6_39 (e : Evidence) :
    review check_1da57659e7a6_39 e = .conflict ↔ conflictFacts check_1da57659e7a6_39 e :=
  conflict_iff check_1da57659e7a6_39 e
example : tests check_1da57659e7a6_39 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601656b05ccb80843
原文节选
第二条（节选）　禁止歧视、侮辱、虐待或者遗弃老年人。
直接禁止行为
-/
def check_8a406e4094cf_2 : Rule := ⟨.direct, "", "", "歧视、侮辱、虐待或者遗弃老年人"⟩
theorem rule_8a406e4094cf_2 (e : Evidence) :
    review check_8a406e4094cf_2 e = .conflict ↔ conflictFacts check_8a406e4094cf_2 e :=
  conflict_iff check_8a406e4094cf_2 e
example : tests check_8a406e4094cf_2 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601656b05ccb80843
原文节选
第十四条（节选）　赡养人不得违背老年人意愿将其与配偶分开赡养。
直接禁止行为
-/
def check_8a406e4094cf_14 : Rule := ⟨.direct, "赡养人", "", "违背老年人意愿将其与配偶分开赡养"⟩
theorem rule_8a406e4094cf_14 (e : Evidence) :
    review check_8a406e4094cf_14 e = .conflict ↔ conflictFacts check_8a406e4094cf_14 e :=
  conflict_iff check_8a406e4094cf_14 e
example : tests check_8a406e4094cf_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f28d543f026b8
原文节选
第六十条（节选）　不得以学费、社会服务收入冲抵生均拨款。
直接禁止行为
-/
def check_3198c03cb11b_60 : Rule := ⟨.direct, "", "", "以学费、社会服务收入冲抵生均拨款"⟩
theorem rule_3198c03cb11b_60 (e : Evidence) :
    review check_3198c03cb11b_60 e = .conflict ↔ conflictFacts check_3198c03cb11b_60 e :=
  conflict_iff check_3198c03cb11b_60 e
example : tests check_3198c03cb11b_60 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166beee68860a39
原文节选
第十九条（节选）　禁止任何人进入自然保护区的核心区。
直接禁止行为
-/
def check_b90efb018fd0_19 : Rule := ⟨.direct, "", "", "任何人进入自然保护区的核心区"⟩
theorem rule_b90efb018fd0_19 (e : Evidence) :
    review check_b90efb018fd0_19 e = .conflict ↔ conflictFacts check_b90efb018fd0_19 e :=
  conflict_iff check_b90efb018fd0_19 e
example : tests check_b90efb018fd0_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166beee68860a39
原文节选
第二十条（节选）　禁止在自然保护区的缓冲区开展旅游和生产经营活动。
直接禁止行为
-/
def check_b90efb018fd0_20 : Rule := ⟨.direct, "", "", "在自然保护区的缓冲区开展旅游和生产经营活动"⟩
theorem rule_b90efb018fd0_20 (e : Evidence) :
    review check_b90efb018fd0_20 e = .conflict ↔ conflictFacts check_b90efb018fd0_20 e :=
  conflict_iff check_b90efb018fd0_20 e
example : tests check_b90efb018fd0_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166beee68860a39
原文节选
第二十一条（节选）　严禁开设与自然保护区保护方向不一致的参观、旅游项目。
直接禁止行为
-/
def check_b90efb018fd0_21 : Rule := ⟨.direct, "", "", "开设与自然保护区保护方向不一致的参观、旅游项目"⟩
theorem rule_b90efb018fd0_21 (e : Evidence) :
    review check_b90efb018fd0_21 e = .conflict ↔ conflictFacts check_b90efb018fd0_21 e :=
  conflict_iff check_b90efb018fd0_21 e
example : tests check_b90efb018fd0_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省蚕种管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166c29d49280b1f
原文节选
第十八条（节选）　原种生产单位对无蚕种生产许可证的单位，不得发放原种。
直接禁止行为
-/
def check_d25c6b33b03c_18 : Rule := ⟨.direct, "原种生产单位对无蚕种生产许可证的单位，", "", "发放原种"⟩
theorem rule_d25c6b33b03c_18 (e : Evidence) :
    review check_d25c6b33b03c_18 e = .conflict ↔ conflictFacts check_d25c6b33b03c_18 e :=
  conflict_iff check_d25c6b33b03c_18 e
example : tests check_d25c6b33b03c_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd661017a74b3843906ee
原文节选
第四十八条（节选）　办理行政执法监督案件不得收取任何费用。
直接禁止行为
-/
def check_1f564556526d_48 : Rule := ⟨.direct, "办理行政执法监督案件", "", "收取任何费用"⟩
theorem rule_1f564556526d_48 (e : Evidence) :
    review check_1f564556526d_48 e = .conflict ↔ conflictFacts check_1f564556526d_48 e :=
  conflict_iff check_1f564556526d_48 e
example : tests check_1f564556526d_48 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d4510374670
原文节选
第十六条（节选）　禁止在赤水河干流和珍稀特有鱼类洄游的主要支流进行水电开发等影响河流自然流淌的工程建设活动。
直接禁止行为
-/
def check_f328f43bb027_16 : Rule := ⟨.direct, "", "", "在赤水河干流和珍稀特有鱼类洄游的主要支流进行水电开发等影响河流自然流淌的工程建设活动"⟩
theorem rule_f328f43bb027_16 (e : Evidence) :
    review check_f328f43bb027_16 e = .conflict ↔ conflictFacts check_f328f43bb027_16 e :=
  conflict_iff check_f328f43bb027_16 e
example : tests check_f328f43bb027_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省道路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820dfe7628a
原文节选
第二十一条（节选）　货物托运人不得在托运普通货物时夹带危险品。
直接禁止行为
-/
def check_64d4165d6897_21 : Rule := ⟨.direct, "货物托运人", "", "在托运普通货物时夹带危险品"⟩
theorem rule_64d4165d6897_21 (e : Evidence) :
    review check_64d4165d6897_21 e = .conflict ↔ conflictFacts check_64d4165d6897_21 e :=
  conflict_iff check_64d4165d6897_21 e
example : tests check_64d4165d6897_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省道路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820dfe7628a
原文节选
第三十八条（节选）　禁止强行搭售保险。
直接禁止行为
-/
def check_64d4165d6897_38 : Rule := ⟨.direct, "", "", "强行搭售保险"⟩
theorem rule_64d4165d6897_38 (e : Evidence) :
    review check_64d4165d6897_38 e = .conflict ↔ conflictFacts check_64d4165d6897_38 e :=
  conflict_iff check_64d4165d6897_38 e
example : tests check_64d4165d6897_38 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省道路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820dfe7628a
原文节选
第四十五条（节选）　机动车驾驶培训机构不得聘用无教练员证的人员从事机动车驾驶培训工作。
直接禁止行为
-/
def check_64d4165d6897_45 : Rule := ⟨.direct, "机动车驾驶培训机构", "", "聘用无教练员证的人员从事机动车驾驶培训工作"⟩
theorem rule_64d4165d6897_45 (e : Evidence) :
    review check_64d4165d6897_45 e = .conflict ↔ conflictFacts check_64d4165d6897_45 e :=
  conflict_iff check_64d4165d6897_45 e
example : tests check_64d4165d6897_45 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省都江堰水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc5c30591ff8
原文节选
第二十一条（节选）　城乡建设不得擅自占用都江堰水利工程渠（河）道或者影响水利工程的安全和运行。
擅自行为限制
-/
def check_5cd03b01ac95_21 : Rule := ⟨.unilateral, "城乡建设", "擅自", "占用都江堰水利工程渠（河）道或者影响水利工程的安全和运行"⟩
theorem rule_5cd03b01ac95_21 (e : Evidence) :
    review check_5cd03b01ac95_21 e = .conflict ↔ conflictFacts check_5cd03b01ac95_21 e :=
  conflict_iff check_5cd03b01ac95_21 e
example : tests check_5cd03b01ac95_21 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省都江堰水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc5c30591ff8
原文节选
第二十六条（节选）　禁止在作为都江堰水利工程饮用水水源的供水渠（河）道和水库设置排污口。
直接禁止行为
-/
def check_5cd03b01ac95_26 : Rule := ⟨.direct, "", "", "在作为都江堰水利工程饮用水水源的供水渠（河）道和水库设置排污口"⟩
theorem rule_5cd03b01ac95_26 (e : Evidence) :
    review check_5cd03b01ac95_26 e = .conflict ↔ conflictFacts check_5cd03b01ac95_26 e :=
  conflict_iff check_5cd03b01ac95_26 e
example : tests check_5cd03b01ac95_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省酒类管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822fae564ff
原文节选
第十六条（节选）　禁止流动销售散装白酒。
直接禁止行为
-/
def check_c970b2b2d406_16 : Rule := ⟨.direct, "", "", "流动销售散装白酒"⟩
theorem rule_c970b2b2d406_16 (e : Evidence) :
    review check_c970b2b2d406_16 e = .conflict ↔ conflictFacts check_c970b2b2d406_16 e :=
  conflict_iff check_c970b2b2d406_16 e
example : tests check_c970b2b2d406_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省酒类管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822fae564ff
原文节选
第二十条（节选）　禁止向未成年人销售酒类。
直接禁止行为
-/
def check_c970b2b2d406_20 : Rule := ⟨.direct, "", "", "向未成年人销售酒类"⟩
theorem rule_c970b2b2d406_20 (e : Evidence) :
    review check_c970b2b2d406_20 e = .conflict ↔ conflictFacts check_c970b2b2d406_20 e :=
  conflict_iff check_c970b2b2d406_20 e
example : tests check_c970b2b2d406_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省野生植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7bf7c47474
原文节选
第八条（节选）　禁止在禁采区、禁采期和封育期内采集省重点保护野生植物。
直接禁止行为
-/
def check_8672e15a2269_8 : Rule := ⟨.direct, "", "", "在禁采区、禁采期和封育期内采集省重点保护野生植物"⟩
theorem rule_8672e15a2269_8 (e : Evidence) :
    review check_8672e15a2269_8 e = .conflict ↔ conflictFacts check_8672e15a2269_8 e :=
  conflict_iff check_8672e15a2269_8 e
example : tests check_8672e15a2269_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省野生植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7bf7c47474
原文节选
第十七条（节选）　对人工培育的重点保护野生植物种源不清和未备案的物种，县级以上地方人民政府野生植物保护主管部门不得在出口环节出具人工种植证明。
直接禁止行为
-/
def check_8672e15a2269_17 : Rule := ⟨.direct, "对人工培育的重点保护野生植物种源不清和未备案的物种，县级以上地方人民政府野生植物保护主管部门", "", "在出口环节出具人工种植证明"⟩
theorem rule_8672e15a2269_17 (e : Evidence) :
    review check_8672e15a2269_17 e = .conflict ↔ conflictFacts check_8672e15a2269_17 e :=
  conflict_iff check_8672e15a2269_17 e
example : tests check_8672e15a2269_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省长江水源涵养保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612880061339e7
原文节选
第十四条（节选）　泥石流、滑坡易发区和崩山危险区，禁止开矿、挖沙、采石。
直接禁止行为
-/
def check_7a3dcbde77b3_14 : Rule := ⟨.direct, "泥石流、滑坡易发区和崩山危险区，", "", "开矿、挖沙、采石"⟩
theorem rule_7a3dcbde77b3_14 (e : Evidence) :
    review check_7a3dcbde77b3_14 e = .conflict ↔ conflictFacts check_7a3dcbde77b3_14 e :=
  conflict_iff check_7a3dcbde77b3_14 e
example : tests check_7a3dcbde77b3_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省长江水源涵养保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612880061339e7
原文节选
第十六条（节选）　不得在四川境内长江流域各江河水源保护区内新建污染水源的工程。
直接禁止行为
-/
def check_7a3dcbde77b3_16 : Rule := ⟨.direct, "", "", "在四川境内长江流域各江河水源保护区内新建污染水源的工程"⟩
theorem rule_7a3dcbde77b3_16 (e : Evidence) :
    review check_7a3dcbde77b3_16 e = .conflict ↔ conflictFacts check_7a3dcbde77b3_16 e :=
  conflict_iff check_7a3dcbde77b3_16 e
example : tests check_7a3dcbde77b3_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省长江防护林体系管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822c8e364c6
原文节选
第三十五条（节选）　禁止在防护林内毁林开荒和毁林采石、采砂、取土。
直接禁止行为
-/
def check_e5ac3e7d973e_35 : Rule := ⟨.direct, "", "", "在防护林内毁林开荒和毁林采石、采砂、取土"⟩
theorem rule_e5ac3e7d973e_35 (e : Evidence) :
    review check_e5ac3e7d973e_35 e = .conflict ↔ conflictFacts check_e5ac3e7d973e_35 e :=
  conflict_iff check_e5ac3e7d973e_35 e
example : tests check_e5ac3e7d973e_35 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省长江防护林体系管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822c8e364c6
原文节选
第三十七条（节选）　新造的水源涵养林、水土保持林、防风固沙林，在五年内禁止剃枝、放牧。
直接禁止行为
-/
def check_e5ac3e7d973e_37 : Rule := ⟨.direct, "新造的水源涵养林、水土保持林、防风固沙林，在五年内", "", "剃枝、放牧"⟩
theorem rule_e5ac3e7d973e_37 (e : Evidence) :
    review check_e5ac3e7d973e_37 e = .conflict ↔ conflictFacts check_e5ac3e7d973e_37 e :=
  conflict_iff check_e5ac3e7d973e_37 e
example : tests check_e5ac3e7d973e_37 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823b5c565d9
原文节选
第六条（节选）　企业制订的劳动规章制度不得与集体合同的规定相抵触。
直接禁止行为
-/
def check_88b13df21348_6 : Rule := ⟨.direct, "企业制订的劳动规章制度", "", "与集体合同的规定相抵触"⟩
theorem rule_88b13df21348_6 (e : Evidence) :
    review check_88b13df21348_6 e = .conflict ↔ conflictFacts check_88b13df21348_6 e :=
  conflict_iff check_88b13df21348_6 e
example : tests check_88b13df21348_6 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省非税收入征收管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128248ca366ce
原文节选
第二十六条（节选）　非税收入由省人民政府及其财政部门按照统筹平衡、成本补偿和事权与财权相匹配的原则确定分成比例，任何部门和单位不得擅自对非税收入实行分成。
擅自行为限制
-/
def check_9285a0a8458d_26 : Rule := ⟨.unilateral, "非税收入由省人民政府及其财政部门按照统筹平衡、成本补偿和事权与财权相匹配的原则确定分成比例，任何部门和单位", "擅自", "对非税收入实行分成"⟩
theorem rule_9285a0a8458d_26 (e : Evidence) :
    review check_9285a0a8458d_26 e = .conflict ↔ conflictFacts check_9285a0a8458d_26 e :=
  conflict_iff check_9285a0a8458d_26 e
example : tests check_9285a0a8458d_26 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省非税收入征收管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128248ca366ce
原文节选
第二十九条（节选）　定点印制企业不得向财政部门以外的任何单位和个人提供财政票据。
直接禁止行为
-/
def check_9285a0a8458d_29 : Rule := ⟨.direct, "定点印制企业", "", "向财政部门以外的任何单位和个人提供财政票据"⟩
theorem rule_9285a0a8458d_29 (e : Evidence) :
    review check_9285a0a8458d_29 e = .conflict ↔ conflictFacts check_9285a0a8458d_29 e :=
  conflict_iff check_9285a0a8458d_29 e
example : tests check_9285a0a8458d_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7c4af3487a
原文节选
第十条（节选）　新设立的风景名胜区与自然保护区不得重合或者交叉；
直接禁止行为
-/
def check_176ca4b79cef_10 : Rule := ⟨.direct, "新设立的风景名胜区与自然保护区", "", "重合或者交叉"⟩
theorem rule_176ca4b79cef_10 (e : Evidence) :
    review check_176ca4b79cef_10 e = .conflict ↔ conflictFacts check_176ca4b79cef_10 e :=
  conflict_iff check_176ca4b79cef_10 e
example : tests check_176ca4b79cef_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7c4af3487a
原文节选
第二十二条（节选）　禁止出租、出让风景名胜资源和风景名胜区。
直接禁止行为
-/
def check_176ca4b79cef_22 : Rule := ⟨.direct, "", "", "出租、出让风景名胜资源和风景名胜区"⟩
theorem rule_176ca4b79cef_22 (e : Evidence) :
    review check_176ca4b79cef_22 e = .conflict ↔ conflictFacts check_176ca4b79cef_22 e :=
  conflict_iff check_176ca4b79cef_22 e
example : tests check_176ca4b79cef_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7c4af3487a
原文节选
第四十三条（节选）　取得风景名胜区项目经营的单位和个人，不得改变或者超过合同约定的经营地点、范围、期限和收费标准等进行经营；
直接禁止行为
-/
def check_176ca4b79cef_43 : Rule := ⟨.direct, "取得风景名胜区项目经营的单位和个人，", "", "改变或者超过合同约定的经营地点、范围、期限和收费标准等进行经营"⟩
theorem rule_176ca4b79cef_43 (e : Evidence) :
    review check_176ca4b79cef_43 e = .conflict ↔ conflictFacts check_176ca4b79cef_43 e :=
  conflict_iff check_176ca4b79cef_43 e
example : tests check_176ca4b79cef_43 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b84da9a5fe6
原文节选
第二十一条（节选）　散装白酒不得与工业酒精、醇基液体燃料等易误食物质在同一经营场所贮存、销售。
直接禁止行为
-/
def check_d040942681ff_21 : Rule := ⟨.direct, "散装白酒", "", "与工业酒精、醇基液体燃料等易误食物质在同一经营场所贮存、销售"⟩
theorem rule_d040942681ff_21 (e : Evidence) :
    review check_d040942681ff_21 e = .conflict ↔ conflictFacts check_d040942681ff_21 e :=
  conflict_iff check_d040942681ff_21 e
example : tests check_d040942681ff_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省饮用水水源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d7604393e40
原文节选
第十六条（节选）　在地表水饮用水水源保护区内，禁止设置排污口。
直接禁止行为
-/
def check_9a7ad601dfb4_16 : Rule := ⟨.direct, "在地表水饮用水水源保护区内，", "", "设置排污口"⟩
theorem rule_9a7ad601dfb4_16 (e : Evidence) :
    review check_9a7ad601dfb4_16 e = .conflict ↔ conflictFacts check_9a7ad601dfb4_16 e :=
  conflict_iff check_9a7ad601dfb4_16 e
example : tests check_9a7ad601dfb4_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省饮用水水源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d7604393e40
原文节选
第二十条（节选）　在地下水饮用水水源保护区内，禁止设置排污口。
直接禁止行为
-/
def check_9a7ad601dfb4_20 : Rule := ⟨.direct, "在地下水饮用水水源保护区内，", "", "设置排污口"⟩
theorem rule_9a7ad601dfb4_20 (e : Evidence) :
    review check_9a7ad601dfb4_20 e = .conflict ↔ conflictFacts check_9a7ad601dfb4_20 e :=
  conflict_iff check_9a7ad601dfb4_20 e
example : tests check_9a7ad601dfb4_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fb9201835a04370141bf
原文节选
第八条（节选）　任何单位和个人都有爱护高速公路及其附属设施的义务，不得破坏、损坏、非法占用或者非法利用高速公路、高速公路用地和高速公路附属设施。
直接禁止行为
-/
def check_e5669cdbddaf_8 : Rule := ⟨.direct, "任何单位和个人都有爱护高速公路及其附属设施的义务，", "", "破坏、损坏、非法占用或者非法利用高速公路、高速公路用地和高速公路附属设施"⟩
theorem rule_e5669cdbddaf_8 (e : Evidence) :
    review check_e5669cdbddaf_8 e = .conflict ↔ conflictFacts check_e5669cdbddaf_8 e :=
  conflict_iff check_e5669cdbddaf_8 e
example : tests check_e5669cdbddaf_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fb9201835a04370141bf
原文节选
第三十九条（节选）　在高速公路建筑控制区内禁止设置广告牌等非交通标志标牌。
直接禁止行为
-/
def check_e5669cdbddaf_39 : Rule := ⟨.direct, "在高速公路建筑控制区内", "", "设置广告牌等非交通标志标牌"⟩
theorem rule_e5669cdbddaf_39 (e : Evidence) :
    review check_e5669cdbddaf_39 e = .conflict ↔ conflictFacts check_e5669cdbddaf_39 e :=
  conflict_iff check_e5669cdbddaf_39 e
example : tests check_e5669cdbddaf_39 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
