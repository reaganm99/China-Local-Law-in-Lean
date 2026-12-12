import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《徐州市云龙湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8564d0939
原文节选
第十二条（节选）　在风景区外围保护地带内，不得建设破坏景观、污染环境、妨碍游览的建筑物、构筑物或者设施。
直接禁止行为
-/
def check_1cd05361d3a9_12 : Rule := ⟨.direct, "在风景区外围保护地带内，", "", "建设破坏景观、污染环境、妨碍游览的建筑物、构筑物或者设施"⟩
theorem rule_1cd05361d3a9_12 (e : Evidence) :
    review check_1cd05361d3a9_12 e = .conflict ↔ conflictFacts check_1cd05361d3a9_12 e :=
  conflict_iff check_1cd05361d3a9_12 e
example : tests check_1cd05361d3a9_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《徐州市云龙湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8564d0939
原文节选
第十五条（节选）　不得擅自砍伐、移植风景区内的林木。
擅自行为限制
-/
def check_1cd05361d3a9_15 : Rule := ⟨.unilateral, "", "擅自", "砍伐、移植风景区内的林木"⟩
theorem rule_1cd05361d3a9_15 (e : Evidence) :
    review check_1cd05361d3a9_15 e = .conflict ↔ conflictFacts check_1cd05361d3a9_15 e :=
  conflict_iff check_1cd05361d3a9_15 e
example : tests check_1cd05361d3a9_15 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《徐州市农村公路保护条例》
https://flk.npc.gov.cn/detail?id=ff808181865494e9018657fe68483d72
原文节选
第七条（节选）　农村公路管理、养护资金实行专款专用，任何单位和个人不得截留、挪用、挤占。
直接禁止行为
-/
def check_80198ae73d36_7 : Rule := ⟨.direct, "农村公路管理、养护资金实行专款专用，任何单位和个人", "", "截留、挪用、挤占"⟩
theorem rule_80198ae73d36_7 (e : Evidence) :
    review check_80198ae73d36_7 e = .conflict ↔ conflictFacts check_80198ae73d36_7 e :=
  conflict_iff check_80198ae73d36_7 e
example : tests check_80198ae73d36_7 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《徐州市出租汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b731050d17709
原文节选
第十一条（节选）　非出租汽车不得装配出租汽车专用或者相似的设施设备和标识。
直接禁止行为
-/
def check_c6581baf50d3_11 : Rule := ⟨.direct, "非出租汽车", "", "装配出租汽车专用或者相似的设施设备和标识"⟩
theorem rule_c6581baf50d3_11 (e : Evidence) :
    review check_c6581baf50d3_11 e = .conflict ↔ conflictFacts check_c6581baf50d3_11 e :=
  conflict_iff check_c6581baf50d3_11 e
example : tests check_c6581baf50d3_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《徐州市出租汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b731050d17709
原文节选
第二十九条（节选）　任何企业和个人不得以私人小客车合乘的名义变相从事出租汽车客运经营活动。
直接禁止行为
-/
def check_c6581baf50d3_29 : Rule := ⟨.direct, "任何企业和个人", "", "以私人小客车合乘的名义变相从事出租汽车客运经营活动"⟩
theorem rule_c6581baf50d3_29 (e : Evidence) :
    review check_c6581baf50d3_29 e = .conflict ↔ conflictFacts check_c6581baf50d3_29 e :=
  conflict_iff check_c6581baf50d3_29 e
example : tests check_c6581baf50d3_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《徐州市出租汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b731050d17709
原文节选
第四十五条（节选）　交通运输主管部门的执法人员在出租汽车客运经营场所、机场、车站、码头、旅游景区以及其他道路上实施出租汽车客运监督检查时不得影响道路畅通。
直接禁止行为
-/
def check_c6581baf50d3_45 : Rule := ⟨.direct, "交通运输主管部门的执法人员在出租汽车客运经营场所、机场、车站、码头、旅游景区以及其他道路上实施出租汽车客运监督检查时", "", "影响道路畅通"⟩
theorem rule_c6581baf50d3_45 (e : Evidence) :
    review check_c6581baf50d3_45 e = .conflict ↔ conflictFacts check_c6581baf50d3_45 e :=
  conflict_iff check_c6581baf50d3_45 e
