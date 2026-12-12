import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《淄博市专利管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854c8c5143a
原文节选
第十条（节选）　对不提供专利权有效证明的，广告经营者、广告发布者不得发布该广告。
直接禁止行为
-/
def check_c70014a067ec_10 : Rule := ⟨.direct, "对不提供专利权有效证明的，广告经营者、广告发布者", "", "发布该广告"⟩
theorem rule_c70014a067ec_10 (e : Evidence) :
    review check_c70014a067ec_10 e = .conflict ↔ conflictFacts check_c70014a067ec_10 e :=
  conflict_iff check_c70014a067ec_10 e
example : tests check_c70014a067ec_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《淄博市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb90c72b37
原文节选
第五十七条（节选）　公司其他高级管理人员和监事不得兼任职工董事；
直接禁止行为
-/
def check_450c1c9ee4cc_57 : Rule := ⟨.direct, "公司其他高级管理人员和监事", "", "兼任职工董事"⟩
theorem rule_450c1c9ee4cc_57 (e : Evidence) :
    review check_450c1c9ee4cc_57 e = .conflict ↔ conflictFacts check_450c1c9ee4cc_57 e :=
  conflict_iff check_450c1c9ee4cc_57 e
example : tests check_450c1c9ee4cc_57 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《淄博市信息化条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8f995284a
原文节选
第十五条（节选）　建设单位不得将信息工程发包给不具有相关资质的单位。
直接禁止行为
-/
def check_a29dac7b1305_15 : Rule := ⟨.direct, "建设单位", "", "将信息工程发包给不具有相关资质的单位"⟩
theorem rule_a29dac7b1305_15 (e : Evidence) :
    review check_a29dac7b1305_15 e = .conflict ↔ conflictFacts check_a29dac7b1305_15 e :=
  conflict_iff check_a29dac7b1305_15 e
example : tests check_a29dac7b1305_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《淄博市全域公园城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a12587d1750b
原文节选
第三十八条（节选）　政府投融资建设的公园绿地和依托历史建筑建设的公园绿地内，禁止设立为少数人服务的会所、高档餐馆、茶楼等商业服务设施。
直接禁止行为
-/
def check_4e77e667146b_38 : Rule := ⟨.direct, "政府投融资建设的公园绿地和依托历史建筑建设的公园绿地内，", "", "设立为少数人服务的会所、高档餐馆、茶楼等商业服务设施"⟩
theorem rule_4e77e667146b_38 (e : Evidence) :
    review check_4e77e667146b_38 e = .conflict ↔ conflictFacts check_4e77e667146b_38 e :=
  conflict_iff check_4e77e667146b_38 e
example : tests check_4e77e667146b_38 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《淄博市公共场所禁止吸烟的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1011b30c7
原文节选
第五条（节选）　禁止各种形式的香烟广告。
直接禁止行为
-/
def check_42b3b55a88c7_5 : Rule := ⟨.direct, "", "", "各种形式的香烟广告"⟩
theorem rule_42b3b55a88c7_5 (e : Evidence) :
    review check_42b3b55a88c7_5 e = .conflict ↔ conflictFacts check_42b3b55a88c7_5 e :=
  conflict_iff check_42b3b55a88c7_5 e
example : tests check_42b3b55a88c7_5 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《淄博市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adc6080180d120f1536727
原文节选
第十四条（节选）　重点管理区内不得饲养烈性犬只。
直接禁止行为
-/
def check_6b7c0005acd7_14 : Rule := ⟨.direct, "重点管理区内", "", "饲养烈性犬只"⟩
theorem rule_6b7c0005acd7_14 (e : Evidence) :
    review check_6b7c0005acd7_14 e = .conflict ↔ conflictFacts check_6b7c0005acd7_14 e :=
  conflict_iff check_6b7c0005acd7_14 e
example : tests check_6b7c0005acd7_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《淄博市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adc6080180d120f1536727
原文节选
第三十九条（节选）　收容犬只不得用于繁殖、交易等活动。
直接禁止行为
-/
def check_6b7c0005acd7_39 : Rule := ⟨.direct, "收容犬只", "", "用于繁殖、交易等活动"⟩
theorem rule_6b7c0005acd7_39 (e : Evidence) :
    review check_6b7c0005acd7_39 e = .conflict ↔ conflictFacts check_6b7c0005acd7_39 e :=
  conflict_iff check_6b7c0005acd7_39 e
