import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《西安历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8d4cd5922612
原文节选
第四十条（节选）　钟楼盘道和长乐门、安定门、永宁门、安远门城楼盘道内侧以及外侧周边不得设置户外广告。
直接禁止行为
-/
def check_d27836e9ba4b_40 : Rule := ⟨.direct, "钟楼盘道和长乐门、安定门、永宁门、安远门城楼盘道内侧以及外侧周边", "", "设置户外广告"⟩
theorem rule_d27836e9ba4b_40 (e : Evidence) :
    review check_d27836e9ba4b_40 e = .conflict ↔ conflictFacts check_d27836e9ba4b_40 e :=
  conflict_iff check_d27836e9ba4b_40 e
example : tests check_d27836e9ba4b_40 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西安历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8d4cd5922612
原文节选
第五十三条（节选）　未开展调查评估的区域，不得实施城市更新。
直接禁止行为
-/
def check_d27836e9ba4b_53 : Rule := ⟨.direct, "未开展调查评估的区域，", "", "实施城市更新"⟩
theorem rule_d27836e9ba4b_53 (e : Evidence) :
    review check_d27836e9ba4b_53 e = .conflict ↔ conflictFacts check_d27836e9ba4b_53 e :=
  conflict_iff check_d27836e9ba4b_53 e
example : tests check_d27836e9ba4b_53 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西安市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863a953300f65
原文节选
第二十七条（节选）　一般不可移动文物，不得擅自迁移、拆除。
擅自行为限制
-/
def check_01dfc3440344_27 : Rule := ⟨.unilateral, "一般不可移动文物，", "擅自", "迁移、拆除"⟩
theorem rule_01dfc3440344_27 (e : Evidence) :
    review check_01dfc3440344_27 e = .conflict ↔ conflictFacts check_01dfc3440344_27 e :=
  conflict_iff check_01dfc3440344_27 e
example : tests check_01dfc3440344_27 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西安市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178690326591c46
原文节选
第十六条（节选）　职工代表依法行使职权，任何组织和个人不得妨碍、阻挠和打击报复。
直接禁止行为
-/
def check_fbb1087d55a0_16 : Rule := ⟨.direct, "职工代表依法行使职权，任何组织和个人", "", "妨碍、阻挠和打击报复"⟩
theorem rule_fbb1087d55a0_16 (e : Evidence) :
    review check_fbb1087d55a0_16 e = .conflict ↔ conflictFacts check_fbb1087d55a0_16 e :=
  conflict_iff check_fbb1087d55a0_16 e
example : tests check_fbb1087d55a0_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西安市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1173f1ff9
原文节选
第二十九条（节选）　管理中心不得向他人提供担保。
直接禁止行为
-/
def check_aa3fb0c3dd9d_29 : Rule := ⟨.direct, "管理中心", "", "向他人提供担保"⟩
theorem rule_aa3fb0c3dd9d_29 (e : Evidence) :
    review check_aa3fb0c3dd9d_29 e = .conflict ↔ conflictFacts check_aa3fb0c3dd9d_29 e :=
  conflict_iff check_aa3fb0c3dd9d_29 e
example : tests check_aa3fb0c3dd9d_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西安市公园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863ff720e129c
原文节选
第二十一条（节选）　政府投资建设管理的公园和依托历史建筑建设的公园，禁止设立会所、夜总会等高档商业设施。
直接禁止行为
-/
def check_429505fb179b_21 : Rule := ⟨.direct, "政府投资建设管理的公园和依托历史建筑建设的公园，", "", "设立会所、夜总会等高档商业设施"⟩
theorem rule_429505fb179b_21 (e : Evidence) :
    review check_429505fb179b_21 e = .conflict ↔ conflictFacts check_429505fb179b_21 e :=
  conflict_iff check_429505fb179b_21 e
example : tests check_429505fb179b_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西安市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019193468dcc1283
原文节选
第二十六条（节选）　出租汽车驾驶员因违法被吊销从业资格证的，五年内不得从事出租汽车客运服务。
直接禁止行为
-/
def check_64a2967834fa_26 : Rule := ⟨.direct, "出租汽车驾驶员因违法被吊销从业资格证的，五年内", "", "从事出租汽车客运服务"⟩
theorem rule_64a2967834fa_26 (e : Evidence) :
    review check_64a2967834fa_26 e = .conflict ↔ conflictFacts check_64a2967834fa_26 e :=
  conflict_iff check_64a2967834fa_26 e
example : tests check_64a2967834fa_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西安市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019193468dcc1283
原文节选
第二十八条（节选）　出租汽车经营者、驾驶员不得伪造、涂改道路运输经营许可证、出租汽车道路运输证和出租汽车驾驶员从业资格证。
直接禁止行为
-/
def check_64a2967834fa_28 : Rule := ⟨.direct, "出租汽车经营者、驾驶员", "", "伪造、涂改道路运输经营许可证、出租汽车道路运输证和出租汽车驾驶员从业资格证"⟩
theorem rule_64a2967834fa_28 (e : Evidence) :
    review check_64a2967834fa_28 e = .conflict ↔ conflictFacts check_64a2967834fa_28 e :=
  conflict_iff check_64a2967834fa_28 e
example : tests check_64a2967834fa_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西安市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019193468dcc1283
原文节选
第三十八条（节选）　非本市出租汽车不得在本市行政区域驻地营运。
直接禁止行为
-/
def check_64a2967834fa_38 : Rule := ⟨.direct, "非本市出租汽车", "", "在本市行政区域驻地营运"⟩
theorem rule_64a2967834fa_38 (e : Evidence) :
    review check_64a2967834fa_38 e = .conflict ↔ conflictFacts check_64a2967834fa_38 e :=
  conflict_iff check_64a2967834fa_38 e
example : tests check_64a2967834fa_38 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西安市周丰镐、秦阿房宫、汉长安城和唐大明宫遗址保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019ffa476af922c4
原文节选
第十八条（节选）　在遗址保护范围内，不得擅自修建道路和其他设施；
擅自行为限制
-/
def check_ae25c5f531da_18 : Rule := ⟨.unilateral, "在遗址保护范围内，", "擅自", "修建道路和其他设施"⟩
theorem rule_ae25c5f531da_18 (e : Evidence) :
    review check_ae25c5f531da_18 e = .conflict ↔ conflictFacts check_ae25c5f531da_18 e :=
  conflict_iff check_ae25c5f531da_18 e
example : tests check_ae25c5f531da_18 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西安市土地储备条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ffa47d2eb1a7e
原文节选
第十七条（节选）　土地储备专项资金用于政府储备土地的收回、收购、征用及整理，不得挪作他用。
直接禁止行为
-/
def check_24c136789d16_17 : Rule := ⟨.direct, "土地储备专项资金用于政府储备土地的收回、收购、征用及整理，", "", "挪作他用"⟩
theorem rule_24c136789d16_17 (e : Evidence) :
    review check_24c136789d16_17 e = .conflict ↔ conflictFacts check_24c136789d16_17 e :=
  conflict_iff check_24c136789d16_17 e