example : tests check_c6581baf50d3_45 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《徐州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bb8a3801b6a
原文节选
第十九条（节选）　经依法批准的历史文化名城、街区、名镇、名村、传统村落保护规划，不得擅自调整或者修改；
擅自行为限制
-/
def check_ce53811ab09c_19 : Rule := ⟨.unilateral, "经依法批准的历史文化名城、街区、名镇、名村、传统村落保护规划，", "擅自", "调整或者修改"⟩
theorem rule_ce53811ab09c_19 (e : Evidence) :
    review check_ce53811ab09c_19 e = .conflict ↔ conflictFacts check_ce53811ab09c_19 e :=
  conflict_iff check_ce53811ab09c_19 e
example : tests check_ce53811ab09c_19 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《徐州市城乡供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c85a3d093d
原文节选
第十二条（节选）　城乡供水一体化供水管网到达的区域，禁止新建自备水井；
直接禁止行为
-/
def check_150bbff7aa16_12 : Rule := ⟨.direct, "城乡供水一体化供水管网到达的区域，", "", "新建自备水井"⟩
theorem rule_150bbff7aa16_12 (e : Evidence) :
    review check_150bbff7aa16_12 e = .conflict ↔ conflictFacts check_150bbff7aa16_12 e :=
  conflict_iff check_150bbff7aa16_12 e
example : tests check_150bbff7aa16_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《徐州市城乡供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c85a3d093d
原文节选
第三十三条（节选）　在城乡供水设施保护范围内，不得建设建（构）筑物。
直接禁止行为
-/
def check_150bbff7aa16_33 : Rule := ⟨.direct, "在城乡供水设施保护范围内，", "", "建设建（构）筑物"⟩
theorem rule_150bbff7aa16_33 (e : Evidence) :
    review check_150bbff7aa16_33 e = .conflict ↔ conflictFacts check_150bbff7aa16_33 e :=
  conflict_iff check_150bbff7aa16_33 e
example : tests check_150bbff7aa16_33 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《徐州市城市地下空间开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc4562b9320d8
原文节选
第四十二条（节选）　地下公共停车场、综合管廊、公共连通通道等设施，不得分割进行登记。
直接禁止行为
-/
def check_54790fd5b64a_42 : Rule := ⟨.direct, "地下公共停车场、综合管廊、公共连通通道等设施，", "", "分割进行登记"⟩
theorem rule_54790fd5b64a_42 (e : Evidence) :
    review check_54790fd5b64a_42 e = .conflict ↔ conflictFacts check_54790fd5b64a_42 e :=
  conflict_iff check_54790fd5b64a_42 e
example : tests check_54790fd5b64a_42 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《徐州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cacbf30b37
原文节选
第七条（节选）　禁止在快慢车道、人行道、安全岛、交通隔离设施、路名牌、站牌、电线杆、行道树、绿篱、桥梁栏杆等上晾晒、吊挂有碍市容的物品。
直接禁止行为
-/
def check_17f102269b67_7 : Rule := ⟨.direct, "", "", "在快慢车道、人行道、安全岛、交通隔离设施、路名牌、站牌、电线杆、行道树、绿篱、桥梁栏杆等上晾晒、吊挂有碍市容的物品"⟩
theorem rule_17f102269b67_7 (e : Evidence) :
    review check_17f102269b67_7 e = .conflict ↔ conflictFacts check_17f102269b67_7 e :=
  conflict_iff check_17f102269b67_7 e
example : tests check_17f102269b67_7 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《徐州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cacbf30b37
原文节选
第八条（节选）　禁止在城市建筑物、雕塑、设施以及树木上涂写、刻画。
直接禁止行为
-/
def check_17f102269b67_8 : Rule := ⟨.direct, "", "", "在城市建筑物、雕塑、设施以及树木上涂写、刻画"⟩
theorem rule_17f102269b67_8 (e : Evidence) :
    review check_17f102269b67_8 e = .conflict ↔ conflictFacts check_17f102269b67_8 e :=
  conflict_iff check_17f102269b67_8 e
example : tests check_17f102269b67_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《徐州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cacbf30b37
原文节选
第九条（节选）　市区主要道路和重要路段两侧临街建筑物的阳台、平台、外走廊等堆放杂物不得露出护栏；
直接禁止行为
-/
def check_17f102269b67_9 : Rule := ⟨.direct, "市区主要道路和重要路段两侧临街建筑物的阳台、平台、外走廊等堆放杂物", "", "露出护栏"⟩
theorem rule_17f102269b67_9 (e : Evidence) :
    review check_17f102269b67_9 e = .conflict ↔ conflictFacts check_17f102269b67_9 e :=
  conflict_iff check_17f102269b67_9 e
