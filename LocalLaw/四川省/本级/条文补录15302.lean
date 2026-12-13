import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《四川省村镇供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813204e53ab
原文节选
第十六条（节选）　设计日供水量一千立方米以上的村镇集中供水工程，应当配置应急备用水源。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1bf635de57c3_16 : Rule :=
  ⟨"设计日供水量一千立方米以上的村镇集中供水工程，", "本分句依上下文确定的适用主体", "", "配置应急备用水源", .duty⟩
theorem rule_1bf635de57c3_16 (e : Evidence) :
    review check_1bf635de57c3_16 e = outcome check_1bf635de57c3_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_1bf635de57c3_16.context = .yes ∧ e.party check_1bf635de57c3_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1bf635de57c3_16.action = .yes ∧ qualification check_1bf635de57c3_16 e = .yes :=
  review_iff check_1bf635de57c3_16 e
example : tests check_1bf635de57c3_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省村镇供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813204e53ab
原文节选
第四十五条（节选）　公共消火栓实行专管专用制度，除训练演练、灭火救援用水外，任何单位和个人不得擅自动用。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1bf635de57c3_45 : Rule :=
  ⟨"公共消火栓实行专管专用制度，除训练演练、灭火救援用水外", "任何单位和个人", "", "擅自动用", .ban⟩
theorem rule_1bf635de57c3_45 (e : Evidence) :
    review check_1bf635de57c3_45 e = outcome check_1bf635de57c3_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_1bf635de57c3_45.context = .yes ∧ e.party check_1bf635de57c3_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1bf635de57c3_45.action = .yes ∧ qualification check_1bf635de57c3_45 e = .yes :=
  review_iff check_1bf635de57c3_45 e
example : tests check_1bf635de57c3_45 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《四川省林木种子条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a24dd7a345a9f
原文节选
第二十条（节选）　林木种子生产者应当对其生产的林木种子进行质量检验，并对检验结果负责。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_87c33af3c91a_20 : Rule :=
  ⟨"林木种子生产者", "本分句依上下文确定的适用主体", "", "对其生产的林木种子进行质量检验，并对检验结果负责", .duty⟩
theorem rule_87c33af3c91a_20 (e : Evidence) :
    review check_87c33af3c91a_20 e = outcome check_87c33af3c91a_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_87c33af3c91a_20.context = .yes ∧ e.party check_87c33af3c91a_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_87c33af3c91a_20.action = .yes ∧ qualification check_87c33af3c91a_20 e = .yes :=
  review_iff check_87c33af3c91a_20 e
example : tests check_87c33af3c91a_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省标准化监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873e4ad31d4
原文节选
第九条（节选）　强制性地方标准的制定，应当限于保护人体健康和人身、财产安全，动物安全，环境安全，防止欺诈行为等范围。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_69bcf05b0150_9 : Rule :=
  ⟨"强制性地方标准的制定，", "本分句依上下文确定的适用主体", "", "限于保护人体健康和人身、财产安全，动物安全，环境安全，防止欺诈行为等范围", .duty⟩
theorem rule_69bcf05b0150_9 (e : Evidence) :
    review check_69bcf05b0150_9 e = outcome check_69bcf05b0150_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_69bcf05b0150_9.context = .yes ∧ e.party check_69bcf05b0150_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_69bcf05b0150_9.action = .yes ∧ qualification check_69bcf05b0150_9 e = .yes :=
  review_iff check_69bcf05b0150_9 e
example : tests check_69bcf05b0150_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282539616794
原文节选
第三十二条（节选）　因防治病虫鼠害、冻害以及计划烧除、炼山造林、勘察、开采矿藏、工程建设等特殊情况，确需野外用火的，应当向县级人民政府提交野外用火申请。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b96fa3783d71_32 : Rule :=
  ⟨"因防治病虫鼠害、冻害以及计划烧除、炼山造林、勘察、开采矿藏、工程建设等特殊情况，确需野外用火的，", "本分句依上下文确定的适用主体", "", "向县级人民政府提交野外用火申请", .duty⟩
theorem rule_b96fa3783d71_32 (e : Evidence) :
    review check_b96fa3783d71_32 e = outcome check_b96fa3783d71_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_b96fa3783d71_32.context = .yes ∧ e.party check_b96fa3783d71_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b96fa3783d71_32.action = .yes ∧ qualification check_b96fa3783d71_32 e = .yes :=
  review_iff check_b96fa3783d71_32 e
example : tests check_b96fa3783d71_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282539616794
原文节选
第三十八条（节选）　扑救森林火灾不得动员未成年人、孕妇、残疾人以及其他不适宜参加森林火灾扑救的人员参加。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b96fa3783d71_38 : Rule :=
  ⟨"扑救森林火灾", "本分句依上下文确定的适用主体", "", "动员未成年人、孕妇、残疾人以及其他不适宜参加森林火灾扑救的人员参加", .ban⟩
theorem rule_b96fa3783d71_38 (e : Evidence) :
    review check_b96fa3783d71_38 e = outcome check_b96fa3783d71_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_b96fa3783d71_38.context = .yes ∧ e.party check_b96fa3783d71_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b96fa3783d71_38.action = .yes ∧ qualification check_b96fa3783d71_38 e = .yes :=
  review_iff check_b96fa3783d71_38 e
example : tests check_b96fa3783d71_38 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《四川省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282539616794
原文节选
第四十一条（节选）　误工补贴、生活补助以及扑救森林火灾发生的其他费用，可以由当地县级人民政府先行支付。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b96fa3783d71_41 : Rule :=
  ⟨"误工补贴、生活补助以及扑救森林火灾发生的其他费用，", "本分句依上下文确定的适用主体", "", "由当地县级人民政府先行支付", .choice⟩
theorem rule_b96fa3783d71_41 (e : Evidence) :
    review check_b96fa3783d71_41 e = outcome check_b96fa3783d71_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_b96fa3783d71_41.context = .yes ∧ e.party check_b96fa3783d71_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b96fa3783d71_41.action = .yes ∧ qualification check_b96fa3783d71_41 e = .yes :=
  review_iff check_b96fa3783d71_41 e
example : tests check_b96fa3783d71_41 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《四川省植物检疫条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d7aab7f3e9c
原文节选
第二条（节选）　省、市（州）、县（市、区）人民政府及其农业农村主管部门、林业草原主管部门应当建立健全联防联检联控机制，利用大数据平台开展信息共享，加强协作配合。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e3255757ff90_2 : Rule :=
  ⟨"省、市（州）、县（市、区）人民政府及其农业农村主管部门、林业草原主管部门", "省、市（州）、县（市、区）人民政府及其农业农村主管部门、林业草原主管部门", "", "建立健全联防联检联控机制，利用大数据平台开展信息共享，加强协作配合", .duty⟩
theorem rule_e3255757ff90_2 (e : Evidence) :
    review check_e3255757ff90_2 e = outcome check_e3255757ff90_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_e3255757ff90_2.context = .yes ∧ e.party check_e3255757ff90_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e3255757ff90_2.action = .yes ∧ qualification check_e3255757ff90_2 e = .yes :=
  review_iff check_e3255757ff90_2 e
example : tests check_e3255757ff90_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db92879256974
原文节选
第二十三条（节选）　大雾、霾多发区域的地方各级人民政府、有关部门应当建设和完善机场、高速公路、航道、港口等重要场所和交通要道的大雾、霾监测等设施，做好交通疏导、调度和防护等准备工作，并适时做好信息发布、人工影响天气作业、减少户外活动等防范工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4be96bf117c6_23 : Rule :=
  ⟨"大雾、霾多发区域的地方各级人民政府、有关部门", "大雾、霾多发区域的地方各级人民政府、有关部门", "", "建设和完善机场、高速公路、航道、港口等重要场所和交通要道的大雾、霾监测等设施，做好交通疏导、调度和防护等准备工作，并适时做好信息发布、人工影响天气作业、减少户外活动等防范工作", .duty⟩
theorem rule_4be96bf117c6_23 (e : Evidence) :
    review check_4be96bf117c6_23 e = outcome check_4be96bf117c6_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_4be96bf117c6_23.context = .yes ∧ e.party check_4be96bf117c6_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4be96bf117c6_23.action = .yes ∧ qualification check_4be96bf117c6_23 e = .yes :=
  review_iff check_4be96bf117c6_23 e
