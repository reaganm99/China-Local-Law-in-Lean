import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《苏州国家历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e4901618cd8f4470312
原文节选
第二十二条（节选）　历史地段保护范围内的建设活动不得改变传统格局和传统风貌。
直接禁止行为
-/
def check_f0485f73fb01_22 : Rule := ⟨.direct, "历史地段保护范围内的建设活动", "", "改变传统格局和传统风貌"⟩
theorem rule_f0485f73fb01_22 (e : Evidence) :
    review check_f0485f73fb01_22 e = .conflict ↔ conflictFacts check_f0485f73fb01_22 e :=
  conflict_iff check_f0485f73fb01_22 e
example : tests check_f0485f73fb01_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《苏州市中小学生心理健康促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9418fd1b3853
原文节选
第三十一条（节选）　禁止对学生实施殴打、恐吓等家庭暴力行为。
直接禁止行为
-/
def check_fc0418839e1d_31 : Rule := ⟨.direct, "", "", "对学生实施殴打、恐吓等家庭暴力行为"⟩
theorem rule_fc0418839e1d_31 (e : Evidence) :
    review check_fc0418839e1d_31 e = .conflict ↔ conflictFacts check_fc0418839e1d_31 e :=
  conflict_iff check_fc0418839e1d_31 e
example : tests check_fc0418839e1d_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《苏州市内河交通安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161c5d8c06805e2
原文节选
第三十一条（节选）　主要干线航道上不得建造影响通航安全的上承式肋拱桥梁。
直接禁止行为
-/
def check_633b3e8c3d07_31 : Rule := ⟨.direct, "主要干线航道上", "", "建造影响通航安全的上承式肋拱桥梁"⟩
theorem rule_633b3e8c3d07_31 (e : Evidence) :
    review check_633b3e8c3d07_31 e = .conflict ↔ conflictFacts check_633b3e8c3d07_31 e :=
  conflict_iff check_633b3e8c3d07_31 e
example : tests check_633b3e8c3d07_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《苏州市内河交通安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161c5d8c06805e2
原文节选
第三十三条（节选）　水面保洁不得影响通航安全。
直接禁止行为
-/
def check_633b3e8c3d07_33 : Rule := ⟨.direct, "水面保洁", "", "影响通航安全"⟩
theorem rule_633b3e8c3d07_33 (e : Evidence) :
    review check_633b3e8c3d07_33 e = .conflict ↔ conflictFacts check_633b3e8c3d07_33 e :=
  conflict_iff check_633b3e8c3d07_33 e
example : tests check_633b3e8c3d07_33 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《苏州市古城墙保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b01618cdc58f30310
原文节选
第十七条（节选）　古城墙的景观亮化工程不得破坏古城墙的结构和风貌。
直接禁止行为
-/
def check_1c723a84d3c9_17 : Rule := ⟨.direct, "古城墙的景观亮化工程", "", "破坏古城墙的结构和风貌"⟩
theorem rule_1c723a84d3c9_17 (e : Evidence) :
    review check_1c723a84d3c9_17 e = .conflict ↔ conflictFacts check_1c723a84d3c9_17 e :=
  conflict_iff check_1c723a84d3c9_17 e
example : tests check_1c723a84d3c9_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《苏州市古村落保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d08fed104b
原文节选
第十六条（节选）　禁止在古村落重点保护区内新建、扩建与古村落保护无关的建（构）筑物。
直接禁止行为
-/
def check_4b4dd3722bfd_16 : Rule := ⟨.direct, "", "", "在古村落重点保护区内新建、扩建与古村落保护无关的建（构）筑物"⟩
theorem rule_4b4dd3722bfd_16 (e : Evidence) :
    review check_4b4dd3722bfd_16 e = .conflict ↔ conflictFacts check_4b4dd3722bfd_16 e :=
  conflict_iff check_4b4dd3722bfd_16 e