example : tests check_24c136789d16_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西安市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd4019913a7eb30025f
原文节选
第七十二条（节选）　市人民政府规章不得设定行政强制措施和行政许可。
直接禁止行为
-/
def check_3c64ec771c33_72 : Rule := ⟨.direct, "市人民政府规章", "", "设定行政强制措施和行政许可"⟩
theorem rule_3c64ec771c33_72 (e : Evidence) :
    review check_3c64ec771c33_72 e = .conflict ↔ conflictFacts check_3c64ec771c33_72 e :=
  conflict_iff check_3c64ec771c33_72 e
example : tests check_3c64ec771c33_72 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西安市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b017fda6c76b22263
原文节选
第四十条（节选）　城乡建设档案管理和查阅人员，不得泄露档案中涉及的保密内容。
直接禁止行为
-/
def check_9c186aef0df5_40 : Rule := ⟨.direct, "城乡建设档案管理和查阅人员，", "", "泄露档案中涉及的保密内容"⟩
theorem rule_9c186aef0df5_40 (e : Evidence) :
    review check_9c186aef0df5_40 e = .conflict ↔ conflictFacts check_9c186aef0df5_40 e :=
  conflict_iff check_9c186aef0df5_40 e
example : tests check_9c186aef0df5_40 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西安市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191970647f51a03
原文节选
第十一条（节选）　城市公共供水管网覆盖区域内，任何单位和个人不得新建自备水源工程取水；
直接禁止行为
-/
def check_ae05c865e4a8_11 : Rule := ⟨.direct, "城市公共供水管网覆盖区域内，任何单位和个人", "", "新建自备水源工程取水"⟩
theorem rule_ae05c865e4a8_11 (e : Evidence) :
    review check_ae05c865e4a8_11 e = .conflict ↔ conflictFacts check_ae05c865e4a8_11 e :=
  conflict_iff check_ae05c865e4a8_11 e
example : tests check_ae05c865e4a8_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西安市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191970647f51a03
原文节选
第十五条（节选）　禁止无资质或者超越资质范围承接城市供水工程设计、施工、监理等业务。
直接禁止行为
-/
def check_ae05c865e4a8_15 : Rule := ⟨.direct, "", "", "无资质或者超越资质范围承接城市供水工程设计、施工、监理等业务"⟩
theorem rule_ae05c865e4a8_15 (e : Evidence) :
    review check_ae05c865e4a8_15 e = .conflict ↔ conflictFacts check_ae05c865e4a8_15 e :=
  conflict_iff check_ae05c865e4a8_15 e
example : tests check_ae05c865e4a8_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西安市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191970647f51a03
原文节选
第十九条（节选）　禁止再生水、供热或者生产用水等非饮用水管网系统及设备与城市公共供水管网系统直接连接。
直接禁止行为
-/
def check_ae05c865e4a8_19 : Rule := ⟨.direct, "", "", "再生水、供热或者生产用水等非饮用水管网系统及设备与城市公共供水管网系统直接连接"⟩
theorem rule_ae05c865e4a8_19 (e : Evidence) :
    review check_ae05c865e4a8_19 e = .conflict ↔ conflictFacts check_ae05c865e4a8_19 e :=
  conflict_iff check_ae05c865e4a8_19 e
example : tests check_ae05c865e4a8_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西安市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ffa4805861a87
原文节选
第十九条（节选）　不得占用城市道路和其他公共场所。
直接禁止行为
-/
def check_1ea097c8c981_19 : Rule := ⟨.direct, "", "", "占用城市道路和其他公共场所"⟩
theorem rule_1ea097c8c981_19 (e : Evidence) :
    review check_1ea097c8c981_19 e = .conflict ↔ conflictFacts check_1ea097c8c981_19 e :=
  conflict_iff check_1ea097c8c981_19 e
example : tests check_1ea097c8c981_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西安市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ffa4805861a87
原文节选
第二十三条（节选）　中标或者接受委托的市容环境卫生专业作业企业不得将服务项目转让或者再委托给他人。
直接禁止行为
-/
def check_1ea097c8c981_23 : Rule := ⟨.direct, "中标或者接受委托的市容环境卫生专业作业企业", "", "将服务项目转让或者再委托给他人"⟩
theorem rule_1ea097c8c981_23 (e : Evidence) :
    review check_1ea097c8c981_23 e = .conflict ↔ conflictFacts check_1ea097c8c981_23 e :=
  conflict_iff check_1ea097c8c981_23 e
example : tests check_1ea097c8c981_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西安市城市房屋租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f794a88c443da
原文节选
第二十五条（节选）　未征得出租人书面同意，不得擅自拆除、改建、扩建或者装修承租的房屋。
擅自行为限制
-/
def check_43c3ff0b4ddb_25 : Rule := ⟨.unilateral, "未征得出租人书面同意，", "擅自", "拆除、改建、扩建或者装修承租的房屋"⟩
theorem rule_43c3ff0b4ddb_25 (e : Evidence) :
    review check_43c3ff0b4ddb_25 e = .conflict ↔ conflictFacts check_43c3ff0b4ddb_25 e :=
  conflict_iff check_43c3ff0b4ddb_25 e
example : tests check_43c3ff0b4ddb_25 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西安市城市房屋租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f794a88c443da
原文节选
第三十一条（节选）　受转租人不得将承租的房屋再行转租。
直接禁止行为
-/
def check_43c3ff0b4ddb_31 : Rule := ⟨.direct, "受转租人", "", "将承租的房屋再行转租"⟩
theorem rule_43c3ff0b4ddb_31 (e : Evidence) :
    review check_43c3ff0b4ddb_31 e = .conflict ↔ conflictFacts check_43c3ff0b4ddb_31 e :=
  conflict_iff check_43c3ff0b4ddb_31 e
example : tests check_43c3ff0b4ddb_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西安市城市污水处理和再生水利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ffa4812471997
原文节选
第二十条（节选）　污水处理设施、再生水利用设施验收不合格的，建设工程不得投入使用。
直接禁止行为
-/
def check_c71cad8116bb_20 : Rule := ⟨.direct, "污水处理设施、再生水利用设施验收不合格的，建设工程", "", "投入使用"⟩
theorem rule_c71cad8116bb_20 (e : Evidence) :
    review check_c71cad8116bb_20 e = .conflict ↔ conflictFacts check_c71cad8116bb_20 e :=
  conflict_iff check_c71cad8116bb_20 e
example : tests check_c71cad8116bb_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西安市城市污水处理和再生水利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ffa4812471997
原文节选
第三十二条（节选）　禁止将再生水管道与生活饮用水管道连接。
直接禁止行为
-/
def check_c71cad8116bb_32 : Rule := ⟨.direct, "", "", "将再生水管道与生活饮用水管道连接"⟩
theorem rule_c71cad8116bb_32 (e : Evidence) :
    review check_c71cad8116bb_32 e = .conflict ↔ conflictFacts check_c71cad8116bb_32 e :=
  conflict_iff check_c71cad8116bb_32 e