example : tests check_4be96bf117c6_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db92879256974
原文节选
第二十四条（节选）　县级以上地方各级气象主管机构应当会同有关部门加强对防雷减灾工作的管理指导，提高雷电灾害监测预报水平。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4be96bf117c6_24 : Rule :=
  ⟨"县级以上地方各级气象主管机构", "县级以上地方各级气象主管机构", "", "会同有关部门加强对防雷减灾工作的管理指导，提高雷电灾害监测预报水平", .duty⟩
theorem rule_4be96bf117c6_24 (e : Evidence) :
    review check_4be96bf117c6_24 e = outcome check_4be96bf117c6_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_4be96bf117c6_24.context = .yes ∧ e.party check_4be96bf117c6_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4be96bf117c6_24.action = .yes ∧ qualification check_4be96bf117c6_24 e = .yes :=
  review_iff check_4be96bf117c6_24 e
example : tests check_4be96bf117c6_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288428de3c5d
原文节选
第十三条（节选）　船舶所有人或者经营人应当依照《中华人民共和国船舶登记条例》和《中华人民共和国船舶和海上设施检验条例》等有关规定申请船舶登记和船舶检验。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_034771c40f9d_13 : Rule :=
  ⟨"船舶所有人或者经营人", "船舶所有人或者经营人", "", "依照《中华人民共和国船舶登记条例》和《中华人民共和国船舶和海上设施检验条例》等有关规定申请船舶登记和船舶检验", .duty⟩
theorem rule_034771c40f9d_13 (e : Evidence) :
    review check_034771c40f9d_13 e = outcome check_034771c40f9d_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_034771c40f9d_13.context = .yes ∧ e.party check_034771c40f9d_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_034771c40f9d_13.action = .yes ∧ qualification check_034771c40f9d_13 e = .yes :=
  review_iff check_034771c40f9d_13 e
example : tests check_034771c40f9d_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288428de3c5d
原文节选
第十四条（节选）　从事营业性运输的船舶应当依法投保旅客人身意外伤害险和第三责任险等相关保险。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_034771c40f9d_14 : Rule :=
  ⟨"从事营业性运输的船舶", "本分句依上下文确定的适用主体", "依法", "投保旅客人身意外伤害险和第三责任险等相关保险", .duty⟩
theorem rule_034771c40f9d_14 (e : Evidence) :
    review check_034771c40f9d_14 e = outcome check_034771c40f9d_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_034771c40f9d_14.context = .yes ∧ e.party check_034771c40f9d_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_034771c40f9d_14.action = .yes ∧ qualification check_034771c40f9d_14 e = .yes :=
  review_iff check_034771c40f9d_14 e
example : tests check_034771c40f9d_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《四川省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128856ee83d4e
原文节选
第二条（节选）　凡在四川省行政区域内航行、停泊、作业的船舶和从事水路运输，水路运输服务，船舶制造、检验，航道、港口建设管理及其他从事与水路交通有关活动的单位或个人，应当遵守本条例。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5395ba9b949f_2 : Rule :=
  ⟨"凡在四川省行政区域内航行、停泊、作业的船舶和从事水路运输，水路运输服务，船舶制造、检验，航道、港口建设管理及其他从事与水路交通有关活动的单位或个人，", "本分句依上下文确定的适用主体", "", "遵守本条例", .duty⟩
theorem rule_5395ba9b949f_2 (e : Evidence) :
    review check_5395ba9b949f_2 e = outcome check_5395ba9b949f_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_5395ba9b949f_2.context = .yes ∧ e.party check_5395ba9b949f_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5395ba9b949f_2.action = .yes ∧ qualification check_5395ba9b949f_2 e = .yes :=
  review_iff check_5395ba9b949f_2 e
example : tests check_5395ba9b949f_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省沱江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d75834673bb
原文节选
第九条（节选）　收集、贮存、运输、利用、处置危险废物的单位，应当按照规定投保环境污染责任强制保险。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_faf4e3e98b56_9 : Rule :=
  ⟨"收集、贮存、运输、利用、处置危险废物的单位，", "本分句依上下文确定的适用主体", "", "按照规定投保环境污染责任强制保险", .duty⟩
theorem rule_faf4e3e98b56_9 (e : Evidence) :
    review check_faf4e3e98b56_9 e = outcome check_faf4e3e98b56_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_faf4e3e98b56_9.context = .yes ∧ e.party check_faf4e3e98b56_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_faf4e3e98b56_9.action = .yes ∧ qualification check_faf4e3e98b56_9 e = .yes :=
  review_iff check_faf4e3e98b56_9 e
example : tests check_faf4e3e98b56_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省沱江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d75834673bb
原文节选
第三十八条（节选）　市、县级人民政府应当组织生态环境、农业农村等主管部门划定畜禽养殖禁养区。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_faf4e3e98b56_38 : Rule :=
  ⟨"市、县级人民政府", "市、县级人民政府", "", "组织生态环境、农业农村等主管部门划定畜禽养殖禁养区", .duty⟩
theorem rule_faf4e3e98b56_38 (e : Evidence) :
    review check_faf4e3e98b56_38 e = outcome check_faf4e3e98b56_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_faf4e3e98b56_38.context = .yes ∧ e.party check_faf4e3e98b56_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_faf4e3e98b56_38.action = .yes ∧ qualification check_faf4e3e98b56_38 e = .yes :=
  review_iff check_faf4e3e98b56_38 e
example : tests check_faf4e3e98b56_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省泸沽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d4579614675
原文节选
第四十二条（节选）　县、镇人民政府应当采取有效措施，抓好耕地保护与利用，实行田长制；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1c156a77d699_42 : Rule :=
  ⟨"县、镇人民政府", "县、镇人民政府", "", "采取有效措施，抓好耕地保护与利用，实行田长制", .duty⟩
theorem rule_1c156a77d699_42 (e : Evidence) :
    review check_1c156a77d699_42 e = outcome check_1c156a77d699_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_1c156a77d699_42.context = .yes ∧ e.party check_1c156a77d699_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1c156a77d699_42.action = .yes ∧ qualification check_1c156a77d699_42 e = .yes :=
  review_iff check_1c156a77d699_42 e
example : tests check_1c156a77d699_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df0cbfff1da7
原文节选
第三十三条（节选）　建筑物的外墙和阳台装修装饰、架空管线、建筑屋面使用以及排油烟管道、广告牌的设置，不得影响防火、逃生和灭火救援。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f0d06874fe7c_33 : Rule :=
  ⟨"建筑物的外墙和阳台装修装饰、架空管线、建筑屋面使用以及排油烟管道、广告牌的设置，", "本分句依上下文确定的适用主体", "", "影响防火、逃生和灭火救援", .ban⟩
theorem rule_f0d06874fe7c_33 (e : Evidence) :
    review check_f0d06874fe7c_33 e = outcome check_f0d06874fe7c_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_f0d06874fe7c_33.context = .yes ∧ e.party check_f0d06874fe7c_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f0d06874fe7c_33.action = .yes ∧ qualification check_f0d06874fe7c_33 e = .yes :=
  review_iff check_f0d06874fe7c_33 e
example : tests check_f0d06874fe7c_33 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《四川省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df0cbfff1da7
原文节选
第四十一条（节选）　因施工等特殊情况需要使用明火作业以及进行电焊、气焊等具有火灾危险作业的，应当经动火场所消防安全责任人或者消防安全管理人批准，并落实监护人员，实施现场监护。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f0d06874fe7c_41 : Rule :=
  ⟨"因施工等特殊情况需要使用明火作业以及进行电焊、气焊等具有火灾危险作业的，", "本分句依上下文确定的适用主体", "", "经动火场所消防安全责任人或者消防安全管理人批准，并落实监护人员，实施现场监护", .duty⟩
theorem rule_f0d06874fe7c_41 (e : Evidence) :
    review check_f0d06874fe7c_41 e = outcome check_f0d06874fe7c_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_f0d06874fe7c_41.context = .yes ∧ e.party check_f0d06874fe7c_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f0d06874fe7c_41.action = .yes ∧ qualification check_f0d06874fe7c_41 e = .yes :=
  review_iff check_f0d06874fe7c_41 e