example : tests check_4b4dd3722bfd_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《苏州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca420dd965682
原文节选
第三十七条（节选）　运输车辆不得车轮车体带泥上路行驶。
直接禁止行为
-/
def check_de15729894bf_37 : Rule := ⟨.direct, "运输车辆", "", "车轮车体带泥上路行驶"⟩
theorem rule_de15729894bf_37 (e : Evidence) :
    review check_de15729894bf_37 e = .conflict ↔ conflictFacts check_de15729894bf_37 e :=
  conflict_iff check_de15729894bf_37 e
example : tests check_de15729894bf_37 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《苏州市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195414601162524
原文节选
第三十一条（节选）　专业技术检查员不得单独开展安全生产监督检查、生产安全事故调查。
直接禁止行为
-/
def check_a9176b608e05_31 : Rule := ⟨.direct, "专业技术检查员", "", "单独开展安全生产监督检查、生产安全事故调查"⟩
theorem rule_a9176b608e05_31 (e : Evidence) :
    review check_a9176b608e05_31 e = .conflict ↔ conflictFacts check_a9176b608e05_31 e :=
  conflict_iff check_a9176b608e05_31 e
example : tests check_a9176b608e05_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《苏州市实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283de2a97d60
原文节选
第七条（节选）　在文物保护单位的保护范围内不得进行与文物保护无关的建设工程。
直接禁止行为
-/
def check_2e2051e25932_7 : Rule := ⟨.direct, "在文物保护单位的保护范围内", "", "进行与文物保护无关的建设工程"⟩
theorem rule_2e2051e25932_7 (e : Evidence) :
    review check_2e2051e25932_7 e = .conflict ↔ conflictFacts check_2e2051e25932_7 e :=
  conflict_iff check_2e2051e25932_7 e
example : tests check_2e2051e25932_7 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《苏州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9410fdf0377d
原文节选
第二十二条（节选）　网约车经营者和网约车聚合平台不得删除乘客的服务评价。
直接禁止行为
-/
def check_b777bb285ffe_22 : Rule := ⟨.direct, "网约车经营者和网约车聚合平台", "", "删除乘客的服务评价"⟩
theorem rule_b777bb285ffe_22 (e : Evidence) :
    review check_b777bb285ffe_22 e = .conflict ↔ conflictFacts check_b777bb285ffe_22 e :=
  conflict_iff check_b777bb285ffe_22 e
example : tests check_b777bb285ffe_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《苏州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283def357d6d
原文节选
第三十四条（节选）　其他单位或者个人不得撤除、侵占城市道路停车泊位。
直接禁止行为
-/
def check_8cac99031325_34 : Rule := ⟨.direct, "其他单位或者个人", "", "撤除、侵占城市道路停车泊位"⟩
theorem rule_8cac99031325_34 (e : Evidence) :
    review check_8cac99031325_34 e = .conflict ↔ conflictFacts check_8cac99031325_34 e :=
  conflict_iff check_8cac99031325_34 e
example : tests check_8cac99031325_34 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《苏州市排水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c657b30728
原文节选
第十四条（节选）　在雨水、污水分流管道到达的区域，不得将污水排入雨水管道。
直接禁止行为
-/
def check_6104692c48a8_14 : Rule := ⟨.direct, "在雨水、污水分流管道到达的区域，", "", "将污水排入雨水管道"⟩
theorem rule_6104692c48a8_14 (e : Evidence) :
    review check_6104692c48a8_14 e = .conflict ↔ conflictFacts check_6104692c48a8_14 e :=
  conflict_iff check_6104692c48a8_14 e
example : tests check_6104692c48a8_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《苏州市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084004c7f1f7d
原文节选
第二十一条（节选）　河道保护范围内不得建设与防洪无关的工矿工程设施。
直接禁止行为
-/
def check_11feb2690c8f_21 : Rule := ⟨.direct, "河道保护范围内", "", "建设与防洪无关的工矿工程设施"⟩
theorem rule_11feb2690c8f_21 (e : Evidence) :
    review check_11feb2690c8f_21 e = .conflict ↔ conflictFacts check_11feb2690c8f_21 e :=
  conflict_iff check_11feb2690c8f_21 e