example : tests check_c71cad8116bb_32 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西安市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d0a66735300db
原文节选
第十三条（节选）　代征绿地是城市公共服务绿化用地，任何单位和个人不得擅自占用、出租和转让。
擅自行为限制
-/
def check_b6800c02fabb_13 : Rule := ⟨.unilateral, "代征绿地是城市公共服务绿化用地，任何单位和个人", "擅自", "占用、出租和转让"⟩
theorem rule_b6800c02fabb_13 (e : Evidence) :
    review check_b6800c02fabb_13 e = .conflict ↔ conflictFacts check_b6800c02fabb_13 e :=
  conflict_iff check_b6800c02fabb_13 e
example : tests check_b6800c02fabb_13 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西安市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d0a66735300db
原文节选
第二十六条（节选）　永久性绿地不得改变绿地性质。
直接禁止行为
-/
def check_b6800c02fabb_26 : Rule := ⟨.direct, "永久性绿地", "", "改变绿地性质"⟩
theorem rule_b6800c02fabb_26 (e : Evidence) :
    review check_b6800c02fabb_26 e = .conflict ↔ conflictFacts check_b6800c02fabb_26 e :=
  conflict_iff check_b6800c02fabb_26 e
example : tests check_b6800c02fabb_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西安市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f795154214554
原文节选
第四十六条（节选）　禁止在城市轨道交通车站、通道、出入口、站前广场内及风亭、冷却塔周围堆放物品、摆设摊点、停放车辆等妨碍乘客通行、救援疏散或者影响通风设施正常运行的行为。
直接禁止行为
-/
def check_8b2372de0ece_46 : Rule := ⟨.direct, "", "", "在城市轨道交通车站、通道、出入口、站前广场内及风亭、冷却塔周围堆放物品、摆设摊点、停放车辆等妨碍乘客通行、救援疏散或者影响通风设施正常运行的行为"⟩
theorem rule_8b2372de0ece_46 (e : Evidence) :
    review check_8b2372de0ece_46 e = .conflict ↔ conflictFacts check_8b2372de0ece_46 e :=
  conflict_iff check_8b2372de0ece_46 e
example : tests check_8b2372de0ece_46 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西安市城市饮用水源污染防治管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191970646cb240b
原文节选
第二十五条（节选）　禁止破坏保护标志和设施。
直接禁止行为
-/
def check_db0e6432d667_25 : Rule := ⟨.direct, "", "", "破坏保护标志和设施"⟩
theorem rule_db0e6432d667_25 (e : Evidence) :
    review check_db0e6432d667_25 e = .conflict ↔ conflictFacts check_db0e6432d667_25 e :=
  conflict_iff check_db0e6432d667_25 e
example : tests check_db0e6432d667_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西安市外商投资企业和私人投资企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2ae6e21a1
原文节选
第三十五条（节选）　企业工会财产、经费受法律保护，任何组织和个人不得侵占、挪用和任意调拨。
直接禁止行为
-/
def check_8c883f548e4a_35 : Rule := ⟨.direct, "企业工会财产、经费受法律保护，任何组织和个人", "", "侵占、挪用和任意调拨"⟩
theorem rule_8c883f548e4a_35 (e : Evidence) :
    review check_8c883f548e4a_35 e = .conflict ↔ conflictFacts check_8c883f548e4a_35 e :=
  conflict_iff check_8c883f548e4a_35 e
example : tests check_8c883f548e4a_35 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西安市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863ef72b0118b
原文节选
第十八条（节选）　本市严格控制污染大气的产业发展，禁止新建、改建、扩建严重污染大气的项目。
直接禁止行为
-/
def check_cb6296618fdc_18 : Rule := ⟨.direct, "本市严格控制污染大气的产业发展，", "", "新建、改建、扩建严重污染大气的项目"⟩
theorem rule_cb6296618fdc_18 (e : Evidence) :
    review check_cb6296618fdc_18 e = .conflict ↔ conflictFacts check_cb6296618fdc_18 e :=
  conflict_iff check_cb6296618fdc_18 e
example : tests check_cb6296618fdc_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西安市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863ef72b0118b
原文节选
第二十三条（节选）　禁止通过偷排、篡改或者伪造监测数据、以逃避现场检查为目的的临时停产、非紧急情况下开启应急排放通道、不正常运行大气污染防治设施等逃避监管的方式排放大气污染物。
直接禁止行为
-/
def check_cb6296618fdc_23 : Rule := ⟨.direct, "", "", "通过偷排、篡改或者伪造监测数据、以逃避现场检查为目的的临时停产、非紧急情况下开启应急排放通道、不正常运行大气污染防治设施等逃避监管的方式排放大气污染物"⟩
theorem rule_cb6296618fdc_23 (e : Evidence) :
    review check_cb6296618fdc_23 e = .conflict ↔ conflictFacts check_cb6296618fdc_23 e :=
  conflict_iff check_cb6296618fdc_23 e
example : tests check_cb6296618fdc_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西安市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863ef72b0118b
原文节选
第四十三条（节选）　禁止使用煤炭、重油等高污染燃料。
直接禁止行为
-/
def check_cb6296618fdc_43 : Rule := ⟨.direct, "", "", "使用煤炭、重油等高污染燃料"⟩
theorem rule_cb6296618fdc_43 (e : Evidence) :
    review check_cb6296618fdc_43 e = .conflict ↔ conflictFacts check_cb6296618fdc_43 e :=
  conflict_iff check_cb6296618fdc_43 e
example : tests check_cb6296618fdc_43 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西安市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863ef72b0118b
原文节选
第四十五条（节选）　医院、幼儿园和学校等场所内禁止使用高挥发性有机物含量的产品。
直接禁止行为
-/
def check_cb6296618fdc_45 : Rule := ⟨.direct, "医院、幼儿园和学校等场所内", "", "使用高挥发性有机物含量的产品"⟩
theorem rule_cb6296618fdc_45 (e : Evidence) :
    review check_cb6296618fdc_45 e = .conflict ↔ conflictFacts check_cb6296618fdc_45 e :=
  conflict_iff check_cb6296618fdc_45 e
example : tests check_cb6296618fdc_45 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西安市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863ef72b0118b
原文节选
第五十一条（节选）　禁止露天焚烧秸秆。
直接禁止行为
-/
def check_cb6296618fdc_51 : Rule := ⟨.direct, "", "", "露天焚烧秸秆"⟩
theorem rule_cb6296618fdc_51 (e : Evidence) :
    review check_cb6296618fdc_51 e = .conflict ↔ conflictFacts check_cb6296618fdc_51 e :=
  conflict_iff check_cb6296618fdc_51 e