example : tests check_6b7c0005acd7_39 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《淄博市农业综合开发项目管护办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d18195111f
原文节选
第十五条（节选）　产业化经营项目建设单位的财产权受法律保护，任何单位和个人不得以任何名义向其乱收费。
直接禁止行为
-/
def check_214e34e24580_15 : Rule := ⟨.direct, "产业化经营项目建设单位的财产权受法律保护，任何单位和个人", "", "以任何名义向其乱收费"⟩
theorem rule_214e34e24580_15 (e : Evidence) :
    review check_214e34e24580_15 e = .conflict ↔ conflictFacts check_214e34e24580_15 e :=
  conflict_iff check_214e34e24580_15 e
example : tests check_214e34e24580_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《淄博市地方史志工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3b6f112e8
原文节选
第九条（节选）　其他组织和个人不得编纂出版。
直接禁止行为
-/
def check_8b1025dee55c_9 : Rule := ⟨.direct, "其他组织和个人", "", "编纂出版"⟩
theorem rule_8b1025dee55c_9 (e : Evidence) :
    review check_8b1025dee55c_9 e = .conflict ↔ conflictFacts check_8b1025dee55c_9 e :=
  conflict_iff check_8b1025dee55c_9 e
example : tests check_8b1025dee55c_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《淄博市城市绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f31d3f3304
原文节选
第二十条（节选）　承担城市绿化工程的规划设计、施工单位不得转包或者违法分包。
直接禁止行为
-/
def check_367c357a3d58_20 : Rule := ⟨.direct, "承担城市绿化工程的规划设计、施工单位", "", "转包或者违法分包"⟩
theorem rule_367c357a3d58_20 (e : Evidence) :
    review check_367c357a3d58_20 e = .conflict ↔ conflictFacts check_367c357a3d58_20 e :=
  conflict_iff check_367c357a3d58_20 e
example : tests check_367c357a3d58_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《淄博市基本农田保护办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec092b11d02e7
原文节选
第九条（节选）　任何单位和个人不得篡改、伪造、毁灭、谎报基本农田保护区的档案资料和统计资料；
直接禁止行为
-/
def check_ec16154cc421_9 : Rule := ⟨.direct, "任何单位和个人", "", "篡改、伪造、毁灭、谎报基本农田保护区的档案资料和统计资料"⟩
theorem rule_ec16154cc421_9 (e : Evidence) :
    review check_ec16154cc421_9 e = .conflict ↔ conflictFacts check_ec16154cc421_9 e :=
  conflict_iff check_ec16154cc421_9 e
example : tests check_ec16154cc421_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《淄博市基本农田保护办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec092b11d02e7
原文节选
第十一条（节选）　划定基本农田保护区时不得擅自改变原承包者的承包经营权。
擅自行为限制
-/
def check_ec16154cc421_11 : Rule := ⟨.unilateral, "划定基本农田保护区时", "擅自", "改变原承包者的承包经营权"⟩
theorem rule_ec16154cc421_11 (e : Evidence) :
    review check_ec16154cc421_11 e = .conflict ↔ conflictFacts check_ec16154cc421_11 e :=
  conflict_iff check_ec16154cc421_11 e
example : tests check_ec16154cc421_11 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《淄博市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f052681d157b5
原文节选
第十一条（节选）　任何单位和个人，不得在建筑物、构筑物、电线杆及树木上乱贴、乱画、乱挂、乱刻、乱写。
直接禁止行为
-/
def check_a8d377d02356_11 : Rule := ⟨.direct, "任何单位和个人，", "", "在建筑物、构筑物、电线杆及树木上乱贴、乱画、乱挂、乱刻、乱写"⟩
theorem rule_a8d377d02356_11 (e : Evidence) :
    review check_a8d377d02356_11 e = .conflict ↔ conflictFacts check_a8d377d02356_11 e :=
  conflict_iff check_a8d377d02356_11 e