example : tests check_11feb2690c8f_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《苏州市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084004c7f1f7d
原文节选
第二十五条（节选）　市、县级市（区）行政区域内的水域面积总量不得人为减少。
直接禁止行为
-/
def check_11feb2690c8f_25 : Rule := ⟨.direct, "市、县级市（区）行政区域内的水域面积总量", "", "人为减少"⟩
theorem rule_11feb2690c8f_25 (e : Evidence) :
    review check_11feb2690c8f_25 e = .conflict ↔ conflictFacts check_11feb2690c8f_25 e :=
  conflict_iff check_11feb2690c8f_25 e
example : tests check_11feb2690c8f_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《苏州市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084004c7f1f7d
原文节选
第三十四条（节选）　禁止非法侵占和违法利用、占用河湖水域和岸线、围湖造地、围垦河道、填埋河湖。
直接禁止行为
-/
def check_11feb2690c8f_34 : Rule := ⟨.direct, "", "", "非法侵占和违法利用、占用河湖水域和岸线、围湖造地、围垦河道、填埋河湖"⟩
theorem rule_11feb2690c8f_34 (e : Evidence) :
    review check_11feb2690c8f_34 e = .conflict ↔ conflictFacts check_11feb2690c8f_34 e :=
  conflict_iff check_11feb2690c8f_34 e
example : tests check_11feb2690c8f_34 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《苏州市消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834e46a74ef
原文节选
第二十五条（节选）　人员密集场所的用餐区不得放置、直接使用瓶装燃气。
直接禁止行为
-/
def check_cc9c866624d6_25 : Rule := ⟨.direct, "人员密集场所的用餐区", "", "放置、直接使用瓶装燃气"⟩
theorem rule_cc9c866624d6_25 (e : Evidence) :
    review check_cc9c866624d6_25 e = .conflict ↔ conflictFacts check_cc9c866624d6_25 e :=
  conflict_iff check_cc9c866624d6_25 e
example : tests check_cc9c866624d6_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《苏州市消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834e46a74ef
原文节选
第三十二条（节选）　公安消防队、政府专职消防队扑救火灾和应急救援，不得收取任何费用。
直接禁止行为
-/
def check_cc9c866624d6_32 : Rule := ⟨.direct, "公安消防队、政府专职消防队扑救火灾和应急救援，", "", "收取任何费用"⟩
theorem rule_cc9c866624d6_32 (e : Evidence) :
    review check_cc9c866624d6_32 e = .conflict ↔ conflictFacts check_cc9c866624d6_32 e :=
  conflict_iff check_cc9c866624d6_32 e
example : tests check_cc9c866624d6_32 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《苏州市献血条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a54ef814060
原文节选
第十九条（节选）　禁止非法组织他人出卖血液。
直接禁止行为
-/
def check_c99da1dd989b_19 : Rule := ⟨.direct, "", "", "非法组织他人出卖血液"⟩
theorem rule_c99da1dd989b_19 (e : Evidence) :
    review check_c99da1dd989b_19 e = .conflict ↔ conflictFacts check_c99da1dd989b_19 e :=
  conflict_iff check_c99da1dd989b_19 e
example : tests check_c99da1dd989b_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《苏州市献血条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a54ef814060
原文节选
第三十二条（节选）　《无偿献血证》和《完成献血计划证》不得伪造、涂改、出卖、转让和出借。
直接禁止行为
-/
def check_c99da1dd989b_32 : Rule := ⟨.direct, "《无偿献血证》和《完成献血计划证》", "", "伪造、涂改、出卖、转让和出借"⟩
theorem rule_c99da1dd989b_32 (e : Evidence) :
    review check_c99da1dd989b_32 e = .conflict ↔ conflictFacts check_c99da1dd989b_32 e :=
  conflict_iff check_c99da1dd989b_32 e