example : tests check_cb6296618fdc_51 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西安市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863ef72b0118b
原文节选
第五十五条（节选）　新建、改建、扩建产生油烟、异味、废气的餐饮服务项目，不得设在居民住宅楼、未配套设立专用烟道的商住综合楼以及商住综合楼内与居住层相邻的商业楼层。
直接禁止行为
-/
def check_cb6296618fdc_55 : Rule := ⟨.direct, "新建、改建、扩建产生油烟、异味、废气的餐饮服务项目，", "", "设在居民住宅楼、未配套设立专用烟道的商住综合楼以及商住综合楼内与居住层相邻的商业楼层"⟩
theorem rule_cb6296618fdc_55 (e : Evidence) :
    review check_cb6296618fdc_55 e = .conflict ↔ conflictFacts check_cb6296618fdc_55 e :=
  conflict_iff check_cb6296618fdc_55 e
example : tests check_cb6296618fdc_55 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西安市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863ef72b0118b
原文节选
第六十条（节选）　禁止露天焚烧落叶、枯草。
直接禁止行为
-/
def check_cb6296618fdc_60 : Rule := ⟨.direct, "", "", "露天焚烧落叶、枯草"⟩
theorem rule_cb6296618fdc_60 (e : Evidence) :
    review check_cb6296618fdc_60 e = .conflict ↔ conflictFacts check_cb6296618fdc_60 e :=
  conflict_iff check_cb6296618fdc_60 e
example : tests check_cb6296618fdc_60 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西安市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019448ca43f80760
原文节选
第二十五条（节选）　在国际劳动节、国庆节和全市性重大活动前十五日内禁止挖掘城市主要道路。
直接禁止行为
-/
def check_138cc67b1861_25 : Rule := ⟨.direct, "在国际劳动节、国庆节和全市性重大活动前十五日内", "", "挖掘城市主要道路"⟩
theorem rule_138cc67b1861_25 (e : Evidence) :
    review check_138cc67b1861_25 e = .conflict ↔ conflictFacts check_138cc67b1861_25 e :=
  conflict_iff check_138cc67b1861_25 e
example : tests check_138cc67b1861_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西安市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019448ca43f80760
原文节选
第三十条（节选）　禁止履带式、铁轮式和其他对城市道路、桥涵有损害的车辆在城市道路、桥涵通行。
直接禁止行为
-/
def check_138cc67b1861_30 : Rule := ⟨.direct, "", "", "履带式、铁轮式和其他对城市道路、桥涵有损害的车辆在城市道路、桥涵通行"⟩
theorem rule_138cc67b1861_30 (e : Evidence) :
    review check_138cc67b1861_30 e = .conflict ↔ conflictFacts check_138cc67b1861_30 e :=
  conflict_iff check_138cc67b1861_30 e
example : tests check_138cc67b1861_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西安市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019448ca43f80760
原文节选
第三十六条（节选）　雨水、污水分流地区，不得将雨水管网、污水管网相互混接。
直接禁止行为
-/
def check_138cc67b1861_36 : Rule := ⟨.direct, "雨水、污水分流地区，", "", "将雨水管网、污水管网相互混接"⟩
theorem rule_138cc67b1861_36 (e : Evidence) :
    review check_138cc67b1861_36 e = .conflict ↔ conflictFacts check_138cc67b1861_36 e :=
  conflict_iff check_138cc67b1861_36 e
example : tests check_138cc67b1861_36 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西安市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019448ca43f80760
原文节选
第三十七条（节选）　在雨水、污水分流地区，不得将污水排入雨水管网。
直接禁止行为
-/
def check_138cc67b1861_37 : Rule := ⟨.direct, "在雨水、污水分流地区，", "", "将污水排入雨水管网"⟩
theorem rule_138cc67b1861_37 (e : Evidence) :
    review check_138cc67b1861_37 e = .conflict ↔ conflictFacts check_138cc67b1861_37 e :=
  conflict_iff check_138cc67b1861_37 e
example : tests check_138cc67b1861_37 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西安市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f98ab1caa
原文节选
第十四条（节选）　禁止随意倾倒住宅装饰装修废弃物。
直接禁止行为
-/
def check_d115a318d2bd_14 : Rule := ⟨.direct, "", "", "随意倾倒住宅装饰装修废弃物"⟩
theorem rule_d115a318d2bd_14 (e : Evidence) :
    review check_d115a318d2bd_14 e = .conflict ↔ conflictFacts check_d115a318d2bd_14 e :=
  conflict_iff check_d115a318d2bd_14 e
example : tests check_d115a318d2bd_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西安市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f98ab1caa
原文节选
第二十一条（节选）　禁止在道路、桥梁、公共场地、公共绿地、农田、河流、湖泊、供排水设施、水利设施以及其他非指定场地倾倒建筑垃圾。
直接禁止行为
-/
def check_d115a318d2bd_21 : Rule := ⟨.direct, "", "", "在道路、桥梁、公共场地、公共绿地、农田、河流、湖泊、供排水设施、水利设施以及其他非指定场地倾倒建筑垃圾"⟩
theorem rule_d115a318d2bd_21 (e : Evidence) :
    review check_d115a318d2bd_21 e = .conflict ↔ conflictFacts check_d115a318d2bd_21 e :=
  conflict_iff check_d115a318d2bd_21 e
example : tests check_d115a318d2bd_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西安市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f98ab1caa
原文节选
第二十三条（节选）　建筑垃圾清运费用由建筑垃圾排放人与建筑垃圾运输人统一结算，不得向运输车辆驾驶人支付。
直接禁止行为
-/
def check_d115a318d2bd_23 : Rule := ⟨.direct, "建筑垃圾清运费用由建筑垃圾排放人与建筑垃圾运输人统一结算，", "", "向运输车辆驾驶人支付"⟩
theorem rule_d115a318d2bd_23 (e : Evidence) :
    review check_d115a318d2bd_23 e = .conflict ↔ conflictFacts check_d115a318d2bd_23 e :=
  conflict_iff check_d115a318d2bd_23 e
example : tests check_d115a318d2bd_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西安市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f98ab1caa
原文节选
第二十六条（节选）　建筑垃圾消纳场不得受纳工业垃圾、生活垃圾和有毒有害垃圾。
直接禁止行为
-/
def check_d115a318d2bd_26 : Rule := ⟨.direct, "建筑垃圾消纳场", "", "受纳工业垃圾、生活垃圾和有毒有害垃圾"⟩
theorem rule_d115a318d2bd_26 (e : Evidence) :
    review check_d115a318d2bd_26 e = .conflict ↔ conflictFacts check_d115a318d2bd_26 e :=
  conflict_iff check_d115a318d2bd_26 e
example : tests check_d115a318d2bd_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西安市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f98ab1caa
原文节选
第三十条（节选）　建筑垃圾消纳场不得擅自关闭或者拒绝消纳建筑垃圾。
擅自行为限制
-/
def check_d115a318d2bd_30 : Rule := ⟨.unilateral, "建筑垃圾消纳场", "擅自", "关闭或者拒绝消纳建筑垃圾"⟩
theorem rule_d115a318d2bd_30 (e : Evidence) :
    review check_d115a318d2bd_30 e = .conflict ↔ conflictFacts check_d115a318d2bd_30 e :=
  conflict_iff check_d115a318d2bd_30 e