example : tests check_a8d377d02356_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《淄博市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f052681d157b5
原文节选
第十七条（节选）　严禁将道路上的垃圾扫入排水道口或者置入绿化带。
直接禁止行为
-/
def check_a8d377d02356_17 : Rule := ⟨.direct, "", "", "将道路上的垃圾扫入排水道口或者置入绿化带"⟩
theorem rule_a8d377d02356_17 (e : Evidence) :
    review check_a8d377d02356_17 e = .conflict ↔ conflictFacts check_a8d377d02356_17 e :=
  conflict_iff check_a8d377d02356_17 e
example : tests check_a8d377d02356_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《淄博市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f052681d157b5
原文节选
第二十二条（节选）　城市建成区内禁止露天焚烧树枝、落叶等产生烟尘污染的物质。
直接禁止行为
-/
def check_a8d377d02356_22 : Rule := ⟨.direct, "城市建成区内", "", "露天焚烧树枝、落叶等产生烟尘污染的物质"⟩
theorem rule_a8d377d02356_22 (e : Evidence) :
    review check_a8d377d02356_22 e = .conflict ↔ conflictFacts check_a8d377d02356_22 e :=
  conflict_iff check_a8d377d02356_22 e
example : tests check_a8d377d02356_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《淄博市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cafbcefc731c2
原文节选
第二十一条（节选）　新建房地产开发项目、保障性住房区划红线内供水、供电、供气、供暖管线以及设施设备的建设安装费用统一纳入房屋开发建设成本，不得另行向买受人收取；
直接禁止行为
-/
def check_a18af50f8859_21 : Rule := ⟨.direct, "新建房地产开发项目、保障性住房区划红线内供水、供电、供气、供暖管线以及设施设备的建设安装费用统一纳入房屋开发建设成本，", "", "另行向买受人收取"⟩
theorem rule_a18af50f8859_21 (e : Evidence) :
    review check_a18af50f8859_21 e = .conflict ↔ conflictFacts check_a18af50f8859_21 e :=
  conflict_iff check_a18af50f8859_21 e
example : tests check_a18af50f8859_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《淄博市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cafbcefc731c2
原文节选
第四十一条（节选）　禁止通过变通、删减条款或者利用补充条款侵害买受人的合法权益。
直接禁止行为
-/
def check_a18af50f8859_41 : Rule := ⟨.direct, "", "", "通过变通、删减条款或者利用补充条款侵害买受人的合法权益"⟩
theorem rule_a18af50f8859_41 (e : Evidence) :
    review check_a18af50f8859_41 e = .conflict ↔ conflictFacts check_a18af50f8859_41 e :=
  conflict_iff check_a18af50f8859_41 e
example : tests check_a18af50f8859_41 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《淄博市散装水泥管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758c0b6bc958a4
原文节选
第九条（节选）　城市、县人民政府所在地的镇规划区以及国家和省批准的各类开发区范围内，禁止建筑工程现场搅拌混凝土、砂浆。
直接禁止行为
-/
def check_a452a06586d9_9 : Rule := ⟨.direct, "城市、县人民政府所在地的镇规划区以及国家和省批准的各类开发区范围内，", "", "建筑工程现场搅拌混凝土、砂浆"⟩
theorem rule_a452a06586d9_9 (e : Evidence) :
    review check_a452a06586d9_9 e = .conflict ↔ conflictFacts check_a452a06586d9_9 e :=
  conflict_iff check_a452a06586d9_9 e
example : tests check_a452a06586d9_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《淄博市文物保护管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758cde3c785967
原文节选
第十二条（节选）　在临淄齐国故城遗址保护范围内，不得新建任何建筑物和构筑物；
直接禁止行为
-/
def check_da961abc1585_12 : Rule := ⟨.direct, "在临淄齐国故城遗址保护范围内，", "", "新建任何建筑物和构筑物"⟩
theorem rule_da961abc1585_12 (e : Evidence) :
    review check_da961abc1585_12 e = .conflict ↔ conflictFacts check_da961abc1585_12 e :=
  conflict_iff check_da961abc1585_12 e
