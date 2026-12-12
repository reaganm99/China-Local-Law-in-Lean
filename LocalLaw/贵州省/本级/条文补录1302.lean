import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《贵州省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d597631493
原文节选
第四条（节选）　禁止以科普为名传播不健康、不文明的生活方式和有损社会公共利益的内容。
直接禁止行为
-/
def check_6256590e2fc5_4 : Rule := ⟨.direct, "", "", "以科普为名传播不健康、不文明的生活方式和有损社会公共利益的内容"⟩
theorem rule_6256590e2fc5_4 (e : Evidence) :
    review check_6256590e2fc5_4 e = .conflict ↔ conflictFacts check_6256590e2fc5_4 e :=
  conflict_iff check_6256590e2fc5_4 e
example : tests check_6256590e2fc5_4 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省红枫湖百花湖水资源环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ae337935f0d
原文节选
第十四条（节选）　禁止在两湖饮用水水源准保护区建设外排废水含磷、氨氮、氟化物、重金属和持久性有机污染物的工业项目。
直接禁止行为
-/
def check_cc8208665eda_14 : Rule := ⟨.direct, "", "", "在两湖饮用水水源准保护区建设外排废水含磷、氨氮、氟化物、重金属和持久性有机污染物的工业项目"⟩
theorem rule_cc8208665eda_14 (e : Evidence) :
    review check_cc8208665eda_14 e = .conflict ↔ conflictFacts check_cc8208665eda_14 e :=
  conflict_iff check_cc8208665eda_14 e
example : tests check_cc8208665eda_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省红枫湖百花湖水资源环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ae337935f0d
原文节选
第十五条（节选）　禁止无证排放。
直接禁止行为
-/
def check_cc8208665eda_15 : Rule := ⟨.direct, "", "", "无证排放"⟩
theorem rule_cc8208665eda_15 (e : Evidence) :
    review check_cc8208665eda_15 e = .conflict ↔ conflictFacts check_cc8208665eda_15 e :=
  conflict_iff check_cc8208665eda_15 e
example : tests check_cc8208665eda_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省红枫湖百花湖水资源环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ae337935f0d
原文节选
第二十条（节选）　禁止通过暗管、渗井、渗坑、灌注、裂隙、溶洞、篡改或者伪造监测数据、以逃避现场检查为目的的临时停产、非紧急情况下开启应急排放通道、不正常运行污染防治设施等逃避监管的方式排放污染物。
直接禁止行为
-/
def check_cc8208665eda_20 : Rule := ⟨.direct, "", "", "通过暗管、渗井、渗坑、灌注、裂隙、溶洞、篡改或者伪造监测数据、以逃避现场检查为目的的临时停产、非紧急情况下开启应急排放通道、不正常运行污染防治设施等逃避监管的方式排放污染物"⟩
theorem rule_cc8208665eda_20 (e : Evidence) :
    review check_cc8208665eda_20 e = .conflict ↔ conflictFacts check_cc8208665eda_20 e :=
  conflict_iff check_cc8208665eda_20 e
example : tests check_cc8208665eda_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省红枫湖百花湖水资源环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ae337935f0d
原文节选
第二十一条（节选）　禁止在两湖水资源环境保护范围内围湖造田、围湖养殖及其他缩小两湖库容的行为。
直接禁止行为
-/
def check_cc8208665eda_21 : Rule := ⟨.direct, "", "", "在两湖水资源环境保护范围内围湖造田、围湖养殖及其他缩小两湖库容的行为"⟩
theorem rule_cc8208665eda_21 (e : Evidence) :
    review check_cc8208665eda_21 e = .conflict ↔ conflictFacts check_cc8208665eda_21 e :=
  conflict_iff check_cc8208665eda_21 e
example : tests check_cc8208665eda_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省统计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b707b6e6e
原文节选
第十三条（节选）　下级地方统计调查项目不得与上级地方统计调查项目重复、矛盾。
直接禁止行为
-/
def check_5cb2b48239ab_13 : Rule := ⟨.direct, "下级地方统计调查项目", "", "与上级地方统计调查项目重复、矛盾"⟩
theorem rule_5cb2b48239ab_13 (e : Evidence) :
    review check_5cb2b48239ab_13 e = .conflict ↔ conflictFacts check_5cb2b48239ab_13 e :=
  conflict_iff check_5cb2b48239ab_13 e