example : tests check_f0d06874fe7c_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df0cbfff1da7
原文节选
第四十九条（节选）　高速公路服务区、公路特长隧道或者隧道群的管理单位和城市轨道交通运营单位应当根据消防工作的需要建立专职消防队或者志愿消防队，配备消防装备。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f0d06874fe7c_49 : Rule :=
  ⟨"高速公路服务区、公路特长隧道或者隧道群的管理单位和城市轨道交通运营单位", "高速公路服务区、公路特长隧道或者隧道群的管理单位和城市轨道交通运营单位", "", "根据消防工作的需要建立专职消防队或者志愿消防队，配备消防装备", .duty⟩
theorem rule_f0d06874fe7c_49 (e : Evidence) :
    review check_f0d06874fe7c_49 e = outcome check_f0d06874fe7c_49.mode true ↔ e.sameEvent = true ∧
    e.applies check_f0d06874fe7c_49.context = .yes ∧ e.party check_f0d06874fe7c_49.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f0d06874fe7c_49.action = .yes ∧ qualification check_f0d06874fe7c_49 e = .yes :=
  review_iff check_f0d06874fe7c_49 e
example : tests check_f0d06874fe7c_49 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df0cbfff1da7
原文节选
第五十二条（节选）　志愿消防队应当按照微型消防站标准建设，配备相应装备、设施，定期组织演练。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f0d06874fe7c_52 : Rule :=
  ⟨"志愿消防队", "本分句依上下文确定的适用主体", "", "按照微型消防站标准建设，配备相应装备、设施，定期组织演练", .duty⟩
theorem rule_f0d06874fe7c_52 (e : Evidence) :
    review check_f0d06874fe7c_52 e = outcome check_f0d06874fe7c_52.mode true ↔ e.sameEvent = true ∧
    e.applies check_f0d06874fe7c_52.context = .yes ∧ e.party check_f0d06874fe7c_52.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f0d06874fe7c_52.action = .yes ∧ qualification check_f0d06874fe7c_52 e = .yes :=
  review_iff check_f0d06874fe7c_52 e
example : tests check_f0d06874fe7c_52 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df0cbfff1da7
原文节选
第五十九条（节选）　火灾现场总指挥统一组织和指挥火灾扑救，可以根据扑救火灾的需要依法决定采取有关紧急措施。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f0d06874fe7c_59 : Rule :=
  ⟨"火灾现场总指挥统一组织和指挥火灾扑救，", "本分句依上下文确定的适用主体", "", "根据扑救火灾的需要依法决定采取有关紧急措施", .choice⟩
theorem rule_f0d06874fe7c_59 (e : Evidence) :
    review check_f0d06874fe7c_59 e = outcome check_f0d06874fe7c_59.mode true ↔ e.sameEvent = true ∧
    e.applies check_f0d06874fe7c_59.context = .yes ∧ e.party check_f0d06874fe7c_59.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f0d06874fe7c_59.action = .yes ∧ qualification check_f0d06874fe7c_59 e = .yes :=
  review_iff check_f0d06874fe7c_59 e
example : tests check_f0d06874fe7c_59 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《四川省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df0cbfff1da7
原文节选
第七十四条（节选）　对地方各级人民政府和有关部门工作人员的火灾事故责任追究，应当根据岗位职责，对照监督检查计划、检查方案、权力和责任清单，综合考量履职情况、履职条件、主观过错、产生后果、因果关系等因素确定。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f0d06874fe7c_74 : Rule :=
  ⟨"对地方各级人民政府和有关部门工作人员的火灾事故责任追究，", "本分句依上下文确定的适用主体", "", "根据岗位职责，对照监督检查计划、检查方案、权力和责任清单，综合考量履职情况、履职条件、主观过错、产生后果、因果关系等因素确定", .duty⟩
theorem rule_f0d06874fe7c_74 (e : Evidence) :
    review check_f0d06874fe7c_74 e = outcome check_f0d06874fe7c_74.mode true ↔ e.sameEvent = true ∧
    e.applies check_f0d06874fe7c_74.context = .yes ∧ e.party check_f0d06874fe7c_74.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f0d06874fe7c_74.action = .yes ∧ qualification check_f0d06874fe7c_74 e = .yes :=
  review_iff check_f0d06874fe7c_74 e
example : tests check_f0d06874fe7c_74 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省涉及国家安全事项的建设项目管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d118355652b
原文节选
第二十一条（节选）　国家安全机关应当对举报人的信息予以保密，对提供重要情况、作出突出贡献的举报人，按照国家有关规定给予表彰和奖励。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_728a3ac85c09_21 : Rule :=
  ⟨"国家安全机关", "国家安全机关", "", "对举报人的信息予以保密，对提供重要情况、作出突出贡献的举报人，按照国家有关规定给予表彰和奖励", .duty⟩
theorem rule_728a3ac85c09_21 (e : Evidence) :
    review check_728a3ac85c09_21 e = outcome check_728a3ac85c09_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_728a3ac85c09_21.context = .yes ∧ e.party check_728a3ac85c09_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_728a3ac85c09_21.action = .yes ∧ qualification check_728a3ac85c09_21 e = .yes :=
  review_iff check_728a3ac85c09_21 e
example : tests check_728a3ac85c09_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省港口管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821190562cb
原文节选
第二十四条（节选）　港口必须具备安全生产条件。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_23adc7135764_24 : Rule :=
  ⟨"港口", "本分句依上下文确定的适用主体", "", "具备安全生产条件", .duty⟩
theorem rule_23adc7135764_24 (e : Evidence) :
    review check_23adc7135764_24 e = outcome check_23adc7135764_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_23adc7135764_24.context = .yes ∧ e.party check_23adc7135764_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_23adc7135764_24.action = .yes ∧ qualification check_23adc7135764_24 e = .yes :=
  review_iff check_23adc7135764_24 e
example : tests check_23adc7135764_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b3333ed476db
原文节选
第二条（节选）　江河、湖泊等的湿地保护、利用及相关管理活动还应当适用水资源管理、防洪、水污染防治、长江保护、黄河保护、青藏高原生态保护、渔业等有关法律法规的规定。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_885e8e373a45_2 : Rule :=
  ⟨"江河、湖泊等的湿地保护、利用及相关管理活动还", "本分句依上下文确定的适用主体", "", "适用水资源管理、防洪、水污染防治、长江保护、黄河保护、青藏高原生态保护、渔业等有关法律法规的规定", .duty⟩
theorem rule_885e8e373a45_2 (e : Evidence) :
    review check_885e8e373a45_2 e = outcome check_885e8e373a45_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_885e8e373a45_2.context = .yes ∧ e.party check_885e8e373a45_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_885e8e373a45_2.action = .yes ∧ qualification check_885e8e373a45_2 e = .yes :=
  review_iff check_885e8e373a45_2 e
example : tests check_885e8e373a45_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01631ee046d24101
原文节选
第二十条（节选）　建设通信基站应当依法履行环境影响登记表备案，严格执行相关环境管理规定。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6a83c535926b_20 : Rule :=
  ⟨"建设通信基站", "本分句依上下文确定的适用主体", "依法", "履行环境影响登记表备案，严格执行相关环境管理规定", .duty⟩
theorem rule_6a83c535926b_20 (e : Evidence) :
    review check_6a83c535926b_20 e = outcome check_6a83c535926b_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_6a83c535926b_20.context = .yes ∧ e.party check_6a83c535926b_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6a83c535926b_20.action = .yes ∧ qualification check_6a83c535926b_20 e = .yes :=
  review_iff check_6a83c535926b_20 e
example : tests check_6a83c535926b_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《四川省电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2b44044150d6
原文节选
第二十五条（节选）　电梯维护保养单位发生变化的，电梯管理单位应当及时更新维护保养单位信息，组织移交检查，并将移交检查资料纳入电梯管理档案。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_435a94e3f23a_25 : Rule :=
  ⟨"电梯维护保养单位发生变化的", "电梯管理单位", "及时", "更新维护保养单位信息，组织移交检查，并将移交检查资料纳入电梯管理档案", .duty⟩
theorem rule_435a94e3f23a_25 (e : Evidence) :
    review check_435a94e3f23a_25 e = outcome check_435a94e3f23a_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_435a94e3f23a_25.context = .yes ∧ e.party check_435a94e3f23a_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_435a94e3f23a_25.action = .yes ∧ qualification check_435a94e3f23a_25 e = .yes :=
  review_iff check_435a94e3f23a_25 e