example : tests check_d115a318d2bd_30 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西安市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f98ab1caa
原文节选
第三十六条（节选）　建筑垃圾综合利用企业，不得采用列入国家淘汰名录的技术、工艺和设备进行生产；
直接禁止行为
-/
def check_d115a318d2bd_36 : Rule := ⟨.direct, "建筑垃圾综合利用企业，", "", "采用列入国家淘汰名录的技术、工艺和设备进行生产"⟩
theorem rule_d115a318d2bd_36 (e : Evidence) :
    review check_d115a318d2bd_36 e = .conflict ↔ conflictFacts check_d115a318d2bd_36 e :=
  conflict_iff check_d115a318d2bd_36 e
example : tests check_d115a318d2bd_36 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西安市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f98ab1caa
原文节选
第三十七条（节选）　禁止伪造、涂改、买卖、出租、出借、转让《西安市建筑垃圾处置证》。
直接禁止行为
-/
def check_d115a318d2bd_37 : Rule := ⟨.direct, "", "", "伪造、涂改、买卖、出租、出借、转让《西安市建筑垃圾处置证》"⟩
theorem rule_d115a318d2bd_37 (e : Evidence) :
    review check_d115a318d2bd_37 e = .conflict ↔ conflictFacts check_d115a318d2bd_37 e :=
  conflict_iff check_d115a318d2bd_37 e
example : tests check_d115a318d2bd_37 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西安市建筑装饰装修条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a046780380e
原文节选
第二十四条（节选）　建设单位不得将公共建筑装饰装修工程支解发包。
直接禁止行为
-/
def check_f4013dba9c85_24 : Rule := ⟨.direct, "建设单位", "", "将公共建筑装饰装修工程支解发包"⟩
theorem rule_f4013dba9c85_24 (e : Evidence) :
    review check_f4013dba9c85_24 e = .conflict ↔ conflictFacts check_f4013dba9c85_24 e :=
  conflict_iff check_f4013dba9c85_24 e
example : tests check_f4013dba9c85_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西安市建筑装饰装修条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a046780380e
原文节选
第四十四条（节选）　禁止使用不符合产品质量标准和国家明令淘汰的建筑装饰装修材料。
直接禁止行为
-/
def check_f4013dba9c85_44 : Rule := ⟨.direct, "", "", "使用不符合产品质量标准和国家明令淘汰的建筑装饰装修材料"⟩
theorem rule_f4013dba9c85_44 (e : Evidence) :
    review check_f4013dba9c85_44 e = .conflict ↔ conflictFacts check_f4013dba9c85_44 e :=
  conflict_iff check_f4013dba9c85_44 e
example : tests check_f4013dba9c85_44 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西安市建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8d663e1e278d
原文节选
第八条（节选）　禁止转让、出借执业资格注册证书、执业印章。
直接禁止行为
-/
def check_09679902a487_8 : Rule := ⟨.direct, "", "", "转让、出借执业资格注册证书、执业印章"⟩
theorem rule_09679902a487_8 (e : Evidence) :
    review check_09679902a487_8 e = .conflict ↔ conflictFacts check_09679902a487_8 e :=
  conflict_iff check_09679902a487_8 e
example : tests check_09679902a487_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西安市建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8d663e1e278d
原文节选
第十六条（节选）　发包方不得将建设工程勘察、设计业务发包给不具有相应勘察、设计资质等级的建设工程勘察、设计单位。
直接禁止行为
-/
def check_09679902a487_16 : Rule := ⟨.direct, "发包方", "", "将建设工程勘察、设计业务发包给不具有相应勘察、设计资质等级的建设工程勘察、设计单位"⟩
theorem rule_09679902a487_16 (e : Evidence) :
    review check_09679902a487_16 e = .conflict ↔ conflictFacts check_09679902a487_16 e :=
  conflict_iff check_09679902a487_16 e
example : tests check_09679902a487_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西安市户外广告设置管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f1fe41c9d
原文节选
第十四条（节选）　三环路内禁止利用建筑物屋顶设置户外广告；
直接禁止行为
-/
def check_99a294d7202d_14 : Rule := ⟨.direct, "三环路内", "", "利用建筑物屋顶设置户外广告"⟩
theorem rule_99a294d7202d_14 (e : Evidence) :
    review check_99a294d7202d_14 e = .conflict ↔ conflictFacts check_99a294d7202d_14 e :=
  conflict_iff check_99a294d7202d_14 e
example : tests check_99a294d7202d_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西安市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1ed82ab2f19fb
原文节选
第四十一条（节选）　旅行社安排导游服务，不得要求导游垫付或者向导游收取任何费用。
直接禁止行为
-/
def check_14146639e4df_41 : Rule := ⟨.direct, "旅行社安排导游服务，", "", "要求导游垫付或者向导游收取任何费用"⟩
theorem rule_14146639e4df_41 (e : Evidence) :
    review check_14146639e4df_41 e = .conflict ↔ conflictFacts check_14146639e4df_41 e :=
  conflict_iff check_14146639e4df_41 e
example : tests check_14146639e4df_41 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西安市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1ed82ab2f19fb
原文节选
第四十九条（节选）　旅游购物场所经营者不得以回扣、人头费、奖励费等名义或者其他手段贿赂旅行社、导游、旅游客运车辆驾驶人员。
直接禁止行为
-/
def check_14146639e4df_49 : Rule := ⟨.direct, "旅游购物场所经营者", "", "以回扣、人头费、奖励费等名义或者其他手段贿赂旅行社、导游、旅游客运车辆驾驶人员"⟩
theorem rule_14146639e4df_49 (e : Evidence) :
    review check_14146639e4df_49 e = .conflict ↔ conflictFacts check_14146639e4df_49 e :=
  conflict_iff check_14146639e4df_49 e
example : tests check_14146639e4df_49 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西安市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1ed82ab2f19fb
原文节选
第五十条（节选）　旅游经营者的经营信息受法律保护，任何单位和个人不得以非法方式获取、使用或者披露。
直接禁止行为
-/
def check_14146639e4df_50 : Rule := ⟨.direct, "旅游经营者的经营信息受法律保护，任何单位和个人", "", "以非法方式获取、使用或者披露"⟩
theorem rule_14146639e4df_50 (e : Evidence) :
    review check_14146639e4df_50 e = .conflict ↔ conflictFacts check_14146639e4df_50 e :=
  conflict_iff check_14146639e4df_50 e
example : tests check_14146639e4df_50 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西安市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1ed82ab2f19fb
原文节选
第五十四条（节选）　不得在河道以及山体滑坡、泥石流、洪水等自然灾害易发的危险地带开展旅游经营活动。
直接禁止行为
-/
def check_14146639e4df_54 : Rule := ⟨.direct, "", "", "在河道以及山体滑坡、泥石流、洪水等自然灾害易发的危险地带开展旅游经营活动"⟩
theorem rule_14146639e4df_54 (e : Evidence) :
    review check_14146639e4df_54 e = .conflict ↔ conflictFacts check_14146639e4df_54 e :=
  conflict_iff check_14146639e4df_54 e