example : tests check_5cb2b48239ab_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e3cf54ea6
原文节选
第三条（节选）　禁止歧视、侮辱、虐待或者遗弃老年人。
直接禁止行为
-/
def check_cf0eaed83d48_3 : Rule := ⟨.direct, "", "", "歧视、侮辱、虐待或者遗弃老年人"⟩
theorem rule_cf0eaed83d48_3 (e : Evidence) :
    review check_cf0eaed83d48_3 e = .conflict ↔ conflictFacts check_cf0eaed83d48_3 e :=
  conflict_iff check_cf0eaed83d48_3 e
example : tests check_cf0eaed83d48_3 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32909a719eb
原文节选
第十七条（节选）　鼓励使用先进的节水技术、工艺、设备和产品，禁止生产、进口、销售、使用国家列入淘汰名录的节水技术、工艺、设备和产品。
直接禁止行为
-/
def check_ee156d4894e9_17 : Rule := ⟨.direct, "鼓励使用先进的节水技术、工艺、设备和产品，", "", "生产、进口、销售、使用国家列入淘汰名录的节水技术、工艺、设备和产品"⟩
theorem rule_ee156d4894e9_17 (e : Evidence) :
    review check_ee156d4894e9_17 e = .conflict ↔ conflictFacts check_ee156d4894e9_17 e :=
  conflict_iff check_ee156d4894e9_17 e
example : tests check_ee156d4894e9_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05adf4c915ed5
原文节选
第十八条（节选）　节能服务机构不得提供虚假信息。
直接禁止行为
-/
def check_ff441e9bcb99_18 : Rule := ⟨.direct, "节能服务机构", "", "提供虚假信息"⟩
theorem rule_ff441e9bcb99_18 (e : Evidence) :
    review check_ff441e9bcb99_18 e = .conflict ↔ conflictFacts check_ff441e9bcb99_18 e :=
  conflict_iff check_ff441e9bcb99_18 e
example : tests check_ff441e9bcb99_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d071a1cbd
原文节选
第十二条（节选）　禁止销售未标明净含量的定量包装商品。
直接禁止行为
-/
def check_ecb8dece76b6_12 : Rule := ⟨.direct, "", "", "销售未标明净含量的定量包装商品"⟩
theorem rule_ecb8dece76b6_12 (e : Evidence) :
    review check_ecb8dece76b6_12 e = .conflict ↔ conflictFacts check_ecb8dece76b6_12 e :=
  conflict_iff check_ecb8dece76b6_12 e
example : tests check_ecb8dece76b6_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05aea64f81575
原文节选
第四十九条（节选）　禁止在赤水河流域进行水电开发、拦河筑坝等影响河流自然流淌的工程建设活动。
直接禁止行为
-/
def check_346715be7abf_49 : Rule := ⟨.direct, "", "", "在赤水河流域进行水电开发、拦河筑坝等影响河流自然流淌的工程建设活动"⟩
theorem rule_346715be7abf_49 (e : Evidence) :
    review check_346715be7abf_49 e = .conflict ↔ conflictFacts check_346715be7abf_49 e :=
  conflict_iff check_346715be7abf_49 e
example : tests check_346715be7abf_49 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05aea64f81575
原文节选
第五十条（节选）　禁止在赤水河流域河道管理范围内从事采砂、开矿活动。
直接禁止行为
-/
def check_346715be7abf_50 : Rule := ⟨.direct, "", "", "在赤水河流域河道管理范围内从事采砂、开矿活动"⟩
theorem rule_346715be7abf_50 (e : Evidence) :
    review check_346715be7abf_50 e = .conflict ↔ conflictFacts check_346715be7abf_50 e :=
  conflict_iff check_346715be7abf_50 e