example : tests check_435a94e3f23a_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《四川省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a0190397c23184f2d
原文节选
第三十九条（节选）　负责知识产权管理的部门在处理知识产权案件过程中发现涉嫌犯罪的违法行为，应当及时将案件移送公安机关。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_679f42f8e08b_39 : Rule :=
  ⟨"负责知识产权管理的部门在处理知识产权案件过程中发现涉嫌犯罪的违法行为，", "本分句依上下文确定的适用主体", "及时", "将案件移送公安机关", .duty⟩
theorem rule_679f42f8e08b_39 (e : Evidence) :
    review check_679f42f8e08b_39 e = outcome check_679f42f8e08b_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_679f42f8e08b_39.context = .yes ∧ e.party check_679f42f8e08b_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_679f42f8e08b_39.action = .yes ∧ qualification check_679f42f8e08b_39 e = .yes :=
  review_iff check_679f42f8e08b_39 e
example : tests check_679f42f8e08b_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《四川省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873395b3130
原文节选
第二十条（节选）　科学研究和技术开发机构、高等院校、自然科学和社会科学类社会团体，应当组织和支持科学技术工作者和教师开展科普活动，鼓励其结合本职工作进行科普作品创作和科普宣传；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_25cf2ed37aa3_20 : Rule :=
  ⟨"科学研究和技术开发机构、高等院校、自然科学和社会科学类社会团体，", "本分句依上下文确定的适用主体", "", "组织和支持科学技术工作者和教师开展科普活动，鼓励其结合本职工作进行科普作品创作和科普宣传", .duty⟩
theorem rule_25cf2ed37aa3_20 (e : Evidence) :
    review check_25cf2ed37aa3_20 e = outcome check_25cf2ed37aa3_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_25cf2ed37aa3_20.context = .yes ∧ e.party check_25cf2ed37aa3_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_25cf2ed37aa3_20.action = .yes ∧ qualification check_25cf2ed37aa3_20 e = .yes :=
  review_iff check_25cf2ed37aa3_20 e
example : tests check_25cf2ed37aa3_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873395b3130
原文节选
第二十六条（节选）　医院、公园、风景名胜区、影剧院、博物馆、文化馆、图书馆、纪念馆、体育场馆、商场、机场、车站、码头等各类公共场所的经营管理单位，应当开设公益性科普知识专栏。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_25cf2ed37aa3_26 : Rule :=
  ⟨"医院、公园、风景名胜区、影剧院、博物馆、文化馆、图书馆、纪念馆、体育场馆、商场、机场、车站、码头等各类公共场所的经营管理单位，", "本分句依上下文确定的适用主体", "", "开设公益性科普知识专栏", .duty⟩
theorem rule_25cf2ed37aa3_26 (e : Evidence) :
    review check_25cf2ed37aa3_26 e = outcome check_25cf2ed37aa3_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_25cf2ed37aa3_26.context = .yes ∧ e.party check_25cf2ed37aa3_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_25cf2ed37aa3_26.action = .yes ∧ qualification check_25cf2ed37aa3_26 e = .yes :=
  review_iff check_25cf2ed37aa3_26 e
example : tests check_25cf2ed37aa3_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965d17097024de
原文节选
第三十八条（节选）　事业单位绩效工资分配应当向关键创新岗位或者做出突出贡献的科学技术人员、创新团队和一线优秀人才，以及从事基础研究等研究开发周期较长的科技创新人才倾斜。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f741a7a60715_38 : Rule :=
  ⟨"事业单位绩效工资分配", "本分句依上下文确定的适用主体", "", "向关键创新岗位或者做出突出贡献的科学技术人员、创新团队和一线优秀人才，以及从事基础研究等研究开发周期较长的科技创新人才倾斜", .duty⟩
theorem rule_f741a7a60715_38 (e : Evidence) :
    review check_f741a7a60715_38 e = outcome check_f741a7a60715_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_f741a7a60715_38.context = .yes ∧ e.party check_f741a7a60715_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f741a7a60715_38.action = .yes ∧ qualification check_f741a7a60715_38 e = .yes :=
  review_iff check_f741a7a60715_38 e
example : tests check_f741a7a60715_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965d17097024de
原文节选
第四十四条（节选）　境外科学技术研究开发机构、高等学校、企业、国际科技组织和科学技术人员可以在本省依法设立科学技术研究开发机构、分支机构和开放式创新平台，与各类创新主体合作开展科技创新活动。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f741a7a60715_44 : Rule :=
  ⟨"境外科学技术研究开发机构、高等学校、企业、国际科技组织和科学技术人员", "境外科学技术研究开发机构、高等学校、企业、国际科技组织和科学技术人员", "", "在本省依法设立科学技术研究开发机构、分支机构和开放式创新平台，与各类创新主体合作开展科技创新活动", .choice⟩
theorem rule_f741a7a60715_44 (e : Evidence) :
    review check_f741a7a60715_44 e = outcome check_f741a7a60715_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_f741a7a60715_44.context = .yes ∧ e.party check_f741a7a60715_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f741a7a60715_44.action = .yes ∧ qualification check_f741a7a60715_44 e = .yes :=
  review_iff check_f741a7a60715_44 e
example : tests check_f741a7a60715_44 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《四川省纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd0bf27a52624
原文节选
第三十五条（节选）　行政机关对自然资源、生态环境、公共安全、食品药品安全等领域的纠纷，以及涉及人数较多、可能影响社会稳定的纠纷，应当依职权主动进行调解，并及时向上一级机关和负责纠纷多元化解指导工作的机构报告。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_626c251a338b_35 : Rule :=
  ⟨"行政机关对自然资源、生态环境、公共安全、食品药品安全等领域的纠纷，以及涉及人数较多、可能影响社会稳定的纠纷，", "本分句依上下文确定的适用主体", "", "依职权主动进行调解，并及时向上一级机关和负责纠纷多元化解指导工作的机构报告", .duty⟩
theorem rule_626c251a338b_35 (e : Evidence) :
    review check_626c251a338b_35 e = outcome check_626c251a338b_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_626c251a338b_35.context = .yes ∧ e.party check_626c251a338b_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_626c251a338b_35.action = .yes ∧ qualification check_626c251a338b_35 e = .yes :=
  review_iff check_626c251a338b_35 e
example : tests check_626c251a338b_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181c839c6e84541
原文节选
第二十二条（节选）　县级以上地方红十字会可以兴办医疗、康复、养老等与其宗旨相符的社会公益事业。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1228c84fcc44_22 : Rule :=
  ⟨"县级以上地方红十字会", "本分句依上下文确定的适用主体", "", "兴办医疗、康复、养老等与其宗旨相符的社会公益事业", .choice⟩
theorem rule_1228c84fcc44_22 (e : Evidence) :
    review check_1228c84fcc44_22 e = outcome check_1228c84fcc44_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_1228c84fcc44_22.context = .yes ∧ e.party check_1228c84fcc44_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1228c84fcc44_22.action = .yes ∧ qualification check_1228c84fcc44_22 e = .yes :=
  review_iff check_1228c84fcc44_22 e
example : tests check_1228c84fcc44_22 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《四川省统计管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c90d38070dbc
原文节选
第二十五条（节选）　统计机构和统计人员对在统计工作中知悉的国家秘密、商业秘密和个人信息，应当予以保密。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_931a7814ace7_25 : Rule :=
  ⟨"统计机构和统计人员对在统计工作中知悉的国家秘密、商业秘密和个人信息，", "本分句依上下文确定的适用主体", "", "予以保密", .duty⟩
theorem rule_931a7814ace7_25 (e : Evidence) :
    review check_931a7814ace7_25 e = outcome check_931a7814ace7_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_931a7814ace7_25.context = .yes ∧ e.party check_931a7814ace7_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_931a7814ace7_25.action = .yes ∧ qualification check_931a7814ace7_25 e = .yes :=
  review_iff check_931a7814ace7_25 e
example : tests check_931a7814ace7_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601930063dfb64209
原文节选
第二十七条（节选）　铁路、公路、江河、渠道、水库、湖泊的防护林，应当保持林种结构稳定和景观稳定。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1da57659e7a6_27 : Rule :=
  ⟨"铁路、公路、江河、渠道、水库、湖泊的防护林，", "本分句依上下文确定的适用主体", "", "保持林种结构稳定和景观稳定", .duty⟩
theorem rule_1da57659e7a6_27 (e : Evidence) :
    review check_1da57659e7a6_27 e = outcome check_1da57659e7a6_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_1da57659e7a6_27.context = .yes ∧ e.party check_1da57659e7a6_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1da57659e7a6_27.action = .yes ∧ qualification check_1da57659e7a6_27 e = .yes :=
  review_iff check_1da57659e7a6_27 e