example : tests check_c99da1dd989b_32 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《苏州市禁止开山采石条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da018435dd08fd1786
原文节选
第三条（节选）　自然资源和规划主管部门负责本行政区域内禁止开山采石的监督管理工作。
直接禁止行为
-/
def check_c9844a72defe_3 : Rule := ⟨.direct, "自然资源和规划主管部门负责本行政区域内", "", "开山采石的监督管理工作"⟩
theorem rule_c9844a72defe_3 (e : Evidence) :
    review check_c9844a72defe_3 e = .conflict ↔ conflictFacts check_c9844a72defe_3 e :=
  conflict_iff check_c9844a72defe_3 e
example : tests check_c9844a72defe_3 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《苏州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018435dcdbde1907
原文节选
第三十七条（节选）　禁止和限制携带的物品目录由轨道交通经营单位在车站显著位置公示。
直接禁止行为
-/
def check_b805f67a0e0e_37 : Rule := ⟨.direct, "", "", "和限制携带的物品目录由轨道交通经营单位在车站显著位置公示"⟩
theorem rule_b805f67a0e0e_37 (e : Evidence) :
    review check_b805f67a0e0e_37 e = .conflict ↔ conflictFacts check_b805f67a0e0e_37 e :=
  conflict_iff check_b805f67a0e0e_37 e
example : tests check_b805f67a0e0e_37 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《苏州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018435dcdbde1907
原文节选
第五十条（节选）　禁止其他车辆和行人进入有轨电车专用车道。
直接禁止行为
-/
def check_b805f67a0e0e_50 : Rule := ⟨.direct, "", "", "其他车辆和行人进入有轨电车专用车道"⟩
theorem rule_b805f67a0e0e_50 (e : Evidence) :
    review check_b805f67a0e0e_50 e = .conflict ↔ conflictFacts check_b805f67a0e0e_50 e :=
  conflict_iff check_b805f67a0e0e_50 e
example : tests check_b805f67a0e0e_50 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《苏州市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f1861af20604
原文节选
第三十七条（节选）　行人不得在车行道上乞讨、兜售物品、散发宣传品等。
直接禁止行为
-/
def check_8c99fac24514_37 : Rule := ⟨.direct, "行人", "", "在车行道上乞讨、兜售物品、散发宣传品等"⟩
theorem rule_8c99fac24514_37 (e : Evidence) :
    review check_8c99fac24514_37 e = .conflict ↔ conflictFacts check_8c99fac24514_37 e :=
  conflict_iff check_8c99fac24514_37 e
example : tests check_8c99fac24514_37 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《苏州市长江防洪工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a251c675b06c4
原文节选
第十一条（节选）　在防洪工程管理范围和保护范围内，禁止从事危害防洪工程安全的行为。
直接禁止行为
-/
def check_0f3546ea7ea9_11 : Rule := ⟨.direct, "在防洪工程管理范围和保护范围内，", "", "从事危害防洪工程安全的行为"⟩
theorem rule_0f3546ea7ea9_11 (e : Evidence) :
    review check_0f3546ea7ea9_11 e = .conflict ↔ conflictFacts check_0f3546ea7ea9_11 e :=
  conflict_iff check_0f3546ea7ea9_11 e
example : tests check_0f3546ea7ea9_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《苏州市阳澄湖水源水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a1ce82f7c95
原文节选
第二十五条（节选）　禁止使用炸鱼、毒鱼、电鱼等破坏阳澄湖渔业资源和渔业水域生态环境的方法进行捕捞。
直接禁止行为
-/
def check_82c769c05924_25 : Rule := ⟨.direct, "", "", "使用炸鱼、毒鱼、电鱼等破坏阳澄湖渔业资源和渔业水域生态环境的方法进行捕捞"⟩
theorem rule_82c769c05924_25 (e : Evidence) :
    review check_82c769c05924_25 e = .conflict ↔ conflictFacts check_82c769c05924_25 e :=
  conflict_iff check_82c769c05924_25 e
example : tests check_82c769c05924_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