example : tests check_346715be7abf_50 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05aea64f81575
原文节选
第五十八条（节选）　禁止因商业开发拆除、迁移不可移动文化遗产或者改变其风貌。
直接禁止行为
-/
def check_346715be7abf_58 : Rule := ⟨.direct, "", "", "因商业开发拆除、迁移不可移动文化遗产或者改变其风貌"⟩
theorem rule_346715be7abf_58 (e : Evidence) :
    review check_346715be7abf_58 e = .conflict ↔ conflictFacts check_346715be7abf_58 e :=
  conflict_iff check_346715be7abf_58 e
example : tests check_346715be7abf_58 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省赤水河流域酱香型白酒生产环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ae3f52c1506
原文节选
第二十四条（节选）　禁止直接或者间接添加食用酒精。
直接禁止行为
-/
def check_8d2333d41077_24 : Rule := ⟨.direct, "", "", "直接或者间接添加食用酒精"⟩
theorem rule_8d2333d41077_24 (e : Evidence) :
    review check_8d2333d41077_24 e = .conflict ↔ conflictFacts check_8d2333d41077_24 e :=
  conflict_iff check_8d2333d41077_24 e
example : tests check_8d2333d41077_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省赤水河流域酱香型白酒生产环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ae3f52c1506
原文节选
第三十七条（节选）　列入严格管控类农用地的地块，不得直接用于赤水河流域酱香型白酒原料、辅料种植。
直接禁止行为
-/
def check_8d2333d41077_37 : Rule := ⟨.direct, "列入严格管控类农用地的地块，", "", "直接用于赤水河流域酱香型白酒原料、辅料种植"⟩
theorem rule_8d2333d41077_37 (e : Evidence) :
    review check_8d2333d41077_37 e = .conflict ↔ conflictFacts check_8d2333d41077_37 e :=
  conflict_iff check_8d2333d41077_37 e
example : tests check_8d2333d41077_37 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d11636d971c55
原文节选
第十条（节选）　机动车驾驶人在实习期内，不得驾驶接送幼儿园儿童、中小学校学生的专车。
直接禁止行为
-/
def check_38af5d638033_10 : Rule := ⟨.direct, "机动车驾驶人在实习期内，", "", "驾驶接送幼儿园儿童、中小学校学生的专车"⟩
theorem rule_38af5d638033_10 (e : Evidence) :
    review check_38af5d638033_10 e = .conflict ↔ conflictFacts check_38af5d638033_10 e :=
  conflict_iff check_38af5d638033_10 e
example : tests check_38af5d638033_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d11636d971c55
原文节选
第二十五条（节选）　禁止占用道路从事集市贸易、摆摊设点、打谷晒粮等妨碍交通安全的行为。
直接禁止行为
-/
def check_38af5d638033_25 : Rule := ⟨.direct, "", "", "占用道路从事集市贸易、摆摊设点、打谷晒粮等妨碍交通安全的行为"⟩
theorem rule_38af5d638033_25 (e : Evidence) :
    review check_38af5d638033_25 e = .conflict ↔ conflictFacts check_38af5d638033_25 e :=
  conflict_iff check_38af5d638033_25 e
example : tests check_38af5d638033_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d11636d971c55
原文节选
第三十二条（节选）　禁止大、中型营运性客运车辆在22时至次日6时通行三级以下道路。
直接禁止行为
-/
def check_38af5d638033_32 : Rule := ⟨.direct, "", "", "大、中型营运性客运车辆在22时至次日6时通行三级以下道路"⟩
theorem rule_38af5d638033_32 (e : Evidence) :
    review check_38af5d638033_32 e = .conflict ↔ conflictFacts check_38af5d638033_32 e :=
  conflict_iff check_38af5d638033_32 e
example : tests check_38af5d638033_32 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d11636d971c55
原文节选
第三十八条（节选）　拖拉机、电瓶车、轮式专用机械车以及其他设计最高车速低于每小时60公里的机动车，不得进入高等级公路。
直接禁止行为
-/
def check_38af5d638033_38 : Rule := ⟨.direct, "拖拉机、电瓶车、轮式专用机械车以及其他设计最高车速低于每小时60公里的机动车，", "", "进入高等级公路"⟩
theorem rule_38af5d638033_38 (e : Evidence) :
    review check_38af5d638033_38 e = .conflict ↔ conflictFacts check_38af5d638033_38 e :=
  conflict_iff check_38af5d638033_38 e