example : tests check_1da57659e7a6_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601656b05ccb80843
原文节选
第三十一条（节选）　具有完全民事行为能力的老年人可以与村（居）民委员会、养老机构等组织或者除法定继承人以外的其他自然人签订遗赠扶养协议或者其他扶助养老协议。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8a406e4094cf_31 : Rule :=
  ⟨"具有完全民事行为能力的老年人", "本分句依上下文确定的适用主体", "", "与村（居）民委员会、养老机构等组织或者除法定继承人以外的其他自然人签订遗赠扶养协议或者其他扶助养老协议", .choice⟩
theorem rule_8a406e4094cf_31 (e : Evidence) :
    review check_8a406e4094cf_31 e = outcome check_8a406e4094cf_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_8a406e4094cf_31.context = .yes ∧ e.party check_8a406e4094cf_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8a406e4094cf_31.action = .yes ∧ qualification check_8a406e4094cf_31 e = .yes :=
  review_iff check_8a406e4094cf_31 e
example : tests check_8a406e4094cf_31 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《四川省老鹰水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7621b273c6
原文节选
第二十一条（节选）　成都市、资阳市以及水源所在地的县（市、区）人民政府及其农业农村等主管部门应当指导农业生产经营者科学种植和养殖，合理施用农药化肥等农业投入品，科学处置农用薄膜、农作物秸秆等农业废弃物，防止农业面源污染。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e9444439b58a_21 : Rule :=
  ⟨"成都市、资阳市以及水源所在地的县（市、区）人民政府及其农业农村等主管部门", "成都市、资阳市以及水源所在地的县（市、区）人民政府及其农业农村等主管部门", "", "指导农业生产经营者科学种植和养殖，合理施用农药化肥等农业投入品，科学处置农用薄膜、农作物秸秆等农业废弃物，防止农业面源污染", .duty⟩
theorem rule_e9444439b58a_21 (e : Evidence) :
    review check_e9444439b58a_21 e = outcome check_e9444439b58a_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_e9444439b58a_21.context = .yes ∧ e.party check_e9444439b58a_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e9444439b58a_21.action = .yes ∧ qualification check_e9444439b58a_21 e = .yes :=
  review_iff check_e9444439b58a_21 e
example : tests check_e9444439b58a_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省老鹰水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7621b273c6
原文节选
第二十五条（节选）　成都市及其水源所在地的县（市、区）人民政府应当做好截污治污、垃圾清理、河道漂浮物打捞等工作；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e9444439b58a_25 : Rule :=
  ⟨"成都市及其水源所在地的县（市、区）人民政府", "成都市及其水源所在地的县（市、区）人民政府", "", "做好截污治污、垃圾清理、河道漂浮物打捞等工作", .duty⟩
theorem rule_e9444439b58a_25 (e : Evidence) :
    review check_e9444439b58a_25 e = outcome check_e9444439b58a_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_e9444439b58a_25.context = .yes ∧ e.party check_e9444439b58a_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e9444439b58a_25.action = .yes ∧ qualification check_e9444439b58a_25 e = .yes :=
  review_iff check_e9444439b58a_25 e
example : tests check_e9444439b58a_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省航道条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9c126155153
原文节选
第九条（节选）　有关部门编制专项规划涉及航道的，应当与航道规划相衔接。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ffaa3a4b6ce0_9 : Rule :=
  ⟨"有关部门编制专项规划涉及航道的，", "本分句依上下文确定的适用主体", "", "与航道规划相衔接", .duty⟩
theorem rule_ffaa3a4b6ce0_9 (e : Evidence) :
    review check_ffaa3a4b6ce0_9 e = outcome check_ffaa3a4b6ce0_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_ffaa3a4b6ce0_9.context = .yes ∧ e.party check_ffaa3a4b6ce0_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ffaa3a4b6ce0_9.action = .yes ∧ qualification check_ffaa3a4b6ce0_9 e = .yes :=
  review_iff check_ffaa3a4b6ce0_9 e
example : tests check_ffaa3a4b6ce0_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd661017a74b3843906ee
原文节选
第四十一条（节选）　行政执法监督机关实施行政执法监督时，发现行政执法人员涉嫌贪污贿赂、失职渎职等职务违法或者职务犯罪的问题线索，应当依法及时移送监察机关。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1f564556526d_41 : Rule :=
  ⟨"行政执法监督机关实施行政执法监督时，发现行政执法人员涉嫌贪污贿赂、失职渎职等职务违法或者职务犯罪的问题线索，", "本分句依上下文确定的适用主体", "依法及时", "移送监察机关", .duty⟩
theorem rule_1f564556526d_41 (e : Evidence) :
    review check_1f564556526d_41 e = outcome check_1f564556526d_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_1f564556526d_41.context = .yes ∧ e.party check_1f564556526d_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1f564556526d_41.action = .yes ∧ qualification check_1f564556526d_41 e = .yes :=
  review_iff check_1f564556526d_41 e
example : tests check_1f564556526d_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《四川省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01d33c145376
原文节选
第十八条（节选）　质量检验机构、计量公正服务机构以及其它依法设置的为社会提供公证数据的检验机构，必须经国务院计量行政部门或省人民政府计量行政部门计量认证。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1cb93e0d50bb_18 : Rule :=
  ⟨"质量检验机构、计量公正服务机构以及其它依法设置的为社会提供公证数据的检验机构，", "本分句依上下文确定的适用主体", "", "经国务院计量行政部门或省人民政府计量行政部门计量认证", .duty⟩
theorem rule_1cb93e0d50bb_18 (e : Evidence) :
    review check_1cb93e0d50bb_18 e = outcome check_1cb93e0d50bb_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_1cb93e0d50bb_18.context = .yes ∧ e.party check_1cb93e0d50bb_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1cb93e0d50bb_18.action = .yes ∧ qualification check_1cb93e0d50bb_18 e = .yes :=
  review_iff check_1cb93e0d50bb_18 e
example : tests check_1cb93e0d50bb_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省财会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db9243ead6950
原文节选
第十五条（节选）　县级以上地方人民政府财政部门和有关部门开展财会监督应当加强与巡视巡察机构协作、与纪检监察机关贯通协调；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5fe52c96f18d_15 : Rule :=
  ⟨"县级以上地方人民政府财政部门和有关部门开展财会监督", "县级以上地方人民政府财政部门和有关部门开展财会监督", "", "加强与巡视巡察机构协作、与纪检监察机关贯通协调", .duty⟩
theorem rule_5fe52c96f18d_15 (e : Evidence) :
    review check_5fe52c96f18d_15 e = outcome check_5fe52c96f18d_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_5fe52c96f18d_15.context = .yes ∧ e.party check_5fe52c96f18d_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5fe52c96f18d_15.action = .yes ∧ qualification check_5fe52c96f18d_15 e = .yes :=
  review_iff check_5fe52c96f18d_15 e
example : tests check_5fe52c96f18d_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省质量促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd7bac984ed2
原文节选
第十四条（节选）　国有性质的质量基础设施和公共服务平台应当依法为企业、科研机构、社会公众等提供技术和质量促进共享服务。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c52b15759124_14 : Rule :=
  ⟨"国有性质的质量基础设施和公共服务平台", "本分句依上下文确定的适用主体", "依法", "为企业、科研机构、社会公众等提供技术和质量促进共享服务", .duty⟩
theorem rule_c52b15759124_14 (e : Evidence) :
    review check_c52b15759124_14 e = outcome check_c52b15759124_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_c52b15759124_14.context = .yes ∧ e.party check_c52b15759124_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c52b15759124_14.action = .yes ∧ qualification check_c52b15759124_14 e = .yes :=
  review_iff check_c52b15759124_14 e
example : tests check_c52b15759124_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《四川省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d4510374670
原文节选
第三十九条（节选）　单位和个人设置的废弃物储存、处理设施或者场所，应当采取必要的措施，防止堆放的废弃物产生的污水渗漏、溢流和废弃物散落等对水环境造成污染。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f328f43bb027_39 : Rule :=
  ⟨"单位和个人设置的废弃物储存、处理设施或者场所，", "本分句依上下文确定的适用主体", "", "采取必要的措施，防止堆放的废弃物产生的污水渗漏、溢流和废弃物散落等对水环境造成污染", .duty⟩
