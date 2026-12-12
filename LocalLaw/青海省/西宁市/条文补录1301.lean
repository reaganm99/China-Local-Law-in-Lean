import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《西宁市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3197ec77157f
原文节选
第十七条（节选）　城市市区和县人民政府所在城镇内，个人不得饲养烈性犬只、大型犬只。
直接禁止行为
-/
def check_b4919a16664c_17 : Rule := ⟨.direct, "城市市区和县人民政府所在城镇内，个人", "", "饲养烈性犬只、大型犬只"⟩
theorem rule_b4919a16664c_17 (e : Evidence) :
    review check_b4919a16664c_17 e = .conflict ↔ conflictFacts check_b4919a16664c_17 e :=
  conflict_iff check_b4919a16664c_17 e
example : tests check_b4919a16664c_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西宁市南北山绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f401537f76e2
原文节选
第二十九条（节选）　南北山绿化规划区域内严禁采矿、挖砂、取土和堆放渣土；
直接禁止行为
-/
def check_313ea1f1c963_29 : Rule := ⟨.direct, "南北山绿化规划区域内", "", "采矿、挖砂、取土和堆放渣土"⟩
theorem rule_313ea1f1c963_29 (e : Evidence) :
    review check_313ea1f1c963_29 e = .conflict ↔ conflictFacts check_313ea1f1c963_29 e :=
  conflict_iff check_313ea1f1c963_29 e
example : tests check_313ea1f1c963_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西宁市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a18bd9a6181729
原文节选
第十四条（节选）　禁止在商业经营活动中使用高音广播喇叭或者采用其他持续反复发出高噪声的方法进行广告宣传。
直接禁止行为
-/
def check_c2cb99ba4d3c_14 : Rule := ⟨.direct, "", "", "在商业经营活动中使用高音广播喇叭或者采用其他持续反复发出高噪声的方法进行广告宣传"⟩
theorem rule_c2cb99ba4d3c_14 (e : Evidence) :
    review check_c2cb99ba4d3c_14 e = .conflict ↔ conflictFacts check_c2cb99ba4d3c_14 e :=
  conflict_iff check_c2cb99ba4d3c_14 e
example : tests check_c2cb99ba4d3c_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西宁市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f3fef06e76d1
原文节选
第十六条（节选）　在城市总体规划、镇总体规划确定的建设用地范围以外，不得设立城市新区和各类开发区。
直接禁止行为
-/
def check_162beafa22b5_16 : Rule := ⟨.direct, "在城市总体规划、镇总体规划确定的建设用地范围以外，", "", "设立城市新区和各类开发区"⟩
theorem rule_162beafa22b5_16 (e : Evidence) :
    review check_162beafa22b5_16 e = .conflict ↔ conflictFacts check_162beafa22b5_16 e :=
  conflict_iff check_162beafa22b5_16 e
example : tests check_162beafa22b5_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西宁市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196cda5087c3883
原文节选
第十五条（节选）　未依法进行环境影响评价或者环境影响评价审查未通过的建设项目，不得开工建设。
直接禁止行为
-/
def check_28e72d5853b2_15 : Rule := ⟨.direct, "未依法进行环境影响评价或者环境影响评价审查未通过的建设项目，", "", "开工建设"⟩
theorem rule_28e72d5853b2_15 (e : Evidence) :
    review check_28e72d5853b2_15 e = .conflict ↔ conflictFacts check_28e72d5853b2_15 e :=
  conflict_iff check_28e72d5853b2_15 e
example : tests check_28e72d5853b2_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西宁市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196cda5087c3883
原文节选
第二十八条（节选）　在禁燃区内，禁止销售、燃用高污染燃料。
直接禁止行为
-/
def check_28e72d5853b2_28 : Rule := ⟨.direct, "在禁燃区内，", "", "销售、燃用高污染燃料"⟩
theorem rule_28e72d5853b2_28 (e : Evidence) :
    review check_28e72d5853b2_28 e = .conflict ↔ conflictFacts check_28e72d5853b2_28 e :=
  conflict_iff check_28e72d5853b2_28 e
example : tests check_28e72d5853b2_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西宁市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196cda5087c3883
原文节选
第二十九条（节选）　本市行政区域内禁止销售和使用不符合标准的燃煤及其制品。
直接禁止行为
-/
def check_28e72d5853b2_29 : Rule := ⟨.direct, "本市行政区域内", "", "销售和使用不符合标准的燃煤及其制品"⟩
theorem rule_28e72d5853b2_29 (e : Evidence) :
    review check_28e72d5853b2_29 e = .conflict ↔ conflictFacts check_28e72d5853b2_29 e :=
  conflict_iff check_28e72d5853b2_29 e