example : tests check_38af5d638033_38 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d11636d971c55
原文节选
第四十一条（节选）　禁止机动车在高等级公路上上下乘客、装卸货物。
直接禁止行为
-/
def check_38af5d638033_41 : Rule := ⟨.direct, "", "", "机动车在高等级公路上上下乘客、装卸货物"⟩
theorem rule_38af5d638033_41 (e : Evidence) :
    review check_38af5d638033_41 e = .conflict ↔ conflictFacts check_38af5d638033_41 e :=
  conflict_iff check_38af5d638033_41 e
example : tests check_38af5d638033_41 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d11636d971c55
原文节选
第四十二条（节选）　禁止在高等级公路行车道上修理车辆。
直接禁止行为
-/
def check_38af5d638033_42 : Rule := ⟨.direct, "", "", "在高等级公路行车道上修理车辆"⟩
theorem rule_38af5d638033_42 (e : Evidence) :
    review check_38af5d638033_42 e = .conflict ↔ conflictFacts check_38af5d638033_42 e :=
  conflict_iff check_38af5d638033_42 e
example : tests check_38af5d638033_42 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d1164fff41c67
原文节选
第十二条（节选）　鼓励发展旅游客运，任何单位和个人不得封锁旅游客运市场。
直接禁止行为
-/
def check_af7c70afe5e8_12 : Rule := ⟨.direct, "鼓励发展旅游客运，任何单位和个人", "", "封锁旅游客运市场"⟩
theorem rule_af7c70afe5e8_12 (e : Evidence) :
    review check_af7c70afe5e8_12 e = .conflict ↔ conflictFacts check_af7c70afe5e8_12 e :=
  conflict_iff check_af7c70afe5e8_12 e
example : tests check_af7c70afe5e8_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d1164fff41c67
原文节选
第三十八条（节选）　禁止非法转让、出租道路运输经营许可证、道路运输证、从业资格证、客运标志牌。
直接禁止行为
-/
def check_af7c70afe5e8_38 : Rule := ⟨.direct, "", "", "非法转让、出租道路运输经营许可证、道路运输证、从业资格证、客运标志牌"⟩
theorem rule_af7c70afe5e8_38 (e : Evidence) :
    review check_af7c70afe5e8_38 e = .conflict ↔ conflictFacts check_af7c70afe5e8_38 e :=
  conflict_iff check_af7c70afe5e8_38 e
example : tests check_af7c70afe5e8_38 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b11d604a61f61
原文节选
第十条（节选）　按照批准的规划修建的邮政设施，不得改变其使用性质。
直接禁止行为
-/
def check_9f258ebe6e1e_10 : Rule := ⟨.direct, "按照批准的规划修建的邮政设施，", "", "改变其使用性质"⟩
theorem rule_9f258ebe6e1e_10 (e : Evidence) :
    review check_9f258ebe6e1e_10 e = .conflict ↔ conflictFacts check_9f258ebe6e1e_10 e :=
  conflict_iff check_9f258ebe6e1e_10 e
example : tests check_9f258ebe6e1e_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b11d604a61f61
原文节选
第四十条（节选）　快件运输专用车辆不得用于运递快件以外的其他用途。
直接禁止行为
-/
def check_9f258ebe6e1e_40 : Rule := ⟨.direct, "快件运输专用车辆", "", "用于运递快件以外的其他用途"⟩
theorem rule_9f258ebe6e1e_40 (e : Evidence) :
    review check_9f258ebe6e1e_40 e = .conflict ↔ conflictFacts check_9f258ebe6e1e_40 e :=
  conflict_iff check_9f258ebe6e1e_40 e
example : tests check_9f258ebe6e1e_40 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b117ec9357d72
原文节选
第二十六条（节选）　禁止违法捡拾、采集或者毁坏野生动物蛋（卵）、巢。
直接禁止行为
-/
def check_e5c89c2fbe26_26 : Rule := ⟨.direct, "", "", "违法捡拾、采集或者毁坏野生动物蛋（卵）、巢"⟩
theorem rule_e5c89c2fbe26_26 (e : Evidence) :
    review check_e5c89c2fbe26_26 e = .conflict ↔ conflictFacts check_e5c89c2fbe26_26 e :=
  conflict_iff check_e5c89c2fbe26_26 e