example : tests check_14146639e4df_54 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西安市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f7a02b78e55d9
原文节选
第五十二条（节选）　禁止在人行道上没有设置停车泊位的区域停车。
直接禁止行为
-/
def check_e298ba20766e_52 : Rule := ⟨.direct, "", "", "在人行道上没有设置停车泊位的区域停车"⟩
theorem rule_e298ba20766e_52 (e : Evidence) :
    review check_e298ba20766e_52 e = .conflict ↔ conflictFacts check_e298ba20766e_52 e :=
  conflict_iff check_e298ba20766e_52 e
example : tests check_e298ba20766e_52 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西安市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019448cc6c407fd7
原文节选
第十三条（节选）　禁止销售未达到本市执行的污染物排放标准或者未公开环保信息的机动车和非道路移动机械。
直接禁止行为
-/
def check_ae33cec9d551_13 : Rule := ⟨.direct, "", "", "销售未达到本市执行的污染物排放标准或者未公开环保信息的机动车和非道路移动机械"⟩
theorem rule_ae33cec9d551_13 (e : Evidence) :
    review check_ae33cec9d551_13 e = .conflict ↔ conflictFacts check_ae33cec9d551_13 e :=
  conflict_iff check_ae33cec9d551_13 e
example : tests check_ae33cec9d551_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西安市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019448cc6c407fd7
原文节选
第十五条（节选）　从事机动车或者非道路移动机械租赁的经营者，不得租赁、出借超标排放的机动车或者非道路移动机械。
直接禁止行为
-/
def check_ae33cec9d551_15 : Rule := ⟨.direct, "从事机动车或者非道路移动机械租赁的经营者，", "", "租赁、出借超标排放的机动车或者非道路移动机械"⟩
theorem rule_ae33cec9d551_15 (e : Evidence) :
    review check_ae33cec9d551_15 e = .conflict ↔ conflictFacts check_ae33cec9d551_15 e :=
  conflict_iff check_ae33cec9d551_15 e
example : tests check_ae33cec9d551_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西安市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019448cc6c407fd7
原文节选
第十六条（节选）　禁止销售、使用不符合本市执行标准的机动车或者非道路移动机械燃料、发动机油、氮氧化物还原剂、润滑油添加剂及其他添加剂。
直接禁止行为
-/
def check_ae33cec9d551_16 : Rule := ⟨.direct, "", "", "销售、使用不符合本市执行标准的机动车或者非道路移动机械燃料、发动机油、氮氧化物还原剂、润滑油添加剂及其他添加剂"⟩
theorem rule_ae33cec9d551_16 (e : Evidence) :
    review check_ae33cec9d551_16 e = .conflict ↔ conflictFacts check_ae33cec9d551_16 e :=
  conflict_iff check_ae33cec9d551_16 e
example : tests check_ae33cec9d551_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西安市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019448cc6c407fd7
原文节选
第二十六条（节选）　禁止以临时加装、更换机动车排气污染控制装置等弄虚作假方式进行定期排放检验。
直接禁止行为
-/
def check_ae33cec9d551_26 : Rule := ⟨.direct, "", "", "以临时加装、更换机动车排气污染控制装置等弄虚作假方式进行定期排放检验"⟩
theorem rule_ae33cec9d551_26 (e : Evidence) :
    review check_ae33cec9d551_26 e = .conflict ↔ conflictFacts check_ae33cec9d551_26 e :=
  conflict_iff check_ae33cec9d551_26 e
example : tests check_ae33cec9d551_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西安市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019448cc6c407fd7
原文节选
第三十六条（节选）　禁止伪造、变造、转借环保标牌。
直接禁止行为
-/
def check_ae33cec9d551_36 : Rule := ⟨.direct, "", "", "伪造、变造、转借环保标牌"⟩
theorem rule_ae33cec9d551_36 (e : Evidence) :
    review check_ae33cec9d551_36 e = .conflict ↔ conflictFacts check_ae33cec9d551_36 e :=
  conflict_iff check_ae33cec9d551_36 e
example : tests check_ae33cec9d551_36 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西安市村镇建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d0a69fb76011a
原文节选
第四十一条（节选）　禁止在村镇公共饮用水源地保护范围内建设厕所、畜禽养殖场、污染型企业或者排放污水以及堆放垃圾和其他废弃物。
直接禁止行为
-/
def check_d93acc19c5bc_41 : Rule := ⟨.direct, "", "", "在村镇公共饮用水源地保护范围内建设厕所、畜禽养殖场、污染型企业或者排放污水以及堆放垃圾和其他废弃物"⟩
theorem rule_d93acc19c5bc_41 (e : Evidence) :
    review check_d93acc19c5bc_41 e = .conflict ↔ conflictFacts check_d93acc19c5bc_41 e :=
  conflict_iff check_d93acc19c5bc_41 e
example : tests check_d93acc19c5bc_41 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西安市查处摩托车和非机动车非法载客若干规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176096748fa3b07
原文节选
第三条（节选）　禁止利用摩托车、电动三轮车、电动自行车、残疾人机动轮椅车、人力三轮车等车辆非法载客。
直接禁止行为
-/
def check_997c5f3dffac_3 : Rule := ⟨.direct, "", "", "利用摩托车、电动三轮车、电动自行车、残疾人机动轮椅车、人力三轮车等车辆非法载客"⟩
theorem rule_997c5f3dffac_3 (e : Evidence) :
    review check_997c5f3dffac_3 e = .conflict ↔ conflictFacts check_997c5f3dffac_3 e :=
  conflict_iff check_997c5f3dffac_3 e
example : tests check_997c5f3dffac_3 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西安市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d662aa72c93
原文节选
第二十九条（节选）　严禁向外国人和外国组织出卖或者赠送。
直接禁止行为
-/
def check_99e3e5a0c876_29 : Rule := ⟨.direct, "", "", "向外国人和外国组织出卖或者赠送"⟩
theorem rule_99e3e5a0c876_29 (e : Evidence) :
    review check_99e3e5a0c876_29 e = .conflict ↔ conflictFacts check_99e3e5a0c876_29 e :=
  conflict_iff check_99e3e5a0c876_29 e
example : tests check_99e3e5a0c876_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西安市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d6650922c9e
原文节选
第三十三条（节选）　具有历史文化价值和近现代优秀的民用建筑，不得进行外围护节能改造。
直接禁止行为
-/
def check_954c46650cc6_33 : Rule := ⟨.direct, "具有历史文化价值和近现代优秀的民用建筑，", "", "进行外围护节能改造"⟩
theorem rule_954c46650cc6_33 (e : Evidence) :
    review check_954c46650cc6_33 e = .conflict ↔ conflictFacts check_954c46650cc6_33 e :=
  conflict_iff check_954c46650cc6_33 e
example : tests check_954c46650cc6_33 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西安市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191970695f8240e
原文节选
第三十七条（节选）　在雨水、污水分流地区，任何单位和个人不得向雨水收集口、雨水管网排放或者倾倒污水和固体废弃物。
直接禁止行为
-/
def check_13c7196527c7_37 : Rule := ⟨.direct, "在雨水、污水分流地区，任何单位和个人", "", "向雨水收集口、雨水管网排放或者倾倒污水和固体废弃物"⟩
theorem rule_13c7196527c7_37 (e : Evidence) :
    review check_13c7196527c7_37 e = .conflict ↔ conflictFacts check_13c7196527c7_37 e :=
  conflict_iff check_13c7196527c7_37 e
