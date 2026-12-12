import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《安康市化龙山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019feae62c87003f
原文节选
第十六条（节选）　禁止外国人在化龙山保护区内采集或者收购国家重点保护野生植物及其种质资源。
直接禁止行为
-/
def check_bc198767c740_16 : Rule := ⟨.direct, "", "", "外国人在化龙山保护区内采集或者收购国家重点保护野生植物及其种质资源"⟩
theorem rule_bc198767c740_16 (e : Evidence) :
    review check_bc198767c740_16 e = .conflict ↔ conflictFacts check_bc198767c740_16 e :=
  conflict_iff check_bc198767c740_16 e
example : tests check_bc198767c740_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安康市反餐饮浪费办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914ef87b94278b
原文节选
第二十条（节选）　禁止制作、发布、传播宣扬量大多吃、暴饮暴食等浪费食品的节目或者音视频信息。
直接禁止行为
-/
def check_c455d5cc0af8_20 : Rule := ⟨.direct, "", "", "制作、发布、传播宣扬量大多吃、暴饮暴食等浪费食品的节目或者音视频信息"⟩
theorem rule_c455d5cc0af8_20 (e : Evidence) :
    review check_c455d5cc0af8_20 e = .conflict ↔ conflictFacts check_c455d5cc0af8_20 e :=
  conflict_iff check_c455d5cc0af8_20 e
example : tests check_c455d5cc0af8_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安康市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f844cb9595b7b
原文节选
第六十七条（节选）　市人民政府规章及其他规范性文件不得设定行政许可、行政强制措施。
直接禁止行为
-/
def check_3ecba978946f_67 : Rule := ⟨.direct, "市人民政府规章及其他规范性文件", "", "设定行政许可、行政强制措施"⟩
theorem rule_3ecba978946f_67 (e : Evidence) :
    review check_3ecba978946f_67 e = .conflict ↔ conflictFacts check_3ecba978946f_67 e :=
  conflict_iff check_3ecba978946f_67 e
example : tests check_3ecba978946f_67 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安康市城市排水与污水处理管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae649c51b06
原文节选
第十九条（节选）　在雨水、污水分流地区，不得将污水排入雨水管网。
直接禁止行为
-/
def check_9aef9bf942a0_19 : Rule := ⟨.direct, "在雨水、污水分流地区，", "", "将污水排入雨水管网"⟩
theorem rule_9aef9bf942a0_19 (e : Evidence) :
    review check_9aef9bf942a0_19 e = .conflict ↔ conflictFacts check_9aef9bf942a0_19 e :=
  conflict_iff check_9aef9bf942a0_19 e
example : tests check_9aef9bf942a0_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安康市城市文明养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a28eeb5280281
原文节选
第八条（节选）　禁止个人饲养烈性犬、大型犬。
直接禁止行为
-/
def check_8bed1bcc9ebe_8 : Rule := ⟨.direct, "", "", "个人饲养烈性犬、大型犬"⟩
theorem rule_8bed1bcc9ebe_8 (e : Evidence) :
    review check_8bed1bcc9ebe_8 e = .conflict ↔ conflictFacts check_8bed1bcc9ebe_8 e :=
  conflict_iff check_8bed1bcc9ebe_8 e
example : tests check_8bed1bcc9ebe_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安康市暴雨灾害预警与响应规定》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e544ed4c17426
原文节选
第七条（节选）　暴雨预警信号由市、县（市、区）气象主管机构所属气象台统一向社会发布，其他任何组织和个人不得向社会发布。
直接禁止行为
-/
def check_4936727d4114_7 : Rule := ⟨.direct, "暴雨预警信号由市、县（市、区）气象主管机构所属气象台统一向社会发布，其他任何组织和个人", "", "向社会发布"⟩
theorem rule_4936727d4114_7 (e : Evidence) :
    review check_4936727d4114_7 e = .conflict ↔ conflictFacts check_4936727d4114_7 e :=
  conflict_iff check_4936727d4114_7 e
example : tests check_4936727d4114_7 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安康市汉江水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019feae63d750041
原文节选
第二十二条（节选）　禁止任何单位和个人在禁采区、禁采期进行河道采砂活动。
直接禁止行为
-/
def check_cd8b0bce80e4_22 : Rule := ⟨.direct, "", "", "任何单位和个人在禁采区、禁采期进行河道采砂活动"⟩
theorem rule_cd8b0bce80e4_22 (e : Evidence) :
    review check_cd8b0bce80e4_22 e = .conflict ↔ conflictFacts check_cd8b0bce80e4_22 e :=
  conflict_iff check_cd8b0bce80e4_22 e