example : tests check_e5c89c2fbe26_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省长征国家文化公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd480b017ce913fb633634
原文节选
第三十五条（节选）　禁止歪曲、丑化、亵渎、虚构、否定长征历史和长征精神以及相关人物、英雄烈士、事件。
直接禁止行为
-/
def check_19b0f537fac5_35 : Rule := ⟨.direct, "", "", "歪曲、丑化、亵渎、虚构、否定长征历史和长征精神以及相关人物、英雄烈士、事件"⟩
theorem rule_19b0f537fac5_35 (e : Evidence) :
    review check_19b0f537fac5_35 e = .conflict ↔ conflictFacts check_19b0f537fac5_35 e :=
  conflict_iff check_19b0f537fac5_35 e
example : tests check_19b0f537fac5_35 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省长征国家文化公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd480b017ce913fb633634
原文节选
第四十六条（节选）　禁止在长征国家文化公园文物保护单位及其附属设施、长征纪念设施上刻划、涂抹、张贴广告。
直接禁止行为
-/
def check_19b0f537fac5_46 : Rule := ⟨.direct, "", "", "在长征国家文化公园文物保护单位及其附属设施、长征纪念设施上刻划、涂抹、张贴广告"⟩
theorem rule_19b0f537fac5_46 (e : Evidence) :
    review check_19b0f537fac5_46 e = .conflict ↔ conflictFacts check_19b0f537fac5_46 e :=
  conflict_iff check_19b0f537fac5_46 e
example : tests check_19b0f537fac5_46 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省防洪条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf86a960549f
原文节选
第十五条（节选）　禁止任何单位和个人破坏、侵占、损毁堤防、护岸、闸坝、排涝泵站、排洪渠系等防洪排涝工程和防汛、气象、水文、通信等设施以及防汛备用器材、物料。
直接禁止行为
-/
def check_a817a50ad380_15 : Rule := ⟨.direct, "", "", "任何单位和个人破坏、侵占、损毁堤防、护岸、闸坝、排涝泵站、排洪渠系等防洪排涝工程和防汛、气象、水文、通信等设施以及防汛备用器材、物料"⟩
theorem rule_a817a50ad380_15 (e : Evidence) :
    review check_a817a50ad380_15 e = .conflict ↔ conflictFacts check_a817a50ad380_15 e :=
  conflict_iff check_a817a50ad380_15 e
example : tests check_a817a50ad380_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf8414875427
原文节选
第十三条（节选）　任何单位和个人不得编造、传播地震谣言；
直接禁止行为
-/
def check_b1002372d816_13 : Rule := ⟨.direct, "任何单位和个人", "", "编造、传播地震谣言"⟩
theorem rule_b1002372d816_13 (e : Evidence) :
    review check_b1002372d816_13 e = .conflict ↔ conflictFacts check_b1002372d816_13 e :=
  conflict_iff check_b1002372d816_13 e
example : tests check_b1002372d816_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c1b766f2b
原文节选
第三十二条（节选）　文化生态保护区内与非物质文化遗产相关的建（构）筑物、场所、遗迹等不得擅自修缮、改造；
擅自行为限制
-/
def check_7fb59c48724e_32 : Rule := ⟨.unilateral, "文化生态保护区内与非物质文化遗产相关的建（构）筑物、场所、遗迹等", "擅自", "修缮、改造"⟩
theorem rule_7fb59c48724e_32 (e : Evidence) :
    review check_7fb59c48724e_32 e = .conflict ↔ conflictFacts check_7fb59c48724e_32 e :=
  conflict_iff check_7fb59c48724e_32 e
example : tests check_7fb59c48724e_32 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ced5d5c3b748f
原文节选
第四十三条（节选）　划定的临时区域（点）和固定时段不得影响安全、交通、市容等。
直接禁止行为
-/
def check_fe71c29d6ed8_43 : Rule := ⟨.direct, "划定的临时区域（点）和固定时段", "", "影响安全、交通、市容等"⟩
theorem rule_fe71c29d6ed8_43 (e : Evidence) :
    review check_fe71c29d6ed8_43 e = .conflict ↔ conflictFacts check_fe71c29d6ed8_43 e :=
  conflict_iff check_fe71c29d6ed8_43 e