example : tests check_17f102269b67_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《徐州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cacbf30b37
原文节选
第十二条（节选）　禁止在市区主、次道路两侧占道设置或者在临街墙体离地面二米以内悬挂设置空调压缩机和排气扇。
直接禁止行为
-/
def check_17f102269b67_12 : Rule := ⟨.direct, "", "", "在市区主、次道路两侧占道设置或者在临街墙体离地面二米以内悬挂设置空调压缩机和排气扇"⟩
theorem rule_17f102269b67_12 (e : Evidence) :
    review check_17f102269b67_12 e = .conflict ↔ conflictFacts check_17f102269b67_12 e :=
  conflict_iff check_17f102269b67_12 e
example : tests check_17f102269b67_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《徐州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cacbf30b37
原文节选
第二十四条（节选）　禁止向路面、场地、河道洒泼、倾倒污水、泔汁、炉灰和丢弃废食具及其他废弃物；
直接禁止行为
-/
def check_17f102269b67_24 : Rule := ⟨.direct, "", "", "向路面、场地、河道洒泼、倾倒污水、泔汁、炉灰和丢弃废食具及其他废弃物"⟩
theorem rule_17f102269b67_24 (e : Evidence) :
    review check_17f102269b67_24 e = .conflict ↔ conflictFacts check_17f102269b67_24 e :=
  conflict_iff check_17f102269b67_24 e
example : tests check_17f102269b67_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《徐州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cacbf30b37
原文节选
第二十五条（节选）　禁止占道清洗车辆。
直接禁止行为
-/
def check_17f102269b67_25 : Rule := ⟨.direct, "", "", "占道清洗车辆"⟩
theorem rule_17f102269b67_25 (e : Evidence) :
    review check_17f102269b67_25 e = .conflict ↔ conflictFacts check_17f102269b67_25 e :=
  conflict_iff check_17f102269b67_25 e
example : tests check_17f102269b67_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《徐州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cacbf30b37
原文节选
第二十八条（节选）　禁止在道路、广场及其他露天场所或者公共垃圾容器内焚烧树叶、树枝以及其他可燃垃圾和有毒、有害物质。
直接禁止行为
-/
def check_17f102269b67_28 : Rule := ⟨.direct, "", "", "在道路、广场及其他露天场所或者公共垃圾容器内焚烧树叶、树枝以及其他可燃垃圾和有毒、有害物质"⟩
theorem rule_17f102269b67_28 (e : Evidence) :
    review check_17f102269b67_28 e = .conflict ↔ conflictFacts check_17f102269b67_28 e :=
  conflict_iff check_17f102269b67_28 e
example : tests check_17f102269b67_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《徐州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cacbf30b37
原文节选
第三十二条（节选）　禁止从楼上抛掷废弃物品。
直接禁止行为
-/
def check_17f102269b67_32 : Rule := ⟨.direct, "", "", "从楼上抛掷废弃物品"⟩
theorem rule_17f102269b67_32 (e : Evidence) :
    review check_17f102269b67_32 e = .conflict ↔ conflictFacts check_17f102269b67_32 e :=
  conflict_iff check_17f102269b67_32 e
example : tests check_17f102269b67_32 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《徐州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6ef931600a92
原文节选
第十九条（节选）　公园绿地、防护绿地、道路绿地、其他绿地内配套建设的公共建筑、设施，不得擅自扩建或者改变性质和用途。
擅自行为限制
-/
def check_8d4a2f4ec2d1_19 : Rule := ⟨.unilateral, "公园绿地、防护绿地、道路绿地、其他绿地内配套建设的公共建筑、设施，", "擅自", "扩建或者改变性质和用途"⟩
theorem rule_8d4a2f4ec2d1_19 (e : Evidence) :
    review check_8d4a2f4ec2d1_19 e = .conflict ↔ conflictFacts check_8d4a2f4ec2d1_19 e :=
  conflict_iff check_8d4a2f4ec2d1_19 e
example : tests check_8d4a2f4ec2d1_19 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《徐州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6ef931600a92
原文节选
第三十五条（节选）　永久性绿地不得占用或者改变用途。
直接禁止行为
-/
def check_8d4a2f4ec2d1_35 : Rule := ⟨.direct, "永久性绿地", "", "占用或者改变用途"⟩
theorem rule_8d4a2f4ec2d1_35 (e : Evidence) :
    review check_8d4a2f4ec2d1_35 e = .conflict ↔ conflictFacts check_8d4a2f4ec2d1_35 e :=
  conflict_iff check_8d4a2f4ec2d1_35 e