theorem rule_f328f43bb027_39 (e : Evidence) :
    review check_f328f43bb027_39 e = outcome check_f328f43bb027_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_f328f43bb027_39.context = .yes ∧ e.party check_f328f43bb027_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f328f43bb027_39.action = .yes ∧ qualification check_f328f43bb027_39 e = .yes :=
  review_iff check_f328f43bb027_39 e
example : tests check_f328f43bb027_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d76cf4c4820
原文节选
第九条（节选）　持证单位变更许可的种类和范围，新建或者改建、扩建生产、销售、使用设施或者场所的，应当依法重新申领许可证。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a693e8884dc3_9 : Rule :=
  ⟨"持证单位变更许可的种类和范围，新建或者改建、扩建生产、销售、使用设施或者场所的，", "本分句依上下文确定的适用主体", "依法", "重新申领许可证", .duty⟩
theorem rule_a693e8884dc3_9 (e : Evidence) :
    review check_a693e8884dc3_9 e = outcome check_a693e8884dc3_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_a693e8884dc3_9.context = .yes ∧ e.party check_a693e8884dc3_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a693e8884dc3_9.action = .yes ∧ qualification check_a693e8884dc3_9 e = .yes :=
  review_iff check_a693e8884dc3_9 e
example : tests check_a693e8884dc3_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《四川省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d76cf4c4820
原文节选
第十二条（节选）　销售放射源的单位，应当向购置方出具放射源回收承诺书。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a693e8884dc3_12 : Rule :=
  ⟨"销售放射源的单位，", "本分句依上下文确定的适用主体", "", "向购置方出具放射源回收承诺书", .duty⟩
theorem rule_a693e8884dc3_12 (e : Evidence) :
    review check_a693e8884dc3_12 e = outcome check_a693e8884dc3_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_a693e8884dc3_12.context = .yes ∧ e.party check_a693e8884dc3_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a693e8884dc3_12.action = .yes ∧ qualification check_a693e8884dc3_12 e = .yes :=
  review_iff check_a693e8884dc3_12 e
example : tests check_a693e8884dc3_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d76cf4c4820
原文节选
第十五条（节选）　野外（室外）使用放射源的单位需要存放放射源一年以上的，应当建设放射源暂存库。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a693e8884dc3_15 : Rule :=
  ⟨"野外（室外）使用放射源的单位需要存放放射源一年以上的，", "本分句依上下文确定的适用主体", "", "建设放射源暂存库", .duty⟩
theorem rule_a693e8884dc3_15 (e : Evidence) :
    review check_a693e8884dc3_15 e = outcome check_a693e8884dc3_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_a693e8884dc3_15.context = .yes ∧ e.party check_a693e8884dc3_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a693e8884dc3_15.action = .yes ∧ qualification check_a693e8884dc3_15 e = .yes :=
  review_iff check_a693e8884dc3_15 e
example : tests check_a693e8884dc3_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d76cf4c4820
原文节选
第二十九条（节选）　射线装置在报废处置时，使用单位应当对射线装置内的高压射线管进行拆解和去功能化。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a693e8884dc3_29 : Rule :=
  ⟨"射线装置在报废处置时", "使用单位", "", "对射线装置内的高压射线管进行拆解和去功能化", .duty⟩
theorem rule_a693e8884dc3_29 (e : Evidence) :
    review check_a693e8884dc3_29 e = outcome check_a693e8884dc3_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_a693e8884dc3_29.context = .yes ∧ e.party check_a693e8884dc3_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a693e8884dc3_29.action = .yes ∧ qualification check_a693e8884dc3_29 e = .yes :=
  review_iff check_a693e8884dc3_29 e
example : tests check_a693e8884dc3_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省通用航空条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601837c8b47b731a6
原文节选
第十六条（节选）　通用机场的规划、建设、运营应当符合国家有关行业标准和规范，并按照国家有关规定办理审批、核准和验收手续。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1cce285f864f_16 : Rule :=
  ⟨"通用机场的规划、建设、运营", "本分句依上下文确定的适用主体", "", "符合国家有关行业标准和规范，并按照国家有关规定办理审批、核准和验收手续", .duty⟩
theorem rule_1cce285f864f_16 (e : Evidence) :
    review check_1cce285f864f_16 e = outcome check_1cce285f864f_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_1cce285f864f_16.context = .yes ∧ e.party check_1cce285f864f_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1cce285f864f_16.action = .yes ∧ qualification check_1cce285f864f_16 e = .yes :=
  review_iff check_1cce285f864f_16 e
example : tests check_1cce285f864f_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省道路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820dfe7628a
原文节选
第二十条（节选）　危险货物运输车辆驾驶员应当遵守危险货物运输相关规定，在押运人员的监管下完成运输；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_64d4165d6897_20 : Rule :=
  ⟨"危险货物运输车辆驾驶员", "本分句依上下文确定的适用主体", "", "遵守危险货物运输相关规定，在押运人员的监管下完成运输", .duty⟩
theorem rule_64d4165d6897_20 (e : Evidence) :
    review check_64d4165d6897_20 e = outcome check_64d4165d6897_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_64d4165d6897_20.context = .yes ∧ e.party check_64d4165d6897_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_64d4165d6897_20.action = .yes ∧ qualification check_64d4165d6897_20 e = .yes :=
  review_iff check_64d4165d6897_20 e
example : tests check_64d4165d6897_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省道路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820dfe7628a
原文节选
第三十九条（节选）　道路货物运输站（场）内的仓储服务应当按照货物的性质、保管要求对货物分类存放，保证货物完好无损；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_64d4165d6897_39 : Rule :=
  ⟨"道路货物运输站（场）内的仓储服务", "道路货物运输站（场）内的仓储服务", "", "按照货物的性质、保管要求对货物分类存放，保证货物完好无损", .duty⟩
theorem rule_64d4165d6897_39 (e : Evidence) :
    review check_64d4165d6897_39 e = outcome check_64d4165d6897_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_64d4165d6897_39.context = .yes ∧ e.party check_64d4165d6897_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_64d4165d6897_39.action = .yes ∧ qualification check_64d4165d6897_39 e = .yes :=
  review_iff check_64d4165d6897_39 e
example : tests check_64d4165d6897_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省长江水源涵养保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612880061339e7
原文节选
第三十一条（节选）　罚没收人交同级财政，应当主要用于水源涵养保护事业。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7a3dcbde77b3_31 : Rule :=
  ⟨"罚没收人交同级财政，", "本分句依上下文确定的适用主体", "", "主要用于水源涵养保护事业", .duty⟩
theorem rule_7a3dcbde77b3_31 (e : Evidence) :
    review check_7a3dcbde77b3_31 e = outcome check_7a3dcbde77b3_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_7a3dcbde77b3_31.context = .yes ∧ e.party check_7a3dcbde77b3_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7a3dcbde77b3_31.action = .yes ∧ qualification check_7a3dcbde77b3_31 e = .yes :=
  review_iff check_7a3dcbde77b3_31 e
example : tests check_7a3dcbde77b3_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省长江防护林体系管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822c8e364c6
原文节选
第十一条（节选）　长江防护林体系建设县级总体规划中，营造防护林的面积不得低于国家规定的标准。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e5ac3e7d973e_11 : Rule :=
  ⟨"长江防护林体系建设县级总体规划中，营造防护林的面积", "本分句依上下文确定的适用主体", "", "低于国家规定的标准", .ban⟩
theorem rule_e5ac3e7d973e_11 (e : Evidence) :
    review check_e5ac3e7d973e_11 e = outcome check_e5ac3e7d973e_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_e5ac3e7d973e_11.context = .yes ∧ e.party check_e5ac3e7d973e_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e5ac3e7d973e_11.action = .yes ∧ qualification check_e5ac3e7d973e_11 e = .yes :=
  review_iff check_e5ac3e7d973e_11 e
example : tests check_e5ac3e7d973e_11 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《四川省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885f0ed3da3
原文节选
第二十七条（节选）　地震灾害预防，应当坚持工程性预防为主，工程性预防和非工程性预防相结合的原则。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e6dde9287e30_27 : Rule :=
  ⟨"地震灾害预防，", "本分句依上下文确定的适用主体", "", "坚持工程性预防为主，工程性预防和非工程性预防相结合的原则", .duty⟩