example : tests check_13c7196527c7_37 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019193468ba31c1c
原文节选
第三十九条（节选）　业主委员会或者物业服务企业不得转移、隐匿、篡改、毁弃会计凭证、会计账簿、财务会计报告以及其他与财务收支有关的资料。
直接禁止行为
-/
def check_299bd6a0a564_39 : Rule := ⟨.direct, "业主委员会或者物业服务企业", "", "转移、隐匿、篡改、毁弃会计凭证、会计账簿、财务会计报告以及其他与财务收支有关的资料"⟩
theorem rule_299bd6a0a564_39 (e : Evidence) :
    review check_299bd6a0a564_39 e = .conflict ↔ conflictFacts check_299bd6a0a564_39 e :=
  conflict_iff check_299bd6a0a564_39 e
example : tests check_299bd6a0a564_39 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019193468ba31c1c
原文节选
第八十五条（节选）　住宅专项维修资金专项用于物业保修期限届满后物业共用部位、共用设施设备的维修和更新、改造，不得挪作他用。
直接禁止行为
-/
def check_299bd6a0a564_85 : Rule := ⟨.direct, "住宅专项维修资金专项用于物业保修期限届满后物业共用部位、共用设施设备的维修和更新、改造，", "", "挪作他用"⟩
theorem rule_299bd6a0a564_85 (e : Evidence) :
    review check_299bd6a0a564_85 e = .conflict ↔ conflictFacts check_299bd6a0a564_85 e :=
  conflict_iff check_299bd6a0a564_85 e
example : tests check_299bd6a0a564_85 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西安市环境噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f989f1ca8
原文节选
第十九条（节选）　禁止在十二时至十四时、十八时至次日八时之间及高考日、中考日、法定节假日全天在居住区内进行产生噪声、振动的装饰装修作业。
直接禁止行为
-/
def check_0ca721803c3d_19 : Rule := ⟨.direct, "", "", "在十二时至十四时、十八时至次日八时之间及高考日、中考日、法定节假日全天在居住区内进行产生噪声、振动的装饰装修作业"⟩
theorem rule_0ca721803c3d_19 (e : Evidence) :
    review check_0ca721803c3d_19 e = .conflict ↔ conflictFacts check_0ca721803c3d_19 e :=
  conflict_iff check_0ca721803c3d_19 e
example : tests check_0ca721803c3d_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西安市环境噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f989f1ca8
原文节选
第三十五条（节选）　驾驶机动车辆不得在禁鸣区域、路段和时段鸣放喇叭。
直接禁止行为
-/
def check_0ca721803c3d_35 : Rule := ⟨.direct, "驾驶机动车辆", "", "在禁鸣区域、路段和时段鸣放喇叭"⟩
theorem rule_0ca721803c3d_35 (e : Evidence) :
    review check_0ca721803c3d_35 e = .conflict ↔ conflictFacts check_0ca721803c3d_35 e :=
  conflict_iff check_0ca721803c3d_35 e
example : tests check_0ca721803c3d_35 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西安市环境噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f989f1ca8
原文节选
第三十九条（节选）　在本市行政区域内禁止销售、使用和进口不符合国家规定噪声限值标准的产品。
直接禁止行为
-/
def check_0ca721803c3d_39 : Rule := ⟨.direct, "在本市行政区域内", "", "销售、使用和进口不符合国家规定噪声限值标准的产品"⟩
theorem rule_0ca721803c3d_39 (e : Evidence) :
    review check_0ca721803c3d_39 e = .conflict ↔ conflictFacts check_0ca721803c3d_39 e :=
  conflict_iff check_0ca721803c3d_39 e
example : tests check_0ca721803c3d_39 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西安市秦岭生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019193468dc31281
原文节选
第十九条（节选）　不得以行政处罚代替移送。
直接禁止行为
-/
def check_d3c2dd0ec7f5_19 : Rule := ⟨.direct, "", "", "以行政处罚代替移送"⟩
theorem rule_d3c2dd0ec7f5_19 (e : Evidence) :
    review check_d3c2dd0ec7f5_19 e = .conflict ↔ conflictFacts check_d3c2dd0ec7f5_19 e :=
  conflict_iff check_d3c2dd0ec7f5_19 e
example : tests check_d3c2dd0ec7f5_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西安市秦岭生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019193468dc31281
原文节选
第四十五条（节选）　禁止在秦岭二十五度以上陡坡地开垦种植农作物。
直接禁止行为
-/
def check_d3c2dd0ec7f5_45 : Rule := ⟨.direct, "", "", "在秦岭二十五度以上陡坡地开垦种植农作物"⟩
theorem rule_d3c2dd0ec7f5_45 (e : Evidence) :
    review check_d3c2dd0ec7f5_45 e = .conflict ↔ conflictFacts check_d3c2dd0ec7f5_45 e :=
  conflict_iff check_d3c2dd0ec7f5_45 e
example : tests check_d3c2dd0ec7f5_45 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西安市税收保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e224572110
原文节选
第十五条（节选）　财政部门、税务机关不得将获取的涉税信息用于税收保障之外的其他用途。
直接禁止行为
-/
def check_a364d2d0eba5_15 : Rule := ⟨.direct, "财政部门、税务机关", "", "将获取的涉税信息用于税收保障之外的其他用途"⟩
theorem rule_a364d2d0eba5_15 (e : Evidence) :
    review check_a364d2d0eba5_15 e = .conflict ↔ conflictFacts check_a364d2d0eba5_15 e :=
  conflict_iff check_a364d2d0eba5_15 e
example : tests check_a364d2d0eba5_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西安市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79affda20685
原文节选
第二十三条（节选）　不得对拒绝、抵制篡改统计资料或拒绝、抵制编造虚假数据行为的统计人员进行打击报复。
直接禁止行为
-/
def check_96b0e35bfeda_23 : Rule := ⟨.direct, "", "", "对拒绝、抵制篡改统计资料或拒绝、抵制编造虚假数据行为的统计人员进行打击报复"⟩
theorem rule_96b0e35bfeda_23 (e : Evidence) :
    review check_96b0e35bfeda_23 e = .conflict ↔ conflictFacts check_96b0e35bfeda_23 e :=
  conflict_iff check_96b0e35bfeda_23 e
example : tests check_96b0e35bfeda_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西安市股份合作制企业条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f1fdf1c9c
原文节选
第二十五条（节选）　董事长不得兼任经理（厂长）。
直接禁止行为
-/
def check_76c98eb6d021_25 : Rule := ⟨.direct, "董事长", "", "兼任经理（厂长）"⟩
theorem rule_76c98eb6d021_25 (e : Evidence) :
    review check_76c98eb6d021_25 e = .conflict ↔ conflictFacts check_76c98eb6d021_25 e :=
  conflict_iff check_76c98eb6d021_25 e