example : tests check_28e72d5853b2_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西宁市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196cda5087c3883
原文节选
第五十三条（节选）　城市建成区的居民住宅楼内、未配套设立专用烟道的商住综合楼、商住综合楼内与居住层相邻的商业楼层内，禁止新建、改建、扩建产生油烟及热污染的餐饮、洗浴等服务经营场所。
直接禁止行为
-/
def check_28e72d5853b2_53 : Rule := ⟨.direct, "城市建成区的居民住宅楼内、未配套设立专用烟道的商住综合楼、商住综合楼内与居住层相邻的商业楼层内，", "", "新建、改建、扩建产生油烟及热污染的餐饮、洗浴等服务经营场所"⟩
theorem rule_28e72d5853b2_53 (e : Evidence) :
    review check_28e72d5853b2_53 e = .conflict ↔ conflictFacts check_28e72d5853b2_53 e :=
  conflict_iff check_28e72d5853b2_53 e
example : tests check_28e72d5853b2_53 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西宁市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179cba99dde12fa
原文节选
第十七条（节选）　临街建筑物的露台和窗外不得堆放、吊挂危害安全或有碍市容的物品。
直接禁止行为
-/
def check_c1b654bc03ab_17 : Rule := ⟨.direct, "临街建筑物的露台和窗外", "", "堆放、吊挂危害安全或有碍市容的物品"⟩
theorem rule_c1b654bc03ab_17 (e : Evidence) :
    review check_c1b654bc03ab_17 e = .conflict ↔ conflictFacts check_c1b654bc03ab_17 e :=
  conflict_iff check_c1b654bc03ab_17 e
example : tests check_c1b654bc03ab_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西宁市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179cba99dde12fa
原文节选
第十八条（节选）　单位和个人不得擅自占用道路、人行道、桥梁、地下通道、过街天桥等公共场所从事摆卖、生产、加工、修配、餐饮以及沿街兜售等活动。
擅自行为限制
-/
def check_c1b654bc03ab_18 : Rule := ⟨.unilateral, "单位和个人", "擅自", "占用道路、人行道、桥梁、地下通道、过街天桥等公共场所从事摆卖、生产、加工、修配、餐饮以及沿街兜售等活动"⟩
theorem rule_c1b654bc03ab_18 (e : Evidence) :
    review check_c1b654bc03ab_18 e = .conflict ↔ conflictFacts check_c1b654bc03ab_18 e :=
  conflict_iff check_c1b654bc03ab_18 e
example : tests check_c1b654bc03ab_18 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西宁市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179cba99dde12fa
原文节选
第二十二条（节选）　一切单位和个人，都不得在城市建筑物、设施以及树木上涂写、刻画。
直接禁止行为
-/
def check_c1b654bc03ab_22 : Rule := ⟨.direct, "一切单位和个人，都", "", "在城市建筑物、设施以及树木上涂写、刻画"⟩
theorem rule_c1b654bc03ab_22 (e : Evidence) :
    review check_c1b654bc03ab_22 e = .conflict ↔ conflictFacts check_c1b654bc03ab_22 e :=
  conflict_iff check_c1b654bc03ab_22 e
example : tests check_c1b654bc03ab_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西宁市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179cba99dde12fa
原文节选
第二十三条（节选）　主要街道不得悬挂、张贴纸、布质条幅。
直接禁止行为
-/
def check_c1b654bc03ab_23 : Rule := ⟨.direct, "主要街道", "", "悬挂、张贴纸、布质条幅"⟩
theorem rule_c1b654bc03ab_23 (e : Evidence) :
    review check_c1b654bc03ab_23 e = .conflict ↔ conflictFacts check_c1b654bc03ab_23 e :=
  conflict_iff check_c1b654bc03ab_23 e
example : tests check_c1b654bc03ab_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西宁市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179cba99dde12fa
原文节选
第二十九条（节选）　采取防止粉尘污染环境的措施，不得向外排放污水、泥浆；
直接禁止行为
-/
def check_c1b654bc03ab_29 : Rule := ⟨.direct, "采取防止粉尘污染环境的措施，", "", "向外排放污水、泥浆"⟩
theorem rule_c1b654bc03ab_29 (e : Evidence) :
    review check_c1b654bc03ab_29 e = .conflict ↔ conflictFacts check_c1b654bc03ab_29 e :=
  conflict_iff check_c1b654bc03ab_29 e
example : tests check_c1b654bc03ab_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西宁市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199f10959292252
原文节选
第三十八条（节选）　在雨水、污水分流区域，不得将雨水管网、污水管网相互混接。
直接禁止行为
-/
def check_972e51a6eb71_38 : Rule := ⟨.direct, "在雨水、污水分流区域，", "", "将雨水管网、污水管网相互混接"⟩
theorem rule_972e51a6eb71_38 (e : Evidence) :
    review check_972e51a6eb71_38 e = .conflict ↔ conflictFacts check_972e51a6eb71_38 e :=
  conflict_iff check_972e51a6eb71_38 e