example : tests check_8d4a2f4ec2d1_35 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《徐州市学前教育管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d419d71336
原文节选
第二十三条（节选）　任何单位和个人不得侵占、破坏学前教育设施；
直接禁止行为
-/
def check_1c57a82d2139_23 : Rule := ⟨.direct, "任何单位和个人", "", "侵占、破坏学前教育设施"⟩
theorem rule_1c57a82d2139_23 (e : Evidence) :
    review check_1c57a82d2139_23 e = .conflict ↔ conflictFacts check_1c57a82d2139_23 e :=
  conflict_iff check_1c57a82d2139_23 e
example : tests check_1c57a82d2139_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《徐州市山林资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288713c03e8c
原文节选
第十三条（节选）　山林红线保护区内禁止经营性房地产开发等工程建设；
直接禁止行为
-/
def check_3c4888a1fbf9_13 : Rule := ⟨.direct, "山林红线保护区内", "", "经营性房地产开发等工程建设"⟩
theorem rule_3c4888a1fbf9_13 (e : Evidence) :
    review check_3c4888a1fbf9_13 e = .conflict ↔ conflictFacts check_3c4888a1fbf9_13 e :=
  conflict_iff check_3c4888a1fbf9_13 e
example : tests check_3c4888a1fbf9_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《徐州市市区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017efc61d6d954c9
原文节选
第二十三条（节选）　不具备活禽经营及屠宰条件的农贸市场，禁止活禽入场经营。
直接禁止行为
-/
def check_43566d1db24d_23 : Rule := ⟨.direct, "不具备活禽经营及屠宰条件的农贸市场，", "", "活禽入场经营"⟩
theorem rule_43566d1db24d_23 (e : Evidence) :
    review check_43566d1db24d_23 e = .conflict ↔ conflictFacts check_43566d1db24d_23 e :=
  conflict_iff check_43566d1db24d_23 e
example : tests check_43566d1db24d_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《徐州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0806fc2210f59
原文节选
第十八条（节选）　禁止违法占用广场、人行道等公共区域停放车辆。
直接禁止行为
-/
def check_8f2932b79cb1_18 : Rule := ⟨.direct, "", "", "违法占用广场、人行道等公共区域停放车辆"⟩
theorem rule_8f2932b79cb1_18 (e : Evidence) :
    review check_8f2932b79cb1_18 e = .conflict ↔ conflictFacts check_8f2932b79cb1_18 e :=
  conflict_iff check_8f2932b79cb1_18 e
example : tests check_8f2932b79cb1_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《徐州市建筑装饰装修条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73205ba878ce
原文节选
第十五条（节选）　禁止生产、销售和使用质量不合格、国家明令淘汰或者不符合国家室内环境污染控制等相关规范和标准的建筑装饰装修材料。
直接禁止行为
-/
def check_b363c780c26b_15 : Rule := ⟨.direct, "", "", "生产、销售和使用质量不合格、国家明令淘汰或者不符合国家室内环境污染控制等相关规范和标准的建筑装饰装修材料"⟩
theorem rule_b363c780c26b_15 (e : Evidence) :
    review check_b363c780c26b_15 e = .conflict ↔ conflictFacts check_b363c780c26b_15 e :=
  conflict_iff check_b363c780c26b_15 e
example : tests check_b363c780c26b_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《徐州市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080728cc31c3b
原文节选
第十一条（节选）　禁止擅自从事填沟造地和非因防洪需要的河道硬化、截弯取直等影响排水功能的行为。
擅自行为限制
-/
def check_a5a38bfea25f_11 : Rule := ⟨.unilateral, "", "擅自", "从事填沟造地和非因防洪需要的河道硬化、截弯取直等影响排水功能的行为"⟩
theorem rule_a5a38bfea25f_11 (e : Evidence) :
    review check_a5a38bfea25f_11 e = .conflict ↔ conflictFacts check_a5a38bfea25f_11 e :=
  conflict_iff check_a5a38bfea25f_11 e