theorem rule_e6dde9287e30_27 (e : Evidence) :
    review check_e6dde9287e30_27 e = outcome check_e6dde9287e30_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_e6dde9287e30_27.context = .yes ∧ e.party check_e6dde9287e30_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e6dde9287e30_27.action = .yes ∧ qualification check_e6dde9287e30_27 e = .yes :=
  review_iff check_e6dde9287e30_27 e
example : tests check_e6dde9287e30_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885f0ed3da3
原文节选
第四十七条（节选）　划定为年度地震重点危险区的县级以上地方人民政府抗震救灾指挥机构，应当组织有关部门加强地震应急准备工作，及时将应急准备工作情况报告上级人民政府抗震救灾指挥机构。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e6dde9287e30_47 : Rule :=
  ⟨"划定为年度地震重点危险区的县级以上地方人民政府抗震救灾指挥机构，", "本分句依上下文确定的适用主体", "", "组织有关部门加强地震应急准备工作，及时将应急准备工作情况报告上级人民政府抗震救灾指挥机构", .duty⟩
theorem rule_e6dde9287e30_47 (e : Evidence) :
    review check_e6dde9287e30_47 e = outcome check_e6dde9287e30_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_e6dde9287e30_47.context = .yes ∧ e.party check_e6dde9287e30_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e6dde9287e30_47.action = .yes ∧ qualification check_e6dde9287e30_47 e = .yes :=
  review_iff check_e6dde9287e30_47 e
example : tests check_e6dde9287e30_47 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885f0ed3da3
原文节选
第五十七条（节选）　对地震灾区的受灾人员进行过渡性安置，可以采取就地安置与异地安置，集中安置与分散安置，政府安置与自行安置相结合的方式。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e6dde9287e30_57 : Rule :=
  ⟨"对地震灾区的受灾人员进行过渡性安置，", "本分句依上下文确定的适用主体", "", "采取就地安置与异地安置，集中安置与分散安置，政府安置与自行安置相结合的方式", .choice⟩
theorem rule_e6dde9287e30_57 (e : Evidence) :
    review check_e6dde9287e30_57 e = outcome check_e6dde9287e30_57.mode true ↔ e.sameEvent = true ∧
    e.applies check_e6dde9287e30_57.context = .yes ∧ e.party check_e6dde9287e30_57.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e6dde9287e30_57.action = .yes ∧ qualification check_e6dde9287e30_57 e = .yes :=
  review_iff check_e6dde9287e30_57 e
example : tests check_e6dde9287e30_57 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《四川省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885f0ed3da3
原文节选
第五十九条（节选）　灾后恢复重建，应当坚持统一领导、分级负责；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e6dde9287e30_59 : Rule :=
  ⟨"灾后恢复重建，", "本分句依上下文确定的适用主体", "", "坚持统一领导、分级负责", .duty⟩
theorem rule_e6dde9287e30_59 (e : Evidence) :
    review check_e6dde9287e30_59 e = outcome check_e6dde9287e30_59.mode true ↔ e.sameEvent = true ∧
    e.applies check_e6dde9287e30_59.context = .yes ∧ e.party check_e6dde9287e30_59.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e6dde9287e30_59.action = .yes ∧ qualification check_e6dde9287e30_59 e = .yes :=
  review_iff check_e6dde9287e30_59 e
example : tests check_e6dde9287e30_59 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省非税收入征收管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128248ca366ce
原文节选
第二十一条（节选）　财政部门、执收单位和非税收入代收银行应当提高征收效率，为缴款义务人提供便利。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9285a0a8458d_21 : Rule :=
  ⟨"财政部门、执收单位和非税收入代收银行", "本分句依上下文确定的适用主体", "", "提高征收效率，为缴款义务人提供便利", .duty⟩
theorem rule_9285a0a8458d_21 (e : Evidence) :
    review check_9285a0a8458d_21 e = outcome check_9285a0a8458d_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_9285a0a8458d_21.context = .yes ∧ e.party check_9285a0a8458d_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9285a0a8458d_21.action = .yes ∧ qualification check_9285a0a8458d_21 e = .yes :=
  review_iff check_9285a0a8458d_21 e
example : tests check_9285a0a8458d_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f08a8d794026
原文节选
第六十一条（节选）　县级以上地方人民政府审计机关在本级人民代表大会常务委员会会议结束后二十日内，应当将审计工作报告、专项审计工作报告、审计查出问题整改情况报告向社会公开。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d224da2c6165_61 : Rule :=
  ⟨"县级以上地方人民政府审计机关在本级人民代表大会常务委员会会议结束后二十日内，", "本分句依上下文确定的适用主体", "", "将审计工作报告、专项审计工作报告、审计查出问题整改情况报告向社会公开", .duty⟩
theorem rule_d224da2c6165_61 (e : Evidence) :
    review check_d224da2c6165_61 e = outcome check_d224da2c6165_61.mode true ↔ e.sameEvent = true ∧
    e.applies check_d224da2c6165_61.context = .yes ∧ e.party check_d224da2c6165_61.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d224da2c6165_61.action = .yes ∧ qualification check_d224da2c6165_61 e = .yes :=
  review_iff check_d224da2c6165_61 e
example : tests check_d224da2c6165_61 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省预防控制狂犬病条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f41e17ebc
原文节选
第十五条（节选）　因狂犬病死亡的人，必须强行火化。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_875c5f4972a4_15 : Rule :=
  ⟨"因狂犬病死亡的人，", "本分句依上下文确定的适用主体", "", "强行火化", .duty⟩
theorem rule_875c5f4972a4_15 (e : Evidence) :
    review check_875c5f4972a4_15 e = outcome check_875c5f4972a4_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_875c5f4972a4_15.context = .yes ∧ e.party check_875c5f4972a4_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_875c5f4972a4_15.action = .yes ∧ qualification check_875c5f4972a4_15 e = .yes :=
  review_iff check_875c5f4972a4_15 e
example : tests check_875c5f4972a4_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省饮用水水源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d7604393e40
原文节选
第二十一条（节选）　人工回灌补给地下水，不得低于国家规定的环境质量标准。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9a7ad601dfb4_21 : Rule :=
  ⟨"人工回灌补给地下水，", "本分句依上下文确定的适用主体", "", "低于国家规定的环境质量标准", .ban⟩
theorem rule_9a7ad601dfb4_21 (e : Evidence) :
    review check_9a7ad601dfb4_21 e = outcome check_9a7ad601dfb4_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_9a7ad601dfb4_21.context = .yes ∧ e.party check_9a7ad601dfb4_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9a7ad601dfb4_21.action = .yes ∧ qualification check_9a7ad601dfb4_21 e = .yes :=
  review_iff check_9a7ad601dfb4_21 e
example : tests check_9a7ad601dfb4_21 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《四川省高标准农田建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601940603cce22ec2
原文节选
第三十条（节选）　县级以上地方人民政府应当节约集约利用耕地，坚持“农地农用”原则，保障高标准农田项目区域内必要的配套基础设施用地；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_fb28649ae4bb_30 : Rule :=
  ⟨"县级以上地方人民政府", "县级以上地方人民政府", "", "节约集约利用耕地，坚持“农地农用”原则，保障高标准农田项目区域内必要的配套基础设施用地", .duty⟩
theorem rule_fb28649ae4bb_30 (e : Evidence) :
    review check_fb28649ae4bb_30 e = outcome check_fb28649ae4bb_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_fb28649ae4bb_30.context = .yes ∧ e.party check_fb28649ae4bb_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fb28649ae4bb_30.action = .yes ∧ qualification check_fb28649ae4bb_30 e = .yes :=
  review_iff check_fb28649ae4bb_30 e
example : tests check_fb28649ae4bb_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fb9201835a04370141bf
原文节选
第十三条（节选）　高速公路建设用地规划应当符合国土空间规划，并贯彻切实保护耕地、节约用地的原则。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e5669cdbddaf_13 : Rule :=
  ⟨"高速公路建设用地规划", "高速公路建设用地规划", "", "符合国土空间规划，并贯彻切实保护耕地、节约用地的原则", .duty⟩
theorem rule_e5669cdbddaf_13 (e : Evidence) :
    review check_e5669cdbddaf_13 e = outcome check_e5669cdbddaf_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_e5669cdbddaf_13.context = .yes ∧ e.party check_e5669cdbddaf_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e5669cdbddaf_13.action = .yes ∧ qualification check_e5669cdbddaf_13 e = .yes :=
  review_iff check_e5669cdbddaf_13 e