example : tests check_972e51a6eb71_38 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西宁市建设绿色发展样板城市促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e3155582451e
原文节选
第二十七条（节选）　禁止生产、进口、销售国家明令淘汰或者不符合强制性能源效率标准的设备、材料和产品。
直接禁止行为
-/
def check_1445905ad4fa_27 : Rule := ⟨.direct, "", "", "生产、进口、销售国家明令淘汰或者不符合强制性能源效率标准的设备、材料和产品"⟩
theorem rule_1445905ad4fa_27 (e : Evidence) :
    review check_1445905ad4fa_27 e = .conflict ↔ conflictFacts check_1445905ad4fa_27 e :=
  conflict_iff check_1445905ad4fa_27 e
example : tests check_1445905ad4fa_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西宁市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179d0b48ae41c71
原文节选
第十一条（节选）　本市行政区域内严禁一切形式的烟草广告、促销及赞助活动。
直接禁止行为
-/
def check_6468c4915423_11 : Rule := ⟨.direct, "本市行政区域内", "", "一切形式的烟草广告、促销及赞助活动"⟩
theorem rule_6468c4915423_11 (e : Evidence) :
    review check_6468c4915423_11 e = .conflict ↔ conflictFacts check_6468c4915423_11 e :=
  conflict_iff check_6468c4915423_11 e
example : tests check_6468c4915423_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西宁市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f404ed9176fe
原文节选
第十条（节选）　经营性骨灰公墓内不得埋葬遗体或者装棺埋葬骨灰、骸骨。
直接禁止行为
-/
def check_907ec1880fad_10 : Rule := ⟨.direct, "经营性骨灰公墓内", "", "埋葬遗体或者装棺埋葬骨灰、骸骨"⟩
theorem rule_907ec1880fad_10 (e : Evidence) :
    review check_907ec1880fad_10 e = .conflict ↔ conflictFacts check_907ec1880fad_10 e :=
  conflict_iff check_907ec1880fad_10 e
example : tests check_907ec1880fad_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西宁市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f404ed9176fe
原文节选
第十二条（节选）　禁止在公墓以外建造坟墓。
直接禁止行为
-/
def check_907ec1880fad_12 : Rule := ⟨.direct, "", "", "在公墓以外建造坟墓"⟩
theorem rule_907ec1880fad_12 (e : Evidence) :
    review check_907ec1880fad_12 e = .conflict ↔ conflictFacts check_907ec1880fad_12 e :=
  conflict_iff check_907ec1880fad_12 e
example : tests check_907ec1880fad_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西宁市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f404ed9176fe
原文节选
第十四条（节选）　禁止制造、销售、使用不符合国家技术标准的殡葬设备。
直接禁止行为
-/
def check_907ec1880fad_14 : Rule := ⟨.direct, "", "", "制造、销售、使用不符合国家技术标准的殡葬设备"⟩
theorem rule_907ec1880fad_14 (e : Evidence) :
    review check_907ec1880fad_14 e = .conflict ↔ conflictFacts check_907ec1880fad_14 e :=
  conflict_iff check_907ec1880fad_14 e
example : tests check_907ec1880fad_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西宁市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f404ed9176fe
原文节选
第十五条（节选）　禁止制造、销售封建迷信的丧葬用品。
直接禁止行为
-/
def check_907ec1880fad_15 : Rule := ⟨.direct, "", "", "制造、销售封建迷信的丧葬用品"⟩
theorem rule_907ec1880fad_15 (e : Evidence) :
    review check_907ec1880fad_15 e = .conflict ↔ conflictFacts check_907ec1880fad_15 e :=
  conflict_iff check_907ec1880fad_15 e
example : tests check_907ec1880fad_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西宁市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f404ed9176fe
原文节选
第二十九条（节选）　禁止在广场、公路、街道等公共场所举行丧事活动。
直接禁止行为
-/
def check_907ec1880fad_29 : Rule := ⟨.direct, "", "", "在广场、公路、街道等公共场所举行丧事活动"⟩
theorem rule_907ec1880fad_29 (e : Evidence) :
    review check_907ec1880fad_29 e = .conflict ↔ conflictFacts check_907ec1880fad_29 e :=
  conflict_iff check_907ec1880fad_29 e
example : tests check_907ec1880fad_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西宁市湟水流域水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194438ef0106e6d
原文节选
第十二条（节选）　禁止在湟水流域新建水电站。
直接禁止行为
-/
def check_6ace1ba4279a_12 : Rule := ⟨.direct, "", "", "在湟水流域新建水电站"⟩
theorem rule_6ace1ba4279a_12 (e : Evidence) :
    review check_6ace1ba4279a_12 e = .conflict ↔ conflictFacts check_6ace1ba4279a_12 e :=
  conflict_iff check_6ace1ba4279a_12 e