example : tests check_a5a38bfea25f_11 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《徐州市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080728cc31c3b
原文节选
第三十三条（节选）　禁止混接雨水、污水管网。
直接禁止行为
-/
def check_a5a38bfea25f_33 : Rule := ⟨.direct, "", "", "混接雨水、污水管网"⟩
theorem rule_a5a38bfea25f_33 (e : Evidence) :
    review check_a5a38bfea25f_33 e = .conflict ↔ conflictFacts check_a5a38bfea25f_33 e :=
  conflict_iff check_a5a38bfea25f_33 e
example : tests check_a5a38bfea25f_33 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《徐州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f86f4c70315
原文节选
第十七条（节选）　通过合法途径处理医疗纠纷，不得在医疗场所寻衅滋事、聚众闹事。
直接禁止行为
-/
def check_ff3fe3fcde9a_17 : Rule := ⟨.direct, "通过合法途径处理医疗纠纷，", "", "在医疗场所寻衅滋事、聚众闹事"⟩
theorem rule_ff3fe3fcde9a_17 (e : Evidence) :
    review check_ff3fe3fcde9a_17 e = .conflict ↔ conflictFacts check_ff3fe3fcde9a_17 e :=
  conflict_iff check_ff3fe3fcde9a_17 e
example : tests check_ff3fe3fcde9a_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《徐州市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efc5da3e27f95
原文节选
第十三条（节选）　利用自然资源开发旅游项目，不得破坏景观、污染环境。
直接禁止行为
-/
def check_fd78f67ece92_13 : Rule := ⟨.direct, "利用自然资源开发旅游项目，", "", "破坏景观、污染环境"⟩
theorem rule_fd78f67ece92_13 (e : Evidence) :
    review check_fd78f67ece92_13 e = .conflict ↔ conflictFacts check_fd78f67ece92_13 e :=
  conflict_iff check_fd78f67ece92_13 e
example : tests check_fd78f67ece92_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《徐州市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efc5da3e27f95
原文节选
第二十九条（节选）　不得采取欺诈、胁迫或者与他人恶意串通等手段招徕旅游者。
直接禁止行为
-/
def check_fd78f67ece92_29 : Rule := ⟨.direct, "", "", "采取欺诈、胁迫或者与他人恶意串通等手段招徕旅游者"⟩
theorem rule_fd78f67ece92_29 (e : Evidence) :
    review check_fd78f67ece92_29 e = .conflict ↔ conflictFacts check_fd78f67ece92_29 e :=
  conflict_iff check_fd78f67ece92_29 e
example : tests check_fd78f67ece92_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《徐州市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efc5da3e27f95
原文节选
第三十一条（节选）　导游证仅限本人使用，不得涂改、出借或者出租。
直接禁止行为
-/
def check_fd78f67ece92_31 : Rule := ⟨.direct, "导游证仅限本人使用，", "", "涂改、出借或者出租"⟩
theorem rule_fd78f67ece92_31 (e : Evidence) :
    review check_fd78f67ece92_31 e = .conflict ↔ conflictFacts check_fd78f67ece92_31 e :=
  conflict_iff check_fd78f67ece92_31 e
example : tests check_fd78f67ece92_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《徐州市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efc5da3e27f95
原文节选
第三十六条（节选）　不得尾随、纠缠、欺诈、胁迫旅游者购买商品或者接受有偿服务。
直接禁止行为
-/
def check_fd78f67ece92_36 : Rule := ⟨.direct, "", "", "尾随、纠缠、欺诈、胁迫旅游者购买商品或者接受有偿服务"⟩
theorem rule_fd78f67ece92_36 (e : Evidence) :
    review check_fd78f67ece92_36 e = .conflict ↔ conflictFacts check_fd78f67ece92_36 e :=
  conflict_iff check_fd78f67ece92_36 e
example : tests check_fd78f67ece92_36 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《徐州市景区土地和建筑物管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6668f1564
原文节选
第十一条（节选）　禁止行政机关、事业单位和人民团体等组织利用景区内的国有建设用地和建筑物进行担保。
直接禁止行为
-/
def check_60a15d8de365_11 : Rule := ⟨.direct, "", "", "行政机关、事业单位和人民团体等组织利用景区内的国有建设用地和建筑物进行担保"⟩
theorem rule_60a15d8de365_11 (e : Evidence) :
    review check_60a15d8de365_11 e = .conflict ↔ conflictFacts check_60a15d8de365_11 e :=
  conflict_iff check_60a15d8de365_11 e