example : tests check_e5669cdbddaf_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fb9201835a04370141bf
原文节选
第二十五条（节选）　高速公路管理机构、公安机关交通管理部门和高速公路经营者应当共同建立高速公路联合指挥调度服务平台，开展高速公路的指挥调度、运行监测、信息研判等工作；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e5669cdbddaf_25 : Rule :=
  ⟨"高速公路管理机构、公安机关交通管理部门和高速公路经营者", "高速公路管理机构、公安机关交通管理部门和高速公路经营者", "共同", "建立高速公路联合指挥调度服务平台，开展高速公路的指挥调度、运行监测、信息研判等工作", .duty⟩
theorem rule_e5669cdbddaf_25 (e : Evidence) :
    review check_e5669cdbddaf_25 e = outcome check_e5669cdbddaf_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_e5669cdbddaf_25.context = .yes ∧ e.party check_e5669cdbddaf_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e5669cdbddaf_25.action = .yes ∧ qualification check_e5669cdbddaf_25 e = .yes :=
  review_iff check_e5669cdbddaf_25 e
example : tests check_e5669cdbddaf_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《四川省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fb9201835a04370141bf
原文节选
第四十九条（节选）　确需进入的，应当经公安机关交通管理部门批准，按照指定的时间、路线、速度行驶，悬挂明显标志，采取必要的安全措施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e5669cdbddaf_49 : Rule :=
  ⟨"确需进入的，", "本分句依上下文确定的适用主体", "", "经公安机关交通管理部门批准，按照指定的时间、路线、速度行驶，悬挂明显标志，采取必要的安全措施", .duty⟩
theorem rule_e5669cdbddaf_49 (e : Evidence) :
    review check_e5669cdbddaf_49 e = outcome check_e5669cdbddaf_49.mode true ↔ e.sameEvent = true ∧
    e.applies check_e5669cdbddaf_49.context = .yes ∧ e.party check_e5669cdbddaf_49.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e5669cdbddaf_49.action = .yes ∧ qualification check_e5669cdbddaf_49 e = .yes :=
  review_iff check_e5669cdbddaf_49 e
example : tests check_e5669cdbddaf_49 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宜宾三江新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7d3c6f488c
原文节选
第二十七条（节选）　三江新区应当加快发展动力电池、新能源汽车、电子信息、高端装备制造、医疗器材等产业，推动产业集聚发展，培育互融共促的产业成长体系。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0f9fd624a703_27 : Rule :=
  ⟨"三江新区", "本分句依上下文确定的适用主体", "", "加快发展动力电池、新能源汽车、电子信息、高端装备制造、医疗器材等产业，推动产业集聚发展，培育互融共促的产业成长体系", .duty⟩
theorem rule_0f9fd624a703_27 (e : Evidence) :
    review check_0f9fd624a703_27 e = outcome check_0f9fd624a703_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_0f9fd624a703_27.context = .yes ∧ e.party check_0f9fd624a703_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0f9fd624a703_27.action = .yes ∧ qualification check_0f9fd624a703_27 e = .yes :=
  review_iff check_0f9fd624a703_27 e
example : tests check_0f9fd624a703_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宜宾三江新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7d3c6f488c
原文节选
第三十七条（节选）　三江新区应当加强森林资源保护和森林植被修复工作，提升森林质量，增强森林生态功能，保护生物多样性，探索生态价值转化实现路径。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0f9fd624a703_37 : Rule :=
  ⟨"三江新区", "本分句依上下文确定的适用主体", "", "加强森林资源保护和森林植被修复工作，提升森林质量，增强森林生态功能，保护生物多样性，探索生态价值转化实现路径", .duty⟩
theorem rule_0f9fd624a703_37 (e : Evidence) :
    review check_0f9fd624a703_37 e = outcome check_0f9fd624a703_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_0f9fd624a703_37.context = .yes ∧ e.party check_0f9fd624a703_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0f9fd624a703_37.action = .yes ∧ qualification check_0f9fd624a703_37 e = .yes :=
  review_iff check_0f9fd624a703_37 e
example : tests check_0f9fd624a703_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《成都东部新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7d231d748b
原文节选
第三十一条（节选）　东部新区应当依托成都未来医学城，围绕未来医学探索与创新前沿、医教研产融合与转化典范总体定位，聚焦国际特色示范医疗、高精器械及医药产业集群，打造高能级医药健康、高水平医疗健康领域承载地。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_422eb1c415b2_31 : Rule :=
  ⟨"东部新区", "本分句依上下文确定的适用主体", "", "依托成都未来医学城，围绕未来医学探索与创新前沿、医教研产融合与转化典范总体定位，聚焦国际特色示范医疗、高精器械及医药产业集群，打造高能级医药健康、高水平医疗健康领域承载地", .duty⟩
theorem rule_422eb1c415b2_31 (e : Evidence) :
    review check_422eb1c415b2_31 e = outcome check_422eb1c415b2_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_422eb1c415b2_31.context = .yes ∧ e.party check_422eb1c415b2_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_422eb1c415b2_31.action = .yes ∧ qualification check_422eb1c415b2_31 e = .yes :=
  review_iff check_422eb1c415b2_31 e
example : tests check_422eb1c415b2_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《成都东部新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7d231d748b
原文节选
第三十五条（节选）　东部新区应当依托成都天府国际机场、成都国际铁路港，构建具有国际竞争力的开放型经济体系，助力构建全面开放新格局，打造面向“一带一路”的国际交通门户、国际消费目的地和国际交往平台。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_422eb1c415b2_35 : Rule :=
  ⟨"东部新区", "本分句依上下文确定的适用主体", "", "依托成都天府国际机场、成都国际铁路港，构建具有国际竞争力的开放型经济体系，助力构建全面开放新格局，打造面向“一带一路”的国际交通门户、国际消费目的地和国际交往平台", .duty⟩
theorem rule_422eb1c415b2_35 (e : Evidence) :
    review check_422eb1c415b2_35 e = outcome check_422eb1c415b2_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_422eb1c415b2_35.context = .yes ∧ e.party check_422eb1c415b2_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_422eb1c415b2_35.action = .yes ∧ qualification check_422eb1c415b2_35 e = .yes :=
  review_iff check_422eb1c415b2_35 e
example : tests check_422eb1c415b2_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《成都东部新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7d231d748b
原文节选
第四十三条（节选）　东部新区应当加强生物多样性保护，修复自然生态系统，积极稳妥推进碳达峰碳中和，建设具有天府文化特点、公园城市特质的高品质生活典范区。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_422eb1c415b2_43 : Rule :=
  ⟨"东部新区", "本分句依上下文确定的适用主体", "", "加强生物多样性保护，修复自然生态系统，积极稳妥推进碳达峰碳中和，建设具有天府文化特点、公园城市特质的高品质生活典范区", .duty⟩
theorem rule_422eb1c415b2_43 (e : Evidence) :
    review check_422eb1c415b2_43 e = outcome check_422eb1c415b2_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_422eb1c415b2_43.context = .yes ∧ e.party check_422eb1c415b2_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_422eb1c415b2_43.action = .yes ∧ qualification check_422eb1c415b2_43 e = .yes :=
  review_iff check_422eb1c415b2_43 e
example : tests check_422eb1c415b2_43 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《成都国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ed8b84b749e7
原文节选
第四十一条（节选）　省人民政府、成都市人民政府和管委会应当制定和完善人才服务的具体政策措施，为高层次人才在引进手续办理、外国人工作许可、户籍或者居住证以及出入境手续办理、住房保障、医疗服务、老人赡养、子女教育、配偶就业等方面提供便利条件。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_98d30541d00d_41 : Rule :=
  ⟨"省人民政府、成都市人民政府和管委会", "本分句依上下文确定的适用主体", "", "制定和完善人才服务的具体政策措施，为高层次人才在引进手续办理、外国人工作许可、户籍或者居住证以及出入境手续办理、住房保障、医疗服务、老人赡养、子女教育、配偶就业等方面提供便利条件", .duty⟩
theorem rule_98d30541d00d_41 (e : Evidence) :
    review check_98d30541d00d_41 e = outcome check_98d30541d00d_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_98d30541d00d_41.context = .yes ∧ e.party check_98d30541d00d_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_98d30541d00d_41.action = .yes ∧ qualification check_98d30541d00d_41 e = .yes :=
  review_iff check_98d30541d00d_41 e
example : tests check_98d30541d00d_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