example : tests check_6ace1ba4279a_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西宁市湟水流域水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194438ef0106e6d
原文节选
第二十三条（节选）　不得在禁养区域建设畜禽养殖场。
直接禁止行为
-/
def check_6ace1ba4279a_23 : Rule := ⟨.direct, "", "", "在禁养区域建设畜禽养殖场"⟩
theorem rule_6ace1ba4279a_23 (e : Evidence) :
    review check_6ace1ba4279a_23 e = .conflict ↔ conflictFacts check_6ace1ba4279a_23 e :=
  conflict_iff check_6ace1ba4279a_23 e
example : tests check_6ace1ba4279a_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857ba2b0986a01
原文节选
第五十六条（节选）　物业管理区域禁止从建筑物高空抛掷物品危害他人安全或者破坏环境卫生。
直接禁止行为
-/
def check_0e50ab69a8e7_56 : Rule := ⟨.direct, "物业管理区域", "", "从建筑物高空抛掷物品危害他人安全或者破坏环境卫生"⟩
theorem rule_0e50ab69a8e7_56 (e : Evidence) :
    review check_0e50ab69a8e7_56 e = .conflict ↔ conflictFacts check_0e50ab69a8e7_56 e :=
  conflict_iff check_0e50ab69a8e7_56 e
example : tests check_0e50ab69a8e7_56 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西宁市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b59eb9a10e3
原文节选
第三十八条（节选）　不得篡改、伪造监测数据或者出具虚假监测报告。
直接禁止行为
-/
def check_666ea80f18bf_38 : Rule := ⟨.direct, "", "", "篡改、伪造监测数据或者出具虚假监测报告"⟩
theorem rule_666ea80f18bf_38 (e : Evidence) :
    review check_666ea80f18bf_38 e = .conflict ↔ conflictFacts check_666ea80f18bf_38 e :=
  conflict_iff check_666ea80f18bf_38 e
example : tests check_666ea80f18bf_38 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西宁市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd6e92b434b3
原文节选
第二十八条（节选）　禁止将工业固体废物、危险废物、医疗废物、建筑垃圾、市政污泥、农业固体废物等混入生活垃圾进行投放。
直接禁止行为
-/
def check_31c67b253720_28 : Rule := ⟨.direct, "", "", "将工业固体废物、危险废物、医疗废物、建筑垃圾、市政污泥、农业固体废物等混入生活垃圾进行投放"⟩
theorem rule_31c67b253720_28 (e : Evidence) :
    review check_31c67b253720_28 e = .conflict ↔ conflictFacts check_31c67b253720_28 e :=
  conflict_iff check_31c67b253720_28 e
example : tests check_31c67b253720_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西宁市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e3135f2c44fb
原文节选
第四十条（节选）　电梯使用单位、维护保养单位不得擅自破坏、拆卸、中断电梯智能化远程监测装置。
擅自行为限制
-/
def check_fa6a11f072a8_40 : Rule := ⟨.unilateral, "电梯使用单位、维护保养单位", "擅自", "破坏、拆卸、中断电梯智能化远程监测装置"⟩
theorem rule_fa6a11f072a8_40 (e : Evidence) :
    review check_fa6a11f072a8_40 e = .conflict ↔ conflictFacts check_fa6a11f072a8_40 e :=
  conflict_iff check_fa6a11f072a8_40 e
example : tests check_fa6a11f072a8_40 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西宁市防御雷电灾害条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179cfc4c1951fb7
原文节选
第十五条（节选）　严禁无资质或者超出资质等级承接防雷装置检测业务。
直接禁止行为
-/
def check_c9ecac3a64b9_15 : Rule := ⟨.direct, "", "", "无资质或者超出资质等级承接防雷装置检测业务"⟩
theorem rule_c9ecac3a64b9_15 (e : Evidence) :
    review check_c9ecac3a64b9_15 e = .conflict ↔ conflictFacts check_c9ecac3a64b9_15 e :=
  conflict_iff check_c9ecac3a64b9_15 e
example : tests check_c9ecac3a64b9_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西宁市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d52f0179fa57500e0750
原文节选
第二十条（节选）　禁止使用回收的餐厨垃圾作为原料生产食品。
直接禁止行为
-/
def check_d4c7f8dc6bba_20 : Rule := ⟨.direct, "", "", "使用回收的餐厨垃圾作为原料生产食品"⟩
theorem rule_d4c7f8dc6bba_20 (e : Evidence) :
    review check_d4c7f8dc6bba_20 e = .conflict ↔ conflictFacts check_d4c7f8dc6bba_20 e :=
  conflict_iff check_d4c7f8dc6bba_20 e
example : tests check_d4c7f8dc6bba_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