example : tests check_cd8b0bce80e4_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安康市汉江水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019feae63d750041
原文节选
第三十一条（节选）　禁养区内不得建设畜禽养殖场、养殖小区。
直接禁止行为
-/
def check_cd8b0bce80e4_31 : Rule := ⟨.direct, "禁养区内", "", "建设畜禽养殖场、养殖小区"⟩
theorem rule_cd8b0bce80e4_31 (e : Evidence) :
    review check_cd8b0bce80e4_31 e = .conflict ↔ conflictFacts check_cd8b0bce80e4_31 e :=
  conflict_iff check_cd8b0bce80e4_31 e
example : tests check_cd8b0bce80e4_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安康市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943abc8346503a
原文节选
第十八条（节选）　禁止侵占、损毁、盗伐河道防护林。
直接禁止行为
-/
def check_37668a2b39dc_18 : Rule := ⟨.direct, "", "", "侵占、损毁、盗伐河道防护林"⟩
theorem rule_37668a2b39dc_18 (e : Evidence) :
    review check_37668a2b39dc_18 e = .conflict ↔ conflictFacts check_37668a2b39dc_18 e :=
  conflict_iff check_37668a2b39dc_18 e
example : tests check_37668a2b39dc_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安康市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943abc8346503a
原文节选
第二十六条（节选）　禁止在易发生山体滑坡、崩岸、泥石流等地质灾害的河段和水库周边地带从事开山采石、采矿、开荒等危及山体稳定的活动。
直接禁止行为
-/
def check_37668a2b39dc_26 : Rule := ⟨.direct, "", "", "在易发生山体滑坡、崩岸、泥石流等地质灾害的河段和水库周边地带从事开山采石、采矿、开荒等危及山体稳定的活动"⟩
theorem rule_37668a2b39dc_26 (e : Evidence) :
    review check_37668a2b39dc_26 e = .conflict ↔ conflictFacts check_37668a2b39dc_26 e :=
  conflict_iff check_37668a2b39dc_26 e
example : tests check_37668a2b39dc_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安康市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943abc8346503a
原文节选
第二十七条（节选）　禁止破坏河道测量标志、观测设备、通讯线路、照明报警器具、工程物料、里程桩、护堤护林标志、管护房等设施及抢险救生道路。
直接禁止行为
-/
def check_37668a2b39dc_27 : Rule := ⟨.direct, "", "", "破坏河道测量标志、观测设备、通讯线路、照明报警器具、工程物料、里程桩、护堤护林标志、管护房等设施及抢险救生道路"⟩
theorem rule_37668a2b39dc_27 (e : Evidence) :
    review check_37668a2b39dc_27 e = .conflict ↔ conflictFacts check_37668a2b39dc_27 e :=
  conflict_iff check_37668a2b39dc_27 e
example : tests check_37668a2b39dc_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安康市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943abc8346503a
原文节选
第三十二条（节选）　禁止在禁采区和禁采期从事河道采砂活动。
直接禁止行为
-/
def check_37668a2b39dc_32 : Rule := ⟨.direct, "", "", "在禁采区和禁采期从事河道采砂活动"⟩
theorem rule_37668a2b39dc_32 (e : Evidence) :
    review check_37668a2b39dc_32 e = .conflict ↔ conflictFacts check_37668a2b39dc_32 e :=
  conflict_iff check_37668a2b39dc_32 e
example : tests check_37668a2b39dc_32 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安康市生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196aa218e01794c
原文节选
第十五条（节选）　禁止引进、新建、改建、扩建不符合产业政策、不符合环境准入条件的产业、企业和项目。
直接禁止行为
-/
def check_5d7e0c0b3893_15 : Rule := ⟨.direct, "", "", "引进、新建、改建、扩建不符合产业政策、不符合环境准入条件的产业、企业和项目"⟩
theorem rule_5d7e0c0b3893_15 (e : Evidence) :
    review check_5d7e0c0b3893_15 e = .conflict ↔ conflictFacts check_5d7e0c0b3893_15 e :=
  conflict_iff check_5d7e0c0b3893_15 e
example : tests check_5d7e0c0b3893_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安康市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e09eea7e2d0c
原文节选
第三十二条（节选）　禁止歪曲、丑化、亵渎、否定红色文化遗存及其承载的历史、精神、文化。
直接禁止行为
-/
def check_279066df337a_32 : Rule := ⟨.direct, "", "", "歪曲、丑化、亵渎、否定红色文化遗存及其承载的历史、精神、文化"⟩
theorem rule_279066df337a_32 (e : Evidence) :
    review check_279066df337a_32 e = .conflict ↔ conflictFacts check_279066df337a_32 e :=
  conflict_iff check_279066df337a_32 e
example : tests check_279066df337a_32 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