example : tests check_60a15d8de365_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《徐州市村集体经济组织财务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efc42de006b01
原文节选
第六条（节选）　村集体经济组织的主要负责人、分管财务的负责人、会计人员及其近亲属不得担任监事会成员。
直接禁止行为
-/
def check_430f518651dd_6 : Rule := ⟨.direct, "村集体经济组织的主要负责人、分管财务的负责人、会计人员及其近亲属", "", "担任监事会成员"⟩
theorem rule_430f518651dd_6 (e : Evidence) :
    review check_430f518651dd_6 e = .conflict ↔ conflictFacts check_430f518651dd_6 e :=
  conflict_iff check_430f518651dd_6 e
example : tests check_430f518651dd_6 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《徐州市村集体经济组织财务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efc42de006b01
原文节选
第十三条（节选）　禁止无据收款。
直接禁止行为
-/
def check_430f518651dd_13 : Rule := ⟨.direct, "", "", "无据收款"⟩
theorem rule_430f518651dd_13 (e : Evidence) :
    review check_430f518651dd_13 e = .conflict ↔ conflictFacts check_430f518651dd_13 e :=
  conflict_iff check_430f518651dd_13 e
example : tests check_430f518651dd_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《徐州市村集体经济组织财务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efc42de006b01
原文节选
第十六条（节选）　村集体经济组织及其管理人员，不得以村集体资产为其他单位或者个人的债务提供担保。
直接禁止行为
-/
def check_430f518651dd_16 : Rule := ⟨.direct, "村集体经济组织及其管理人员，", "", "以村集体资产为其他单位或者个人的债务提供担保"⟩
theorem rule_430f518651dd_16 (e : Evidence) :
    review check_430f518651dd_16 e = .conflict ↔ conflictFacts check_430f518651dd_16 e :=
  conflict_iff check_430f518651dd_16 e
example : tests check_430f518651dd_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《徐州市村集体经济组织财务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efc42de006b01
原文节选
第二十条（节选）　村集体经济组织的主要负责人、分管财务的负责人及其近亲属不得担任本村会计人员。
直接禁止行为
-/
def check_430f518651dd_20 : Rule := ⟨.direct, "村集体经济组织的主要负责人、分管财务的负责人及其近亲属", "", "担任本村会计人员"⟩
theorem rule_430f518651dd_20 (e : Evidence) :
    review check_430f518651dd_20 e = .conflict ↔ conflictFacts check_430f518651dd_20 e :=
  conflict_iff check_430f518651dd_20 e
example : tests check_430f518651dd_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《徐州市水路交通运输条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08073c7830f7e
原文节选
第二十五条（节选）　无船名、无船籍港、无船舶证书的船舶不得在通航水域航行、作业。
直接禁止行为
-/
def check_ce61188afabf_25 : Rule := ⟨.direct, "无船名、无船籍港、无船舶证书的船舶", "", "在通航水域航行、作业"⟩
theorem rule_ce61188afabf_25 (e : Evidence) :
    review check_ce61188afabf_25 e = .conflict ↔ conflictFacts check_ce61188afabf_25 e :=
  conflict_iff check_ce61188afabf_25 e
example : tests check_ce61188afabf_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《徐州市水路交通运输条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08073c7830f7e
原文节选
第二十八条（节选）　内河通航水域不得规划建设由游客自行操控的体验休闲、趣味竞技等影响通航安全的水上游览项目。
直接禁止行为
-/
def check_ce61188afabf_28 : Rule := ⟨.direct, "内河通航水域", "", "规划建设由游客自行操控的体验休闲、趣味竞技等影响通航安全的水上游览项目"⟩
theorem rule_ce61188afabf_28 (e : Evidence) :
    review check_ce61188afabf_28 e = .conflict ↔ conflictFacts check_ce61188afabf_28 e :=
  conflict_iff check_ce61188afabf_28 e
example : tests check_ce61188afabf_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《徐州市河湖管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7630d2db23d1
原文节选
第三十条（节选）　河湖管理范围内不得建设住宅、商业用房、办公用房、厂房、宾馆、饭店以及其他与河湖管理无关、侵占水域岸线、破坏水环境的建筑物。
直接禁止行为
-/
def check_1e49854159e3_30 : Rule := ⟨.direct, "河湖管理范围内", "", "建设住宅、商业用房、办公用房、厂房、宾馆、饭店以及其他与河湖管理无关、侵占水域岸线、破坏水环境的建筑物"⟩
theorem rule_1e49854159e3_30 (e : Evidence) :
    review check_1e49854159e3_30 e = .conflict ↔ conflictFacts check_1e49854159e3_30 e :=
  conflict_iff check_1e49854159e3_30 e