example : tests check_fe71c29d6ed8_43 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省食盐管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c637a7976fb6
原文节选
第十四条（节选）　禁止将食盐与有毒有害物质同载运输或者混合存储。
直接禁止行为
-/
def check_573fc46674df_14 : Rule := ⟨.direct, "", "", "将食盐与有毒有害物质同载运输或者混合存储"⟩
theorem rule_573fc46674df_14 (e : Evidence) :
    review check_573fc46674df_14 e = .conflict ↔ conflictFacts check_573fc46674df_14 e :=
  conflict_iff check_573fc46674df_14 e
example : tests check_573fc46674df_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省食盐管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c637a7976fb6
原文节选
第十五条（节选）　禁止将工业用盐、饲料添加剂氯化钠和其他非食用盐作为食盐进行销售。
直接禁止行为
-/
def check_573fc46674df_15 : Rule := ⟨.direct, "", "", "将工业用盐、饲料添加剂氯化钠和其他非食用盐作为食盐进行销售"⟩
theorem rule_573fc46674df_15 (e : Evidence) :
    review check_573fc46674df_15 e = .conflict ↔ conflictFacts check_573fc46674df_15 e :=
  conflict_iff check_573fc46674df_15 e
example : tests check_573fc46674df_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1167b31a1173
原文节选
第三十二条（节选）　禁止擅自在中型以上高速公路桥梁跨越的河道上下游各一千米范围内抽取地下水、架设浮桥以及修建其他危及高速公路桥梁安全的设施。
擅自行为限制
-/
def check_286b61528f3a_32 : Rule := ⟨.unilateral, "", "擅自", "在中型以上高速公路桥梁跨越的河道上下游各一千米范围内抽取地下水、架设浮桥以及修建其他危及高速公路桥梁安全的设施"⟩
theorem rule_286b61528f3a_32 (e : Evidence) :
    review check_286b61528f3a_32 e = .conflict ↔ conflictFacts check_286b61528f3a_32 e :=
  conflict_iff check_286b61528f3a_32 e
example : tests check_286b61528f3a_32 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1167b31a1173
原文节选
第三十四条（节选）　禁止利用高速公路桥梁进行牵拉、吊装等危及高速公路桥梁安全的施工作业。
直接禁止行为
-/
def check_286b61528f3a_34 : Rule := ⟨.direct, "", "", "利用高速公路桥梁进行牵拉、吊装等危及高速公路桥梁安全的施工作业"⟩
theorem rule_286b61528f3a_34 (e : Evidence) :
    review check_286b61528f3a_34 e = .conflict ↔ conflictFacts check_286b61528f3a_34 e :=
  conflict_iff check_286b61528f3a_34 e
example : tests check_286b61528f3a_34 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1167b31a1173
原文节选
第三十九条（节选）　禁止租借、转让或者使用伪造、变造的超限运输车辆通行证。
直接禁止行为
-/
def check_286b61528f3a_39 : Rule := ⟨.direct, "", "", "租借、转让或者使用伪造、变造的超限运输车辆通行证"⟩
theorem rule_286b61528f3a_39 (e : Evidence) :
    review check_286b61528f3a_39 e = .conflict ↔ conflictFacts check_286b61528f3a_39 e :=
  conflict_iff check_286b61528f3a_39 e
example : tests check_286b61528f3a_39 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1167b31a1173
原文节选
第四十四条（节选）　禁止在收费站安全岛通道前后二百米以内从事与高速公路管理、服务和交纳车辆通行费无关的活动。
直接禁止行为
-/
def check_286b61528f3a_44 : Rule := ⟨.direct, "", "", "在收费站安全岛通道前后二百米以内从事与高速公路管理、服务和交纳车辆通行费无关的活动"⟩
theorem rule_286b61528f3a_44 (e : Evidence) :
    review check_286b61528f3a_44 e = .conflict ↔ conflictFacts check_286b61528f3a_44 e :=
  conflict_iff check_286b61528f3a_44 e
example : tests check_286b61528f3a_44 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