example : tests check_da961abc1585_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《淄博市新型墙体材料发展应用与民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758d0e5ecd5621
原文节选
第十三条（节选）　城市、镇规划区范围内新建、改建、扩建的民用建筑工程，禁止使用粘土砖。
直接禁止行为
-/
def check_9dc7230bb69a_13 : Rule := ⟨.direct, "城市、镇规划区范围内新建、改建、扩建的民用建筑工程，", "", "使用粘土砖"⟩
theorem rule_9dc7230bb69a_13 (e : Evidence) :
    review check_9dc7230bb69a_13 e = .conflict ↔ conflictFacts check_9dc7230bb69a_13 e :=
  conflict_iff check_9dc7230bb69a_13 e
example : tests check_9dc7230bb69a_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《淄博市新型墙体材料发展应用与民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758d0e5ecd5621
原文节选
第十五条（节选）　不得明示或者暗示设计、施工单位违反民用建筑节能强制性标准和有关建筑节能要求进行设计、施工；
直接禁止行为
-/
def check_9dc7230bb69a_15 : Rule := ⟨.direct, "", "", "明示或者暗示设计、施工单位违反民用建筑节能强制性标准和有关建筑节能要求进行设计、施工"⟩
theorem rule_9dc7230bb69a_15 (e : Evidence) :
    review check_9dc7230bb69a_15 e = .conflict ↔ conflictFacts check_9dc7230bb69a_15 e :=
  conflict_iff check_9dc7230bb69a_15 e
example : tests check_9dc7230bb69a_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《淄博市新型墙体材料发展应用与民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758d0e5ecd5621
原文节选
第二十六条（节选）　列入拆迁范围内的民用建筑不得进行节能改造。
直接禁止行为
-/
def check_9dc7230bb69a_26 : Rule := ⟨.direct, "列入拆迁范围内的民用建筑", "", "进行节能改造"⟩
theorem rule_9dc7230bb69a_26 (e : Evidence) :
    review check_9dc7230bb69a_26 e = .conflict ↔ conflictFacts check_9dc7230bb69a_26 e :=
  conflict_iff check_9dc7230bb69a_26 e
example : tests check_9dc7230bb69a_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《淄博市林木保护管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec08173bd004b
原文节选
第十四条（节选）　禁止收购盗伐、滥伐的林木。
直接禁止行为
-/
def check_bba5986f57b5_14 : Rule := ⟨.direct, "", "", "收购盗伐、滥伐的林木"⟩
theorem rule_bba5986f57b5_14 (e : Evidence) :
    review check_bba5986f57b5_14 e = .conflict ↔ conflictFacts check_bba5986f57b5_14 e :=
  conflict_iff check_bba5986f57b5_14 e
example : tests check_bba5986f57b5_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《淄博市林木保护管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec08173bd004b
原文节选
第十五条（节选）　县级以上人民政府规划的林业用地，任何单位和个人不得擅自改变用途。
擅自行为限制
-/
def check_bba5986f57b5_15 : Rule := ⟨.unilateral, "县级以上人民政府规划的林业用地，任何单位和个人", "擅自", "改变用途"⟩
theorem rule_bba5986f57b5_15 (e : Evidence) :
    review check_bba5986f57b5_15 e = .conflict ↔ conflictFacts check_bba5986f57b5_15 e :=
  conflict_iff check_bba5986f57b5_15 e
example : tests check_bba5986f57b5_15 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《淄博市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301915014dc4908ff
原文节选
第十三条（节选）　禁止在二十五度以上陡坡地开垦种植农作物。
直接禁止行为
-/
def check_24f50eb6686a_13 : Rule := ⟨.direct, "", "", "在二十五度以上陡坡地开垦种植农作物"⟩
theorem rule_24f50eb6686a_13 (e : Evidence) :
    review check_24f50eb6686a_13 e = .conflict ↔ conflictFacts check_24f50eb6686a_13 e :=
  conflict_iff check_24f50eb6686a_13 e
example : tests check_24f50eb6686a_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《淄博市水资源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec09994c2046f
原文节选
第二十五条（节选）　禁止在水库、重要输水渠道管理范围内和其他具有特殊经济文化价值的水体保护区内新建、改建、扩建入河排污口。
直接禁止行为
-/
def check_dc53312064fc_25 : Rule := ⟨.direct, "", "", "在水库、重要输水渠道管理范围内和其他具有特殊经济文化价值的水体保护区内新建、改建、扩建入河排污口"⟩
theorem rule_dc53312064fc_25 (e : Evidence) :
    review check_dc53312064fc_25 e = .conflict ↔ conflictFacts check_dc53312064fc_25 e :=
  conflict_iff check_dc53312064fc_25 e