example : tests check_1e49854159e3_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《徐州市河湖管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7630d2db23d1
原文节选
第三十一条（节选）　河道管理范围外的保护范围内，不得擅自建设与防洪无关的工程设施。
擅自行为限制
-/
def check_1e49854159e3_31 : Rule := ⟨.unilateral, "河道管理范围外的保护范围内，", "擅自", "建设与防洪无关的工程设施"⟩
theorem rule_1e49854159e3_31 (e : Evidence) :
    review check_1e49854159e3_31 e = .conflict ↔ conflictFacts check_1e49854159e3_31 e :=
  conflict_iff check_1e49854159e3_31 e
example : tests check_1e49854159e3_31 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《徐州市消防救援条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7285ec706920
原文节选
第十二条（节选）　禁止在人员密集场所、高层民用建筑设置影响逃生和灭火救援的广告牌、防盗窗（网）、铁栅栏等障碍物。
直接禁止行为
-/
def check_352ab8a51149_12 : Rule := ⟨.direct, "", "", "在人员密集场所、高层民用建筑设置影响逃生和灭火救援的广告牌、防盗窗（网）、铁栅栏等障碍物"⟩
theorem rule_352ab8a51149_12 (e : Evidence) :
    review check_352ab8a51149_12 e = .conflict ↔ conflictFacts check_352ab8a51149_12 e :=
  conflict_iff check_352ab8a51149_12 e
example : tests check_352ab8a51149_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《徐州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ef77fc90a88
原文节选
第十条（节选）　不得在建筑物的地下室、半地下室新设网吧、夜总会、酒吧、剧本杀、密室逃脱等公共娱乐场所。
直接禁止行为
-/
def check_87418de26d2b_10 : Rule := ⟨.direct, "", "", "在建筑物的地下室、半地下室新设网吧、夜总会、酒吧、剧本杀、密室逃脱等公共娱乐场所"⟩
theorem rule_87418de26d2b_10 (e : Evidence) :
    review check_87418de26d2b_10 e = .conflict ↔ conflictFacts check_87418de26d2b_10 e :=
  conflict_iff check_87418de26d2b_10 e
example : tests check_87418de26d2b_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《徐州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ef77fc90a88
原文节选
第十四条（节选）　公共建筑的外墙保温施工作业不得在营业、使用时进行；
直接禁止行为
-/
def check_87418de26d2b_14 : Rule := ⟨.direct, "公共建筑的外墙保温施工作业", "", "在营业、使用时进行"⟩
theorem rule_87418de26d2b_14 (e : Evidence) :
    review check_87418de26d2b_14 e = .conflict ↔ conflictFacts check_87418de26d2b_14 e :=
  conflict_iff check_87418de26d2b_14 e
example : tests check_87418de26d2b_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《徐州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ef77fc90a88
原文节选
第二十四条（节选）　未竣工的建筑物内不得设置员工宿舍。
直接禁止行为
-/
def check_87418de26d2b_24 : Rule := ⟨.direct, "未竣工的建筑物内", "", "设置员工宿舍"⟩
theorem rule_87418de26d2b_24 (e : Evidence) :
    review check_87418de26d2b_24 e = .conflict ↔ conflictFacts check_87418de26d2b_24 e :=
  conflict_iff check_87418de26d2b_24 e
example : tests check_87418de26d2b_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《徐州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ef77fc90a88
原文节选
第二十五条（节选）　禁止在本市行政区域内生产、销售、燃放孔明灯等产生明火且不可控制的空中飘移物。
直接禁止行为
-/
def check_87418de26d2b_25 : Rule := ⟨.direct, "", "", "在本市行政区域内生产、销售、燃放孔明灯等产生明火且不可控制的空中飘移物"⟩
theorem rule_87418de26d2b_25 (e : Evidence) :
    review check_87418de26d2b_25 e = .conflict ↔ conflictFacts check_87418de26d2b_25 e :=
  conflict_iff check_87418de26d2b_25 e