example : tests check_76c98eb6d021_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西安市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a29bb7836129e
原文节选
第二十一条（节选）　用水实行计量收费，禁止实行包费制。
直接禁止行为
-/
def check_4cd559c5f47e_21 : Rule := ⟨.direct, "用水实行计量收费，", "", "实行包费制"⟩
theorem rule_4cd559c5f47e_21 (e : Evidence) :
    review check_4cd559c5f47e_21 e = .conflict ↔ conflictFacts check_4cd559c5f47e_21 e :=
  conflict_iff check_4cd559c5f47e_21 e
example : tests check_4cd559c5f47e_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西安市行政审批中介服务规定》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c6ba01900c0c797972cd
原文节选
第八条（节选）　对委托人已委托中介服务机构开展的服务事项，审批部门不得再委托同一机构开展该事项的技术性审查。
直接禁止行为
-/
def check_9e51e4e5653c_8 : Rule := ⟨.direct, "对委托人已委托中介服务机构开展的服务事项，审批部门", "", "再委托同一机构开展该事项的技术性审查"⟩
theorem rule_9e51e4e5653c_8 (e : Evidence) :
    review check_9e51e4e5653c_8 e = .conflict ↔ conflictFacts check_9e51e4e5653c_8 e :=
  conflict_iff check_9e51e4e5653c_8 e
example : tests check_9e51e4e5653c_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西安市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173c33d7af9289a
原文节选
第十一条（节选）　禁止在机动车上安装和使用影响交通技术监控设备正常使用的装置。
直接禁止行为
-/
def check_7a974c3dd5b4_11 : Rule := ⟨.direct, "", "", "在机动车上安装和使用影响交通技术监控设备正常使用的装置"⟩
theorem rule_7a974c3dd5b4_11 (e : Evidence) :
    review check_7a974c3dd5b4_11 e = .conflict ↔ conflictFacts check_7a974c3dd5b4_11 e :=
  conflict_iff check_7a974c3dd5b4_11 e
example : tests check_7a974c3dd5b4_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西安市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173c33d7af9289a
原文节选
第二十条（节选）　任何单位和个人未经公安机关交通管理部门同意，不得占用道路设置指路牌、隔离设施、交通标线等设施。
须事先取得同意
-/
def check_7a974c3dd5b4_20 : Rule := ⟨.prior .consent, "任何单位和个人未经公安机关交通管理部门同意，", "未经公安机关交通管理部门同意", "占用道路设置指路牌、隔离设施、交通标线等设施"⟩
theorem rule_7a974c3dd5b4_20 (e : Evidence) :
    review check_7a974c3dd5b4_20 e = .conflict ↔ conflictFacts check_7a974c3dd5b4_20 e :=
  conflict_iff check_7a974c3dd5b4_20 e
example : tests check_7a974c3dd5b4_20 =
    [.conflict, .notTriggered, .conflict, .pending, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西安市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173c33d7af9289a
原文节选
第三十七条（节选）　出租车在道路上临时停车上下乘客应即停即走，不得停车揽客。
直接禁止行为
-/
def check_7a974c3dd5b4_37 : Rule := ⟨.direct, "出租车在道路上临时停车上下乘客应即停即走，", "", "停车揽客"⟩
theorem rule_7a974c3dd5b4_37 (e : Evidence) :
    review check_7a974c3dd5b4_37 e = .conflict ↔ conflictFacts check_7a974c3dd5b4_37 e :=
  conflict_iff check_7a974c3dd5b4_37 e
example : tests check_7a974c3dd5b4_37 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西安市预防和制止家庭暴力条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eba1772b49
原文节选
第四条（节选）　禁止对家庭成员实施家庭暴力。
直接禁止行为
-/
def check_0e210d04a60f_4 : Rule := ⟨.direct, "", "", "对家庭成员实施家庭暴力"⟩
theorem rule_0e210d04a60f_4 (e : Evidence) :
    review check_0e210d04a60f_4 e = .conflict ↔ conflictFacts check_0e210d04a60f_4 e :=
  conflict_iff check_0e210d04a60f_4 e
example : tests check_0e210d04a60f_4 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西安市黑河引水系统保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019193468c0a42d6
原文节选
第十条（节选）　黑河引水管渠控制区域内，禁止修建永久性建筑物、构筑物以及从事其他危及输水安全的行为。
直接禁止行为
-/
def check_f1c3fa3435d7_10 : Rule := ⟨.direct, "黑河引水管渠控制区域内，", "", "修建永久性建筑物、构筑物以及从事其他危及输水安全的行为"⟩
theorem rule_f1c3fa3435d7_10 (e : Evidence) :
    review check_f1c3fa3435d7_10 e = .conflict ↔ conflictFacts check_f1c3fa3435d7_10 e :=
  conflict_iff check_f1c3fa3435d7_10 e
example : tests check_f1c3fa3435d7_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西安市黑河引水系统保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019193468c0a42d6
原文节选
第十三条（节选）　禁止在水库坝体修建码头、渠道、堆放杂物、晾晒粮草。
直接禁止行为
-/
def check_f1c3fa3435d7_13 : Rule := ⟨.direct, "", "", "在水库坝体修建码头、渠道、堆放杂物、晾晒粮草"⟩
theorem rule_f1c3fa3435d7_13 (e : Evidence) :
    review check_f1c3fa3435d7_13 e = .conflict ↔ conflictFacts check_f1c3fa3435d7_13 e :=
  conflict_iff check_f1c3fa3435d7_13 e
example : tests check_f1c3fa3435d7_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西安市黑河引水系统保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019193468c0a42d6
原文节选
第二十条（节选）　黑河引水系统水源一级保护区内禁止新建、改建、扩建与供水设施和保护水源无关的建设项目；
直接禁止行为
-/
def check_f1c3fa3435d7_20 : Rule := ⟨.direct, "黑河引水系统水源一级保护区内", "", "新建、改建、扩建与供水设施和保护水源无关的建设项目"⟩
theorem rule_f1c3fa3435d7_20 (e : Evidence) :
    review check_f1c3fa3435d7_20 e = .conflict ↔ conflictFacts check_f1c3fa3435d7_20 e :=
  conflict_iff check_f1c3fa3435d7_20 e
example : tests check_f1c3fa3435d7_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西安市黑河引水系统保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019193468c0a42d6
原文节选
第二十一条（节选）　黑河引水系统水源保护区范围内，禁止运载有毒化学物品的车辆通行。
直接禁止行为
-/
def check_f1c3fa3435d7_21 : Rule := ⟨.direct, "黑河引水系统水源保护区范围内，", "", "运载有毒化学物品的车辆通行"⟩
theorem rule_f1c3fa3435d7_21 (e : Evidence) :
    review check_f1c3fa3435d7_21 e = .conflict ↔ conflictFacts check_f1c3fa3435d7_21 e :=
  conflict_iff check_f1c3fa3435d7_21 e
example : tests check_f1c3fa3435d7_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