example : tests check_dc53312064fc_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《淄博市油区管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758d1637095669
原文节选
第十六条（节选）　禁止任何单位和个人向油气企业收取国家和省规定之外的费用。
直接禁止行为
-/
def check_cf3ea7570375_16 : Rule := ⟨.direct, "", "", "任何单位和个人向油气企业收取国家和省规定之外的费用"⟩
theorem rule_cf3ea7570375_16 (e : Evidence) :
    review check_cf3ea7570375_16 e = .conflict ↔ conflictFacts check_cf3ea7570375_16 e :=
  conflict_iff check_cf3ea7570375_16 e
example : tests check_cf3ea7570375_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《淄博市消防条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163c906140b5591
原文节选
第三十七条（节选）　禁止安装或者使用不合格的消防产品以及国家明令淘汰的消防产品。
直接禁止行为
-/
def check_7e20130375a1_37 : Rule := ⟨.direct, "", "", "安装或者使用不合格的消防产品以及国家明令淘汰的消防产品"⟩
theorem rule_7e20130375a1_37 (e : Evidence) :
    review check_7e20130375a1_37 e = .conflict ↔ conflictFacts check_7e20130375a1_37 e :=
  conflict_iff check_7e20130375a1_37 e
example : tests check_7e20130375a1_37 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《淄博市烟草专卖管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758d13d41459f9
原文节选
第五条（节选）　禁止向未成年人销售烟草制品。
直接禁止行为
-/
def check_15b5ac0d291c_5 : Rule := ⟨.direct, "", "", "向未成年人销售烟草制品"⟩
theorem rule_15b5ac0d291c_5 (e : Evidence) :
    review check_15b5ac0d291c_5 e = .conflict ↔ conflictFacts check_15b5ac0d291c_5 e :=
  conflict_iff check_15b5ac0d291c_5 e
example : tests check_15b5ac0d291c_5 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《淄博市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a179d094810b9
原文节选
第十一条（节选）　在城镇燃气管网规划范围内，不得建设瓶组站；
直接禁止行为
-/
def check_01e3bef050d1_11 : Rule := ⟨.direct, "在城镇燃气管网规划范围内，", "", "建设瓶组站"⟩
theorem rule_01e3bef050d1_11 (e : Evidence) :
    review check_01e3bef050d1_11 e = .conflict ↔ conflictFacts check_01e3bef050d1_11 e :=
  conflict_iff check_01e3bef050d1_11 e
example : tests check_01e3bef050d1_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《淄博市生猪屠宰管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec08525eb009c
原文节选
第十三条（节选）　定点屠宰厂（场）不得对生猪或者生猪产品注水或者注入其他物质。
直接禁止行为
-/
def check_6c90f1998add_13 : Rule := ⟨.direct, "定点屠宰厂（场）", "", "对生猪或者生猪产品注水或者注入其他物质"⟩
theorem rule_6c90f1998add_13 (e : Evidence) :
    review check_6c90f1998add_13 e = .conflict ↔ conflictFacts check_6c90f1998add_13 e :=
  conflict_iff check_6c90f1998add_13 e
example : tests check_6c90f1998add_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《淄博市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e1b77d72ddd
原文节选
第十五条（节选）　电梯安装、改造、修理、维护保养单位不得在电梯控制系统中设置限制电梯运行的技术障碍。
直接禁止行为
-/
def check_67190466cbb5_15 : Rule := ⟨.direct, "电梯安装、改造、修理、维护保养单位", "", "在电梯控制系统中设置限制电梯运行的技术障碍"⟩
theorem rule_67190466cbb5_15 (e : Evidence) :
    review check_67190466cbb5_15 e = .conflict ↔ conflictFacts check_67190466cbb5_15 e :=
  conflict_iff check_67190466cbb5_15 e
example : tests check_67190466cbb5_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