example : tests check_87418de26d2b_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《徐州市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080710edf7160
原文节选
第二十二条（节选）　工业固体废物按照相关法律、法规处置，不得投放至生活垃圾分类收集容器内。
直接禁止行为
-/
def check_ccf36245318f_22 : Rule := ⟨.direct, "工业固体废物按照相关法律、法规处置，", "", "投放至生活垃圾分类收集容器内"⟩
theorem rule_ccf36245318f_22 (e : Evidence) :
    review check_ccf36245318f_22 e = .conflict ↔ conflictFacts check_ccf36245318f_22 e :=
  conflict_iff check_ccf36245318f_22 e
example : tests check_ccf36245318f_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《徐州市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080710edf7160
原文节选
第二十九条（节选）　禁止将已分类的生活垃圾混合收集、运输。
直接禁止行为
-/
def check_ccf36245318f_29 : Rule := ⟨.direct, "", "", "将已分类的生活垃圾混合收集、运输"⟩
theorem rule_ccf36245318f_29 (e : Evidence) :
    review check_ccf36245318f_29 e = .conflict ↔ conflictFacts check_ccf36245318f_29 e :=
  conflict_iff check_ccf36245318f_29 e
example : tests check_ccf36245318f_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《徐州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a90018658001bb267e8
原文节选
第二十七条（节选）　电梯制造、维护保养单位不得在电梯中设置技术障碍影响电梯正常运行。
直接禁止行为
-/
def check_5df0436db855_27 : Rule := ⟨.direct, "电梯制造、维护保养单位", "", "在电梯中设置技术障碍影响电梯正常运行"⟩
theorem rule_5df0436db855_27 (e : Evidence) :
    review check_5df0436db855_27 e = .conflict ↔ conflictFacts check_5df0436db855_27 e :=
  conflict_iff check_5df0436db855_27 e
example : tests check_5df0436db855_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《徐州市矛盾纠纷预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6ef12cb50a37
原文节选
第三十六条（节选）　人民调解、行政调解、行政裁决、行政复议、劳动人事争议仲裁、农村土地承包经营纠纷仲裁、司法确认，依法不得向当事人收取费用。
直接禁止行为
-/
def check_a94ebaa7eec6_36 : Rule := ⟨.direct, "人民调解、行政调解、行政裁决、行政复议、劳动人事争议仲裁、农村土地承包经营纠纷仲裁、司法确认，依法", "", "向当事人收取费用"⟩
theorem rule_a94ebaa7eec6_36 (e : Evidence) :
    review check_a94ebaa7eec6_36 e = .conflict ↔ conflictFacts check_a94ebaa7eec6_36 e :=
  conflict_iff check_a94ebaa7eec6_36 e
example : tests check_a94ebaa7eec6_36 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《徐州市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d6529fce00b6
原文节选
第二十一条（节选）　禁止生产、销售或者采用国家列入淘汰名录的耗水设备、材料、产品或者工艺。
直接禁止行为
-/
def check_0ff0dd7d5023_21 : Rule := ⟨.direct, "", "", "生产、销售或者采用国家列入淘汰名录的耗水设备、材料、产品或者工艺"⟩
theorem rule_0ff0dd7d5023_21 (e : Evidence) :
    review check_0ff0dd7d5023_21 e = .conflict ↔ conflictFacts check_0ff0dd7d5023_21 e :=
  conflict_iff check_0ff0dd7d5023_21 e
example : tests check_0ff0dd7d5023_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《徐州市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d6529fce00b6
原文节选
第三十六条（节选）　禁止再生水供水系统与公共供水系统连接。
直接禁止行为
-/
def check_0ff0dd7d5023_36 : Rule := ⟨.direct, "", "", "再生水供水系统与公共供水系统连接"⟩
theorem rule_0ff0dd7d5023_36 (e : Evidence) :
    review check_0ff0dd7d5023_36 e = .conflict ↔ conflictFacts check_0ff0dd7d5023_36 e :=
  conflict_iff check_0ff0dd7d5023_36 e
example : tests check_0ff0dd7d5023_36 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《徐州市骆马湖水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807214c50f65
原文节选
第十三条（节选）　无船名船号、无船舶证书、无船籍港的船舶不得进入骆马湖区域。
直接禁止行为
-/
def check_1933e621584d_13 : Rule := ⟨.direct, "无船名船号、无船舶证书、无船籍港的船舶", "", "进入骆马湖区域"⟩
theorem rule_1933e621584d_13 (e : Evidence) :
    review check_1933e621584d_13 e = .conflict ↔ conflictFacts check_1933e621584d_13 e :=
  conflict_iff check_1933e621584d_13 e
example : tests check_1933e621584d_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
