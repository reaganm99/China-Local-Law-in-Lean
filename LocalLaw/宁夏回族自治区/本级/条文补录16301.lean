import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《宁夏回族自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ffaed08828ad
原文节选
第五十二条（节选）　开展下列与中医药有关的评审、评估、鉴定活动，应当成立以中医药专家为主的中医药评审、评估、鉴定组织:（一）中医药专业技术资格评审;（二）中医药科研项目的立项评审、成果鉴定;
按引导语核对前两项的归属
-/
def check_76a53ed93c63_52 : Rule :=
  ⟨"开展下列与中医药有关的评审、评估、鉴定活动，应当成立以中医药专家为主的中医药评审、评估、鉴定组织", .member, "中医药专业技术资格评审", "中医药科研项目的立项评审、成果鉴定"⟩
theorem rule_76a53ed93c63_52 (e : Evidence) (i : Position) :
    review check_76a53ed93c63_52 e i = .listed ↔
    e.applies check_76a53ed93c63_52 i (words check_76a53ed93c63_52 i) = .yes ∧
    e.fact check_76a53ed93c63_52 i (words check_76a53ed93c63_52 i) = .yes :=
  positive_iff check_76a53ed93c63_52 e i
example : tests check_76a53ed93c63_52 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《宁夏回族自治区交通运输综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019633369b01721b
原文节选
第十三条（节选）　交通运输综合行政执法机构实施行政检查时，可以采取下列措施：（一）进入被检查单位和现场了解情况；（二）询问当事人、利害关系人或者有关人员；
按引导语核对前两项的归属
-/
def check_8c9d85b768dd_13 : Rule :=
  ⟨"交通运输综合行政执法机构实施行政检查时，可以采取下列措施", .member, "进入被检查单位和现场了解情况", "询问当事人、利害关系人或者有关人员"⟩
theorem rule_8c9d85b768dd_13 (e : Evidence) (i : Position) :
    review check_8c9d85b768dd_13 e i = .listed ↔
    e.applies check_8c9d85b768dd_13 i (words check_8c9d85b768dd_13 i) = .yes ∧
    e.fact check_8c9d85b768dd_13 i (words check_8c9d85b768dd_13 i) = .yes :=
  positive_iff check_8c9d85b768dd_13 e i
example : tests check_8c9d85b768dd_13 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《宁夏回族自治区交通运输综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019633369b01721b
原文节选
第二十三条（节选）　交通运输综合行政执法机构及其执法人员在执法活动中不得有下列行为：（一）违反法定程序；（二）不履行或者拖延履行法定职责；
按引导语核对前两项禁止事项
-/
def check_8c9d85b768dd_23 : Rule :=
  ⟨"交通运输综合行政执法机构及其执法人员在执法活动中不得有下列行为", .ban, "违反法定程序", "不履行或者拖延履行法定职责"⟩
theorem rule_8c9d85b768dd_23 (e : Evidence) (i : Position) :
    review check_8c9d85b768dd_23 e i = .prohibited ↔
    e.applies check_8c9d85b768dd_23 i (words check_8c9d85b768dd_23 i) = .yes ∧
    e.fact check_8c9d85b768dd_23 i (words check_8c9d85b768dd_23 i) = .yes :=
  positive_iff check_8c9d85b768dd_23 e i
example : tests check_8c9d85b768dd_23 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《宁夏回族自治区人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e9533c1a24
原文节选
第五十三条（节选）　违反本条例规定，有下列行为之一的，由卫生健康主管部门依据职权责令改正，给予警告，没收违法所得，违法所得在一万元以上的，处违法所得二倍以上六倍以下的罚款；没有违法所得或者违法所得不足一万元的，处一万元以上三万元以下的罚款；情节严重的，由原发证机关依法吊销执业证书；构成犯罪的，依法追究刑事责任：（一）非法为他人摘取宫内节育器、皮下埋植剂或者施行输卵（精）管复通手术的；（二）利用超声技术和其他技术手段为他人进行非医学需要的胎儿性别鉴定或者选择性别的人工终止妊娠的；
按引导语核对前两项的归属
-/
def check_d5e54530b5b8_53 : Rule :=
  ⟨"违反本条例规定，有下列行为之一的，由卫生健康主管部门依据职权责令改正，给予警告，没收违法所得，违法所得在一万元以上的，处违法所得二倍以上六倍以下的罚款；没有违法所得或者违法所得不足一万元的，处一万元以上三万元以下的罚款；情节严重的，由原发证机关依法吊销执业证书；构成犯罪的，依法追究刑事责任", .member, "非法为他人摘取宫内节育器、皮下埋植剂或者施行输卵（精）管复通手术的", "利用超声技术和其他技术手段为他人进行非医学需要的胎儿性别鉴定或者选择性别的人工终止妊娠的"⟩
theorem rule_d5e54530b5b8_53 (e : Evidence) (i : Position) :
    review check_d5e54530b5b8_53 e i = .listed ↔
    e.applies check_d5e54530b5b8_53 i (words check_d5e54530b5b8_53 i) = .yes ∧
    e.fact check_d5e54530b5b8_53 i (words check_d5e54530b5b8_53 i) = .yes :=
  positive_iff check_d5e54530b5b8_53 e i
example : tests check_d5e54530b5b8_53 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《宁夏回族自治区人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e9533c1a24
原文节选
第五十七条（节选）　有下列行为之一，违反《中华人民共和国治安管理处罚法》的，由公安机关依法处理；构成犯罪的，依法追究刑事责任：（一）拒绝、阻碍卫生健康主管部门及其工作人员依法执行公务，殴打、伤害、侮辱、诽谤工作人员或者毁坏工作人员财物的；（二）歧视、虐待实行计划生育的夫妻和生女婴的妇女的；
按引导语核对前两项的归属
-/
def check_d5e54530b5b8_57 : Rule :=
  ⟨"有下列行为之一，违反《中华人民共和国治安管理处罚法》的，由公安机关依法处理；构成犯罪的，依法追究刑事责任", .member, "拒绝、阻碍卫生健康主管部门及其工作人员依法执行公务，殴打、伤害、侮辱、诽谤工作人员或者毁坏工作人员财物的", "歧视、虐待实行计划生育的夫妻和生女婴的妇女的"⟩
theorem rule_d5e54530b5b8_57 (e : Evidence) (i : Position) :
    review check_d5e54530b5b8_57 e i = .listed ↔
    e.applies check_d5e54530b5b8_57 i (words check_d5e54530b5b8_57 i) = .yes ∧
    e.fact check_d5e54530b5b8_57 i (words check_d5e54530b5b8_57 i) = .yes :=
  positive_iff check_d5e54530b5b8_57 e i
example : tests check_d5e54530b5b8_57 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《宁夏回族自治区企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb48ab0b9e
原文节选
第三十一条（节选）　职工董事、职工监事的义务：（一）遵守公司章程及各项规章制度，保守公司秘密，依法履行职责；（二）听取职工的意见和建议，并在董事会、监事会上如实反映职工、职工（代表）大会及其联席会议的意见和建议；
按引导语核对前两项的归属
-/
def check_aa984d44aca1_31 : Rule :=
  ⟨"职工董事、职工监事的义务", .member, "遵守公司章程及各项规章制度，保守公司秘密，依法履行职责", "听取职工的意见和建议，并在董事会、监事会上如实反映职工、职工（代表）大会及其联席会议的意见和建议"⟩
theorem rule_aa984d44aca1_31 (e : Evidence) (i : Position) :
    review check_aa984d44aca1_31 e i = .listed ↔
    e.applies check_aa984d44aca1_31 i (words check_aa984d44aca1_31 i) = .yes ∧
    e.fact check_aa984d44aca1_31 i (words check_aa984d44aca1_31 i) = .yes :=
  positive_iff check_aa984d44aca1_31 e i
example : tests check_aa984d44aca1_31 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《宁夏回族自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f30180652d9ac8656f
原文节选
第六十七条（节选）　各级人民政府和有关部门及其工作人员不履行优化营商环境工作职责，有下列情形之一的，责令改正,对负有直接责任的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）违反规定干预市场主体经营自主权的；（二）违法对市场主体的财产和企业经营者个人财产实施查封、扣押和冻结等行政强制措施的；
按引导语核对前两项的归属
-/
def check_5c38f80eb4a8_67 : Rule :=
  ⟨"各级人民政府和有关部门及其工作人员不履行优化营商环境工作职责，有下列情形之一的，责令改正,对负有直接责任的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任", .member, "违反规定干预市场主体经营自主权的", "违法对市场主体的财产和企业经营者个人财产实施查封、扣押和冻结等行政强制措施的"⟩
theorem rule_5c38f80eb4a8_67 (e : Evidence) (i : Position) :
    review check_5c38f80eb4a8_67 e i = .listed ↔
    e.applies check_5c38f80eb4a8_67 i (words check_5c38f80eb4a8_67 i) = .yes ∧
    e.fact check_5c38f80eb4a8_67 i (words check_5c38f80eb4a8_67 i) = .yes :=
  positive_iff check_5c38f80eb4a8_67 e i
example : tests check_5c38f80eb4a8_67 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《宁夏回族自治区供热条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2a1095cc1b0c
原文节选
第五十五条（节选）　供热单位有下列行为之一的，由供热主管部门责令改正，处以五万元以上十万元以下罚款；造成损失的，依法承担赔偿责任：（一）发生供热事故后未及时组织抢修，影响热用户用热的；（二）对应当实行供热计量收费的热用户未实行计量收费的；
按引导语核对前两项的归属
-/
def check_99fc5d1f9424_55 : Rule :=
  ⟨"供热单位有下列行为之一的，由供热主管部门责令改正，处以五万元以上十万元以下罚款；造成损失的，依法承担赔偿责任", .member, "发生供热事故后未及时组织抢修，影响热用户用热的", "对应当实行供热计量收费的热用户未实行计量收费的"⟩
theorem rule_99fc5d1f9424_55 (e : Evidence) (i : Position) :
    review check_99fc5d1f9424_55 e i = .listed ↔
    e.applies check_99fc5d1f9424_55 i (words check_99fc5d1f9424_55 i) = .yes ∧
    e.fact check_99fc5d1f9424_55 i (words check_99fc5d1f9424_55 i) = .yes :=
  positive_iff check_99fc5d1f9424_55 e i
example : tests check_99fc5d1f9424_55 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《宁夏回族自治区供热条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2a1095cc1b0c
原文节选
第六十二条（节选）　本条例下列用语的含义：（一）热用户，是指消费供热单位热能的单位和个人。（二）供热单位，是指取得供热经营许可证，利用热源单位提供或者自行生产的热能从事供热经营的单位。
按引导语核对前两项的归属
-/
def check_99fc5d1f9424_62 : Rule :=
  ⟨"本条例下列用语的含义", .member, "热用户，是指消费供热单位热能的单位和个人", "供热单位，是指取得供热经营许可证，利用热源单位提供或者自行生产的热能从事供热经营的单位"⟩
theorem rule_99fc5d1f9424_62 (e : Evidence) (i : Position) :
    review check_99fc5d1f9424_62 e i = .listed ↔
    e.applies check_99fc5d1f9424_62 i (words check_99fc5d1f9424_62 i) = .yes ∧
    e.fact check_99fc5d1f9424_62 i (words check_99fc5d1f9424_62 i) = .yes :=
  positive_iff check_99fc5d1f9424_62 e i
example : tests check_99fc5d1f9424_62 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《宁夏回族自治区公证条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c6d5669b84557
原文节选
第十五条（节选）　公证机构不得有下列行为：（一）为不真实、不合法的事项出具公证书；（二）毁损、篡改公证文书或者公证档案；
按引导语核对前两项禁止事项
-/
def check_84a55c1379d8_15 : Rule :=
  ⟨"公证机构不得有下列行为", .ban, "为不真实、不合法的事项出具公证书", "毁损、篡改公证文书或者公证档案"⟩
theorem rule_84a55c1379d8_15 (e : Evidence) (i : Position) :
    review check_84a55c1379d8_15 e i = .prohibited ↔
    e.applies check_84a55c1379d8_15 i (words check_84a55c1379d8_15 i) = .yes ∧
    e.fact check_84a55c1379d8_15 i (words check_84a55c1379d8_15 i) = .yes :=
  positive_iff check_84a55c1379d8_15 e i
example : tests check_84a55c1379d8_15 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《宁夏回族自治区公证条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c6d5669b84557
原文节选
第二十一条（节选）　公证员不得有下列行为：（一）同时在二个以上公证机构执业；（二）从事有报酬的其他职业；
按引导语核对前两项禁止事项
-/
def check_84a55c1379d8_21 : Rule :=
  ⟨"公证员不得有下列行为", .ban, "同时在二个以上公证机构执业", "从事有报酬的其他职业"⟩
theorem rule_84a55c1379d8_21 (e : Evidence) (i : Position) :
    review check_84a55c1379d8_21 e i = .prohibited ↔
    e.applies check_84a55c1379d8_21 i (words check_84a55c1379d8_21 i) = .yes ∧
    e.fact check_84a55c1379d8_21 i (words check_84a55c1379d8_21 i) = .yes :=
  positive_iff check_84a55c1379d8_21 e i
example : tests check_84a55c1379d8_21 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《宁夏回族自治区六盘山、贺兰山、罗山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d72597470ba
原文节选
第十七条（节选）　自然保护区管理机构及其工作人员违反本条例规定，有下列行为之一的，由自治区人民政府林业草原主管部门责令限期改正、恢复原状或者采取有效补救措施；对直接责任人员，依法给予处分：（一）未经批准，擅自将外来物种引入自然保护区的；（二）未经批准，擅自对自然保护区自然生态系统、野生动植物采取措施的；
按引导语核对前两项的归属
-/
def check_e8e069265bd5_17 : Rule :=
  ⟨"自然保护区管理机构及其工作人员违反本条例规定，有下列行为之一的，由自治区人民政府林业草原主管部门责令限期改正、恢复原状或者采取有效补救措施；对直接责任人员，依法给予处分", .member, "未经批准，擅自将外来物种引入自然保护区的", "未经批准，擅自对自然保护区自然生态系统、野生动植物采取措施的"⟩
theorem rule_e8e069265bd5_17 (e : Evidence) (i : Position) :
    review check_e8e069265bd5_17 e i = .listed ↔
    e.applies check_e8e069265bd5_17 i (words check_e8e069265bd5_17 i) = .yes ∧
    e.fact check_e8e069265bd5_17 i (words check_e8e069265bd5_17 i) = .yes :=
  positive_iff check_e8e069265bd5_17 e i
example : tests check_e8e069265bd5_17 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《宁夏回族自治区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e20c4d20f9
原文节选
第五十一条（节选）　本条例下列用语的含义是指：（一）养老服务组织，是指包括养老机构、社区养老护理服务机构、老年人日间照料中心、农村老年关爱之家、老年护理院、康复疗养机构，以及其他为老年人提供助餐、助浴、助行、助洁、助购、助医、助急等养老服务的组织。（二）养老机构，是指经民政部门许可依法设立的为老年人提供集中饮食起居和照料护理等养老服务的机构。
按引导语核对前两项的归属
-/
def check_89febef5e369_51 : Rule :=
  ⟨"本条例下列用语的含义是指", .member, "养老服务组织，是指包括养老机构、社区养老护理服务机构、老年人日间照料中心、农村老年关爱之家、老年护理院、康复疗养机构，以及其他为老年人提供助餐、助浴、助行、助洁、助购、助医、助急等养老服务的组织", "养老机构，是指经民政部门许可依法设立的为老年人提供集中饮食起居和照料护理等养老服务的机构"⟩
theorem rule_89febef5e369_51 (e : Evidence) (i : Position) :
    review check_89febef5e369_51 e i = .listed ↔
    e.applies check_89febef5e369_51 i (words check_89febef5e369_51 i) = .yes ∧
    e.fact check_89febef5e369_51 i (words check_89febef5e369_51 i) = .yes :=
  positive_iff check_89febef5e369_51 e i
example : tests check_89febef5e369_51 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《宁夏回族自治区农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128445a1e03c9
原文节选
第八条（节选）　申请拖拉机、联合收割机登记的，应当提交下列证明、凭证：（一）所有人的身份证明；（二）拖拉机、联合收割机的来源证明；
按引导语核对前两项义务
-/
def check_d56eaefacec4_8 : Rule :=
  ⟨"申请拖拉机、联合收割机登记的，应当提交下列证明、凭证", .must, "所有人的身份证明", "拖拉机、联合收割机的来源证明"⟩
theorem rule_d56eaefacec4_8 (e : Evidence) (i : Position) :
    review check_d56eaefacec4_8 e i = .fulfilled ↔
    e.applies check_d56eaefacec4_8 i (words check_d56eaefacec4_8 i) = .yes ∧
    e.fact check_d56eaefacec4_8 i (words check_d56eaefacec4_8 i) = .yes :=
  positive_iff check_d56eaefacec4_8 e i
example : tests check_d56eaefacec4_8 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《宁夏回族自治区农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128445a1e03c9
原文节选
第二十条（节选）　拖拉机、联合收割机驾驶操作人员不得有下列行为：（一）未携带驾驶操作证件驾驶操作拖拉机、联合收割机；（二）驾驶操作与本人驾驶操作证件规定不相符的拖拉机、联合收割机；
按引导语核对前两项禁止事项
-/
def check_d56eaefacec4_20 : Rule :=
  ⟨"拖拉机、联合收割机驾驶操作人员不得有下列行为", .ban, "未携带驾驶操作证件驾驶操作拖拉机、联合收割机", "驾驶操作与本人驾驶操作证件规定不相符的拖拉机、联合收割机"⟩
theorem rule_d56eaefacec4_20 (e : Evidence) (i : Position) :
    review check_d56eaefacec4_20 e i = .prohibited ↔
    e.applies check_d56eaefacec4_20 i (words check_d56eaefacec4_20 i) = .yes ∧
    e.fact check_d56eaefacec4_20 i (words check_d56eaefacec4_20 i) = .yes :=
  positive_iff check_d56eaefacec4_20 e i
example : tests check_d56eaefacec4_20 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《宁夏回族自治区农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282932266c03
原文节选
第二十三条（节选）　下列施工活动，涉及县道、乡道的，依法办理审批手续；涉及村道的，建设单位应当事先征求相关村民委员会的意见，并经乡（镇）人民政府同意：（一）因修建铁路、机场、供电、水利、通信等设施需要占用、挖掘公路及其用地；（二）跨越、穿越公路修建桥梁、渡槽或者架设、埋设管道、电缆等设施；
按引导语核对前两项的归属
-/
def check_3fc55f51e8dd_23 : Rule :=
  ⟨"下列施工活动，涉及县道、乡道的，依法办理审批手续；涉及村道的，建设单位应当事先征求相关村民委员会的意见，并经乡（镇）人民政府同意", .member, "因修建铁路、机场、供电、水利、通信等设施需要占用、挖掘公路及其用地", "跨越、穿越公路修建桥梁、渡槽或者架设、埋设管道、电缆等设施"⟩
theorem rule_3fc55f51e8dd_23 (e : Evidence) (i : Position) :
    review check_3fc55f51e8dd_23 e i = .listed ↔
    e.applies check_3fc55f51e8dd_23 i (words check_3fc55f51e8dd_23 i) = .yes ∧
    e.fact check_3fc55f51e8dd_23 i (words check_3fc55f51e8dd_23 i) = .yes :=
  positive_iff check_3fc55f51e8dd_23 e i
example : tests check_3fc55f51e8dd_23 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《宁夏回族自治区农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282932266c03
原文节选
第三十八条（节选）　本条例下列用语的含义：（一）县道是指除国道、省道以外的县际间公路以及连接县级人民政府所在地与乡（镇）人民政府所在地和主要商品生产、集散地的公路。（二）乡道是指除县道及县道以上等级公路以外的乡际间公路以及连接乡（镇）人民政府所在地与建制村的公路。
按引导语核对前两项的归属
-/
def check_3fc55f51e8dd_38 : Rule :=
  ⟨"本条例下列用语的含义", .member, "县道是指除国道、省道以外的县际间公路以及连接县级人民政府所在地与乡（镇）人民政府所在地和主要商品生产、集散地的公路", "乡道是指除县道及县道以上等级公路以外的乡际间公路以及连接乡（镇）人民政府所在地与建制村的公路"⟩
theorem rule_3fc55f51e8dd_38 (e : Evidence) (i : Position) :
    review check_3fc55f51e8dd_38 e i = .listed ↔
    e.applies check_3fc55f51e8dd_38 i (words check_3fc55f51e8dd_38 i) = .yes ∧
    e.fact check_3fc55f51e8dd_38 i (words check_3fc55f51e8dd_38 i) = .yes :=
  positive_iff check_3fc55f51e8dd_38 e i
example : tests check_3fc55f51e8dd_38 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《宁夏回族自治区农村集体经济承包合同管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ac1507a35
原文节选
第七条（节选）　发包方的基本权利和义务：（一）对所发包的集体生产资料拥有所有权，对依法发包的国有资源拥有监督管理权；（二）按承包合同规定，监督检查承包方的生产经营活动；
按引导语核对前两项的归属
-/
def check_5a3e4f3f5065_7 : Rule :=
  ⟨"发包方的基本权利和义务", .member, "对所发包的集体生产资料拥有所有权，对依法发包的国有资源拥有监督管理权", "按承包合同规定，监督检查承包方的生产经营活动"⟩
theorem rule_5a3e4f3f5065_7 (e : Evidence) (i : Position) :
    review check_5a3e4f3f5065_7 e i = .listed ↔
    e.applies check_5a3e4f3f5065_7 i (words check_5a3e4f3f5065_7 i) = .yes ∧
    e.fact check_5a3e4f3f5065_7 i (words check_5a3e4f3f5065_7 i) = .yes :=
  positive_iff check_5a3e4f3f5065_7 e i
example : tests check_5a3e4f3f5065_7 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《宁夏回族自治区农村集体经济承包合同管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ac1507a35
原文节选
第八条（节选）　承包方的基本权利和义务：（一）按承包合同规定，对承包项目行使经营自主权；（二）承包期满，在同等条件下，对原承包项目有优先承包权；
按引导语核对前两项的归属
-/
def check_5a3e4f3f5065_8 : Rule :=
  ⟨"承包方的基本权利和义务", .member, "按承包合同规定，对承包项目行使经营自主权", "承包期满，在同等条件下，对原承包项目有优先承包权"⟩
theorem rule_5a3e4f3f5065_8 (e : Evidence) (i : Position) :
    review check_5a3e4f3f5065_8 e i = .listed ↔
    e.applies check_5a3e4f3f5065_8 i (words check_5a3e4f3f5065_8 i) = .yes ∧
    e.fact check_5a3e4f3f5065_8 i (words check_5a3e4f3f5065_8 i) = .yes :=
  positive_iff check_5a3e4f3f5065_8 e i
example : tests check_5a3e4f3f5065_8 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《宁夏回族自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41ebe67e7dd4
原文节选
第四十四条（节选）　司法鉴定机构或者司法鉴定人有下列情形之一的，由自治区人民政府司法行政部门给予停止从事司法鉴定业务三个月以上一年以下的处罚；情节严重的，撤销登记：（一）因严重不负责任给当事人合法权益造成重大损失的；（二）提供虚假证明文件或者采取其他欺诈手段骗取登记的；
按引导语核对前两项的归属
-/
def check_9325cd749710_44 : Rule :=
  ⟨"司法鉴定机构或者司法鉴定人有下列情形之一的，由自治区人民政府司法行政部门给予停止从事司法鉴定业务三个月以上一年以下的处罚；情节严重的，撤销登记", .member, "因严重不负责任给当事人合法权益造成重大损失的", "提供虚假证明文件或者采取其他欺诈手段骗取登记的"⟩
theorem rule_9325cd749710_44 (e : Evidence) (i : Position) :
    review check_9325cd749710_44 e i = .listed ↔
    e.applies check_9325cd749710_44 i (words check_9325cd749710_44 i) = .yes ∧
    e.fact check_9325cd749710_44 i (words check_9325cd749710_44 i) = .yes :=
  positive_iff check_9325cd749710_44 e i
example : tests check_9325cd749710_44 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《宁夏回族自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ec1bc955774da
原文节选
第二十六条（节选）　对规范性文件进行审查，发现规范性文件存在下列不合法情形之一的，应当提出意见：（一）超越法定权限，减损公民、法人和其他组织权利或者增加其义务；（二）违反法律、法规、上级或者本级人大及其常委会的决议、决定；
按引导语核对前两项的归属
-/
def check_3643bcdc3a72_26 : Rule :=
  ⟨"对规范性文件进行审查，发现规范性文件存在下列不合法情形之一的，应当提出意见", .member, "超越法定权限，减损公民、法人和其他组织权利或者增加其义务", "违反法律、法规、上级或者本级人大及其常委会的决议、决定"⟩
theorem rule_3643bcdc3a72_26 (e : Evidence) (i : Position) :
    review check_3643bcdc3a72_26 e i = .listed ↔
    e.applies check_3643bcdc3a72_26 i (words check_3643bcdc3a72_26 i) = .yes ∧
    e.fact check_3643bcdc3a72_26 i (words check_3643bcdc3a72_26 i) = .yes :=
  positive_iff check_3643bcdc3a72_26 e i
example : tests check_3643bcdc3a72_26 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《宁夏回族自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ec1bc955774da
原文节选
第二十七条（节选）　对规范性文件进行审查，发现规范性文件存在下列不适当情形之一的，应当提出意见：（一）违背社会主义核心价值观和公序良俗；（二）采取的措施与其目的不符合比例原则；
按引导语核对前两项的归属
-/
def check_3643bcdc3a72_27 : Rule :=
  ⟨"对规范性文件进行审查，发现规范性文件存在下列不适当情形之一的，应当提出意见", .member, "违背社会主义核心价值观和公序良俗", "采取的措施与其目的不符合比例原则"⟩
theorem rule_3643bcdc3a72_27 (e : Evidence) (i : Position) :
    review check_3643bcdc3a72_27 e i = .listed ↔
    e.applies check_3643bcdc3a72_27 i (words check_3643bcdc3a72_27 i) = .yes ∧
    e.fact check_3643bcdc3a72_27 i (words check_3643bcdc3a72_27 i) = .yes :=
  positive_iff check_3643bcdc3a72_27 e i
example : tests check_3643bcdc3a72_27 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《宁夏回族自治区城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01963356d100760a
原文节选
第二十一条（节选）　禁止下列损害城市绿化和设施的行为：（一）就树搭棚、盖房或者围圈树木；（二）在绿地内放牧、堆放物料、乱倒、乱扔废弃物或者取土采石；
按引导语核对前两项禁止事项
-/
def check_b31bf001f97b_21 : Rule :=
  ⟨"禁止下列损害城市绿化和设施的行为", .ban, "就树搭棚、盖房或者围圈树木", "在绿地内放牧、堆放物料、乱倒、乱扔废弃物或者取土采石"⟩
theorem rule_b31bf001f97b_21 (e : Evidence) (i : Position) :
    review check_b31bf001f97b_21 e i = .prohibited ↔
    e.applies check_b31bf001f97b_21 i (words check_b31bf001f97b_21 i) = .yes ∧
    e.fact check_b31bf001f97b_21 i (words check_b31bf001f97b_21 i) = .yes :=
  positive_iff check_b31bf001f97b_21 e i
example : tests check_b31bf001f97b_21 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《宁夏回族自治区妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f02f5d5c3e50
原文节选
第四十一条（节选）　禁止实施下列侵害妇女生命权、身体权、健康权的行为：（一）非医学需要鉴定胎儿性别、选择性别的人工终止妊娠；（二）溺、弃、残害女婴；
按引导语核对前两项禁止事项
-/
def check_16696bd43dac_41 : Rule :=
  ⟨"禁止实施下列侵害妇女生命权、身体权、健康权的行为", .ban, "非医学需要鉴定胎儿性别、选择性别的人工终止妊娠", "溺、弃、残害女婴"⟩
theorem rule_16696bd43dac_41 (e : Evidence) (i : Position) :
    review check_16696bd43dac_41 e i = .prohibited ↔
    e.applies check_16696bd43dac_41 i (words check_16696bd43dac_41 i) = .yes ∧
    e.fact check_16696bd43dac_41 i (words check_16696bd43dac_41 i) = .yes :=
  positive_iff check_16696bd43dac_41 e i
example : tests check_16696bd43dac_41 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《宁夏回族自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a023686433fcb
原文节选
第五十一条（节选）　除依法获得互联网宗教信息服务行政许可的宗教团体、宗教院校和寺观教堂可以依法定情形开展相关活动外，任何组织或者个人不得在互联网上开展下列涉及宗教的活动：（一）利用互联网平台、自媒体、新技术应用等途径进行网络传教；（二）成立宗教组织、设立宗教院校和宗教活动场所、发展教徒；
按引导语核对前两项的归属
-/
def check_cb084507879e_51 : Rule :=
  ⟨"除依法获得互联网宗教信息服务行政许可的宗教团体、宗教院校和寺观教堂可以依法定情形开展相关活动外，任何组织或者个人不得在互联网上开展下列涉及宗教的活动", .member, "利用互联网平台、自媒体、新技术应用等途径进行网络传教", "成立宗教组织、设立宗教院校和宗教活动场所、发展教徒"⟩
theorem rule_cb084507879e_51 (e : Evidence) (i : Position) :
    review check_cb084507879e_51 e i = .listed ↔
    e.applies check_cb084507879e_51 i (words check_cb084507879e_51 i) = .yes ∧
    e.fact check_cb084507879e_51 i (words check_cb084507879e_51 i) = .yes :=
  positive_iff check_cb084507879e_51 e i
example : tests check_cb084507879e_51 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《宁夏回族自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a023686433fcb
原文节选
第六十八条（节选）　乡（镇）人民政府、街道办事处应当在县级人民政府宗教事务部门指导下履行下列职责：（一）宣传贯彻党的宗教工作理论和方针政策以及法律、法规、规章；（二）掌握并报告辖区内宗教活动场所、宗教教职人员的基本信息以及宗教活动开展情况；
按引导语核对前两项的归属
-/
def check_cb084507879e_68 : Rule :=
  ⟨"乡（镇）人民政府、街道办事处应当在县级人民政府宗教事务部门指导下履行下列职责", .member, "宣传贯彻党的宗教工作理论和方针政策以及法律、法规、规章", "掌握并报告辖区内宗教活动场所、宗教教职人员的基本信息以及宗教活动开展情况"⟩
theorem rule_cb084507879e_68 (e : Evidence) (i : Position) :
    review check_cb084507879e_68 e i = .listed ↔
    e.applies check_cb084507879e_68 i (words check_cb084507879e_68 i) = .yes ∧
    e.fact check_cb084507879e_68 i (words check_cb084507879e_68 i) = .yes :=
  positive_iff check_cb084507879e_68 e i
example : tests check_cb084507879e_68 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国农产品质量安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a16165b7f8f
原文节选
第二十四条（节选）　在农产品生产中不得有下列行为：（一）使用国家禁止使用和淘汰的农业投入品；（二）超范围、超剂量使用国家限制使用的农业投入品；
按引导语核对前两项禁止事项
-/
def check_06422e514f3a_24 : Rule :=
  ⟨"在农产品生产中不得有下列行为", .ban, "使用国家禁止使用和淘汰的农业投入品", "超范围、超剂量使用国家限制使用的农业投入品"⟩
theorem rule_06422e514f3a_24 (e : Evidence) (i : Position) :
    review check_06422e514f3a_24 e i = .prohibited ↔
    e.applies check_06422e514f3a_24 i (words check_06422e514f3a_24 i) = .yes ∧
    e.fact check_06422e514f3a_24 i (words check_06422e514f3a_24 i) = .yes :=
  positive_iff check_06422e514f3a_24 e i
example : tests check_06422e514f3a_24 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国农产品质量安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a16165b7f8f
原文节选
第二十九条（节选）　农产品生产企业、农民专业合作社以及从事农产品收购的单位和个人，应当对用于销售的下列农产品进行包装：（一）绿色食品、有机农产品、地理标志农产品，但鲜活畜、禽、水产品除外；（二）新鲜畜、禽、水产品的分割产品以及直接食用的蜂蜜、新鲜果蔬等农产品；
按引导语核对前两项的归属
-/
def check_06422e514f3a_29 : Rule :=
  ⟨"农产品生产企业、农民专业合作社以及从事农产品收购的单位和个人，应当对用于销售的下列农产品进行包装", .member, "绿色食品、有机农产品、地理标志农产品，但鲜活畜、禽、水产品除外", "新鲜畜、禽、水产品的分割产品以及直接食用的蜂蜜、新鲜果蔬等农产品"⟩
theorem rule_06422e514f3a_29 (e : Evidence) (i : Position) :
    review check_06422e514f3a_29 e i = .listed ↔
    e.applies check_06422e514f3a_29 i (words check_06422e514f3a_29 i) = .yes ∧
    e.fact check_06422e514f3a_29 i (words check_06422e514f3a_29 i) = .yes :=
  positive_iff check_06422e514f3a_29 e i
example : tests check_06422e514f3a_29 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国农产品质量安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a16165b7f8f
原文节选
第三十条（节选）　包装农产品应当符合下列规定：（一）包装材料、容器、保鲜剂、防腐剂、添加剂等，符合国家有关强制性技术规范；（二）包装、容器符合储藏、运输、销售及保障安全的要求，便于拆卸和搬运，防止机械损伤和二次污染；
按引导语核对前两项义务
-/
def check_06422e514f3a_30 : Rule :=
  ⟨"包装农产品应当符合下列规定", .must, "包装材料、容器、保鲜剂、防腐剂、添加剂等，符合国家有关强制性技术规范", "包装、容器符合储藏、运输、销售及保障安全的要求，便于拆卸和搬运，防止机械损伤和二次污染"⟩
theorem rule_06422e514f3a_30 (e : Evidence) (i : Position) :
    review check_06422e514f3a_30 e i = .fulfilled ↔
    e.applies check_06422e514f3a_30 i (words check_06422e514f3a_30 i) = .yes ∧
    e.fact check_06422e514f3a_30 i (words check_06422e514f3a_30 i) = .yes :=
  positive_iff check_06422e514f3a_30 e i
example : tests check_06422e514f3a_30 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963358469e6076
原文节选
第十三条（节选）　对涉及消防安全有关事项的审批，应当执行下列规定：（一）不符合城乡消防安全布局要求的建设项目，自然资源主管部门不得核发选址意见书、建设用地规划许可证和建设工程规划许可证；（二）依法应当进行消防验收的建设项目，其竣工验收资料中没有消防验收合格文件的，不动产登记机构不得颁发房屋权属证书；
按引导语核对前两项的归属
-/
def check_c603a37ff111_13 : Rule :=
  ⟨"对涉及消防安全有关事项的审批，应当执行下列规定", .member, "不符合城乡消防安全布局要求的建设项目，自然资源主管部门不得核发选址意见书、建设用地规划许可证和建设工程规划许可证", "依法应当进行消防验收的建设项目，其竣工验收资料中没有消防验收合格文件的，不动产登记机构不得颁发房屋权属证书"⟩
theorem rule_c603a37ff111_13 (e : Evidence) (i : Position) :
    review check_c603a37ff111_13 e i = .listed ↔
    e.applies check_c603a37ff111_13 i (words check_c603a37ff111_13 i) = .yes ∧
    e.fact check_c603a37ff111_13 i (words check_c603a37ff111_13 i) = .yes :=
  positive_iff check_c603a37ff111_13 e i
example : tests check_c603a37ff111_13 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963358469e6076
原文节选
第二十二条（节选）　下列人员应当接受消防安全培训：（一）专职消防队、志愿消防队队员；（二）机关、团体、企业、事业单位的消防安全责任人、专（兼）职消防管理员；
按引导语核对前两项的归属
-/
def check_c603a37ff111_22 : Rule :=
  ⟨"下列人员应当接受消防安全培训", .member, "专职消防队、志愿消防队队员", "机关、团体、企业、事业单位的消防安全责任人、专（兼）职消防管理员"⟩
theorem rule_c603a37ff111_22 (e : Evidence) (i : Position) :
    review check_c603a37ff111_22 e i = .listed ↔
    e.applies check_c603a37ff111_22 i (words check_c603a37ff111_22 i) = .yes ∧
    e.fact check_c603a37ff111_22 i (words check_c603a37ff111_22 i) = .yes :=
  positive_iff check_c603a37ff111_22 e i
example : tests check_c603a37ff111_22 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a016371379db84588
原文节选
第十八条（节选）　井下采掘作业遇到下列情形之一时，必须探水前进：（一）接近承压含水层或者含水断层、流沙层、砾石层、溶洞、陷落柱；（二）接近与地表水体或者钻孔相通的地质破碎带；
按引导语核对前两项的归属
-/
def check_0e915245e41b_18 : Rule :=
  ⟨"井下采掘作业遇到下列情形之一时，必须探水前进", .member, "接近承压含水层或者含水断层、流沙层、砾石层、溶洞、陷落柱", "接近与地表水体或者钻孔相通的地质破碎带"⟩
theorem rule_0e915245e41b_18 (e : Evidence) (i : Position) :
    review check_0e915245e41b_18 e i = .listed ↔
    e.applies check_0e915245e41b_18 i (words check_0e915245e41b_18 i) = .yes ∧
    e.fact check_0e915245e41b_18 i (words check_0e915245e41b_18 i) = .yes :=
  positive_iff check_0e915245e41b_18 e i
example : tests check_0e915245e41b_18 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a016371379db84588
原文节选
第四十四条（节选）　矿山企业有下列行为之一的，由矿山安全行政主管部门责令改正，并可处以１千元以上２万元以下的罚款；情节严重的，提请县级以上人民政府决定责令停产整顿，对主管人员和直接责任人员由其所在单位或者上级主管机关给予行政处分：（一）在被检查时隐瞒事故隐患，不如实反映情况的；（二）发生矿山事故，未按照国家规定及时、如实报告的；
按引导语核对前两项的归属
-/
def check_0e915245e41b_44 : Rule :=
  ⟨"矿山企业有下列行为之一的，由矿山安全行政主管部门责令改正，并可处以１千元以上２万元以下的罚款；情节严重的，提请县级以上人民政府决定责令停产整顿，对主管人员和直接责任人员由其所在单位或者上级主管机关给予行政处分", .member, "在被检查时隐瞒事故隐患，不如实反映情况的", "发生矿山事故，未按照国家规定及时、如实报告的"⟩
theorem rule_0e915245e41b_44 (e : Evidence) (i : Position) :
    review check_0e915245e41b_44 e i = .listed ↔
    e.applies check_0e915245e41b_44 i (words check_0e915245e41b_44 i) = .yes ∧
    e.fact check_0e915245e41b_44 i (words check_0e915245e41b_44 i) = .yes :=
  positive_iff check_0e915245e41b_44 e i
example : tests check_0e915245e41b_44 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e395bbe0e3b
原文节选
第三十三条（节选）　下列新能源技术应当重点推广应用：（一）户用沼气池综合利用技术，工农业有机废弃物和城镇生活污水净化处理及供气技术；（二）秸秆等生物质气化、炭化技术；
按引导语核对前两项的归属
-/
def check_cc38368cd389_33 : Rule :=
  ⟨"下列新能源技术应当重点推广应用", .member, "户用沼气池综合利用技术，工农业有机废弃物和城镇生活污水净化处理及供气技术", "秸秆等生物质气化、炭化技术"⟩
theorem rule_cc38368cd389_33 (e : Evidence) (i : Position) :
    review check_cc38368cd389_33 e i = .listed ↔
    e.applies check_cc38368cd389_33 i (words check_cc38368cd389_33 i) = .yes ∧
    e.fact check_cc38368cd389_33 i (words check_cc38368cd389_33 i) = .yes :=
  positive_iff check_cc38368cd389_33 e i
example : tests check_cc38368cd389_33 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《宁夏回族自治区审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8141c89c1fa6
原文节选
第三十九条（节选）　被审计单位违反本条例的规定，有下列行为之一的，由审计机关责令改正，可以通报批评，给予警告；拒不改正的，对被审计单位可以处五万元以下的罚款，对直接负责的主管人员和其他直接责任人员，可以处二万元以下的罚款：（一）拒绝、拖延提供与审计事项有关的资料；（二）提供的资料不真实、不完整；
按引导语核对前两项的归属
-/
def check_4fb2fbdb2a09_39 : Rule :=
  ⟨"被审计单位违反本条例的规定，有下列行为之一的，由审计机关责令改正，可以通报批评，给予警告；拒不改正的，对被审计单位可以处五万元以下的罚款，对直接负责的主管人员和其他直接责任人员，可以处二万元以下的罚款", .member, "拒绝、拖延提供与审计事项有关的资料", "提供的资料不真实、不完整"⟩
theorem rule_4fb2fbdb2a09_39 (e : Evidence) (i : Position) :
    review check_4fb2fbdb2a09_39 e i = .listed ↔
    e.applies check_4fb2fbdb2a09_39 i (words check_4fb2fbdb2a09_39 i) = .yes ∧
    e.fact check_4fb2fbdb2a09_39 i (words check_4fb2fbdb2a09_39 i) = .yes :=
  positive_iff check_4fb2fbdb2a09_39 e i
example : tests check_4fb2fbdb2a09_39 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《宁夏回族自治区家庭服务业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca796f0b00
原文节选
第二十三条（节选）　中介组织应当依法从事职业介绍经营活动，不得有下列行为：（一）为无身份证件的家庭服务消费者或者家庭服务人员提供介绍；（二）介绍未满十六周岁人员从事家庭服务工作；
按引导语核对前两项的归属
-/
def check_0a83b2fe9373_23 : Rule :=
  ⟨"中介组织应当依法从事职业介绍经营活动，不得有下列行为", .member, "为无身份证件的家庭服务消费者或者家庭服务人员提供介绍", "介绍未满十六周岁人员从事家庭服务工作"⟩
theorem rule_0a83b2fe9373_23 (e : Evidence) (i : Position) :
    review check_0a83b2fe9373_23 e i = .listed ↔
    e.applies check_0a83b2fe9373_23 i (words check_0a83b2fe9373_23 i) = .yes ∧
    e.fact check_0a83b2fe9373_23 i (words check_0a83b2fe9373_23 i) = .yes :=
  positive_iff check_0a83b2fe9373_23 e i
example : tests check_0a83b2fe9373_23 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《宁夏回族自治区市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a024214e83641
原文节选
第四十四条（节选）　有下列情形之一的，责令限期改正，给予警告；逾期拒不改正的，给予罚款：（一）临街建筑物外立面污浊的，处五百元至二千元的罚款；（二）在临街建筑物的阳台和窗外堆放、吊挂有碍市容物品的，处二十元至五十元的罚款；
按引导语核对前两项的归属
-/
def check_788d88d6087e_44 : Rule :=
  ⟨"有下列情形之一的，责令限期改正，给予警告；逾期拒不改正的，给予罚款", .member, "临街建筑物外立面污浊的，处五百元至二千元的罚款", "在临街建筑物的阳台和窗外堆放、吊挂有碍市容物品的，处二十元至五十元的罚款"⟩
theorem rule_788d88d6087e_44 (e : Evidence) (i : Position) :
    review check_788d88d6087e_44 e i = .listed ↔
    e.applies check_788d88d6087e_44 i (words check_788d88d6087e_44 i) = .yes ∧
    e.fact check_788d88d6087e_44 i (words check_788d88d6087e_44 i) = .yes :=
  positive_iff check_788d88d6087e_44 e i
example : tests check_788d88d6087e_44 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《宁夏回族自治区建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019633575fa07674
原文节选
第四十一条（节选）　有下列情形之一的，建设单位应当按照国家有关规定申请办理批准手续：（一）需要临时占用规划批准范围以外场地的；（二）可能损坏道路、管线、电力、邮电通讯等公共设施的；
按引导语核对前两项的归属
-/
def check_270a545e5fe5_41 : Rule :=
  ⟨"有下列情形之一的，建设单位应当按照国家有关规定申请办理批准手续", .member, "需要临时占用规划批准范围以外场地的", "可能损坏道路、管线、电力、邮电通讯等公共设施的"⟩
theorem rule_270a545e5fe5_41 (e : Evidence) (i : Position) :
    review check_270a545e5fe5_41 e i = .listed ↔
    e.applies check_270a545e5fe5_41 i (words check_270a545e5fe5_41 i) = .yes ∧
    e.fact check_270a545e5fe5_41 i (words check_270a545e5fe5_41 i) = .yes :=
  positive_iff check_270a545e5fe5_41 e i
example : tests check_270a545e5fe5_41 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《宁夏回族自治区建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01730d84d2ac26a3
原文节选
第三十四条（节选）　违反本条例规定，有下列行为之一的，责令改正，处十万元以上三十万元以下罚款：（一）勘察单位未按照工程建设强制性标准进行勘察的；（二）设计单位未根据勘察成果文件进行建设工程设计的；
按引导语核对前两项的归属
-/
def check_6ee58cbdb214_34 : Rule :=
  ⟨"违反本条例规定，有下列行为之一的，责令改正，处十万元以上三十万元以下罚款", .member, "勘察单位未按照工程建设强制性标准进行勘察的", "设计单位未根据勘察成果文件进行建设工程设计的"⟩
theorem rule_6ee58cbdb214_34 (e : Evidence) (i : Position) :
    review check_6ee58cbdb214_34 e i = .listed ↔
    e.applies check_6ee58cbdb214_34 i (words check_6ee58cbdb214_34 i) = .yes ∧
    e.fact check_6ee58cbdb214_34 i (words check_6ee58cbdb214_34 i) = .yes :=
  positive_iff check_6ee58cbdb214_34 e i
example : tests check_6ee58cbdb214_34 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《宁夏回族自治区数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b30c926346373
原文节选
第五十二条（节选）　数据处理者开展数据处理活动应当符合法律、法规的规定，建立数据安全常态化运行管理机制，履行以下数据安全保护责任：（一）建立健全全流程数据安全管理制度；（二）组织开展数据安全教育培训；
按引导语核对前两项义务
-/
def check_a517d136b85e_52 : Rule :=
  ⟨"数据处理者开展数据处理活动应当符合法律、法规的规定，建立数据安全常态化运行管理机制，履行以下数据安全保护责任", .must, "建立健全全流程数据安全管理制度", "组织开展数据安全教育培训"⟩
theorem rule_a517d136b85e_52 (e : Evidence) (i : Position) :
    review check_a517d136b85e_52 e i = .fulfilled ↔
    e.applies check_a517d136b85e_52 i (words check_a517d136b85e_52 i) = .yes ∧
    e.fact check_a517d136b85e_52 i (words check_a517d136b85e_52 i) = .yes :=
  positive_iff check_a517d136b85e_52 e i
example : tests check_a517d136b85e_52 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《宁夏回族自治区机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036c0b3bd3a08
原文节选
第十三条（节选）　机动车、非道路移动机械排放检验机构有下列行为之一的，属于伪造检验结果或者出具虚假排放检验报告：（一）未经检验，或者使用其他机动车、非道路移动机械代替检验的；（二）伪造、变造原始数据、记录，或者未按照规定采用原始数据、记录的；
按引导语核对前两项的归属
-/
def check_5131b4984288_13 : Rule :=
  ⟨"机动车、非道路移动机械排放检验机构有下列行为之一的，属于伪造检验结果或者出具虚假排放检验报告", .member, "未经检验，或者使用其他机动车、非道路移动机械代替检验的", "伪造、变造原始数据、记录，或者未按照规定采用原始数据、记录的"⟩
theorem rule_5131b4984288_13 (e : Evidence) (i : Position) :
    review check_5131b4984288_13 e i = .listed ↔
    e.applies check_5131b4984288_13 i (words check_5131b4984288_13 i) = .yes ∧
    e.fact check_5131b4984288_13 i (words check_5131b4984288_13 i) = .yes :=
  positive_iff check_5131b4984288_13 e i
example : tests check_5131b4984288_13 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《宁夏回族自治区气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175ffcefa4931cc
原文节选
第三十二条（节选）　县级以上人民政府有关部门有下列行为之一的，对有关责任人依法给予处分；构成犯罪的，依法追究刑事责任：（一）批准未经气候可行性论证的重大工程项目建设的；（二）隐瞒、谎报或者授意他人隐瞒、谎报气象灾害情况的；
按引导语核对前两项的归属
-/
def check_3041c040a94d_32 : Rule :=
  ⟨"县级以上人民政府有关部门有下列行为之一的，对有关责任人依法给予处分；构成犯罪的，依法追究刑事责任", .member, "批准未经气候可行性论证的重大工程项目建设的", "隐瞒、谎报或者授意他人隐瞒、谎报气象灾害情况的"⟩
theorem rule_3041c040a94d_32 (e : Evidence) (i : Position) :
    review check_3041c040a94d_32 e i = .listed ↔
    e.applies check_3041c040a94d_32 i (words check_3041c040a94d_32 i) = .yes ∧
    e.fact check_3041c040a94d_32 i (words check_3041c040a94d_32 i) = .yes :=
  positive_iff check_3041c040a94d_32 e i
example : tests check_3041c040a94d_32 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《宁夏回族自治区气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175ffcefa4931cc
原文节选
第三十五条（节选）　有下列行为之一的，由县以上气象主管机构按照权限责令改正，给予警告，可以处以三千元以上三万元以下的罚款；造成损失的，依法承担赔偿责任：（一）不具备气侯可行性论证能力的机构从事气侯可行性论证活动的；（二）使用的气象资料，不符合国家气象技术标准的；
按引导语核对前两项的归属
-/
def check_3041c040a94d_35 : Rule :=
  ⟨"有下列行为之一的，由县以上气象主管机构按照权限责令改正，给予警告，可以处以三千元以上三万元以下的罚款；造成损失的，依法承担赔偿责任", .member, "不具备气侯可行性论证能力的机构从事气侯可行性论证活动的", "使用的气象资料，不符合国家气象技术标准的"⟩
theorem rule_3041c040a94d_35 (e : Evidence) (i : Position) :
    review check_3041c040a94d_35 e i = .listed ↔
    e.applies check_3041c040a94d_35 i (words check_3041c040a94d_35 i) = .yes ∧
    e.fact check_3041c040a94d_35 i (words check_3041c040a94d_35 i) = .yes :=
  positive_iff check_3041c040a94d_35 e i
example : tests check_3041c040a94d_35 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《宁夏回族自治区污染物排放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036bdb03839b8
原文节选
第二十一条（节选）　企业事业单位和其他生产经营者不得有下列行为：（一）将未经过防治污染设施处理的污染物直接排放；（二）非紧急情况下开启防治污染设施的应急排放阀门排放污染物；
按引导语核对前两项禁止事项
-/
def check_bed5e5192b3f_21 : Rule :=
  ⟨"企业事业单位和其他生产经营者不得有下列行为", .ban, "将未经过防治污染设施处理的污染物直接排放", "非紧急情况下开启防治污染设施的应急排放阀门排放污染物"⟩
theorem rule_bed5e5192b3f_21 (e : Evidence) (i : Position) :
    review check_bed5e5192b3f_21 e i = .prohibited ↔
    e.applies check_bed5e5192b3f_21 i (words check_bed5e5192b3f_21 i) = .yes ∧
    e.fact check_bed5e5192b3f_21 i (words check_bed5e5192b3f_21 i) = .yes :=
  positive_iff check_bed5e5192b3f_21 e i
example : tests check_bed5e5192b3f_21 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《宁夏回族自治区法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036af0e1638c6
原文节选
第十一条（节选）　有下列情形之一，当事人申请法律援助的，不受经济困难条件的限制：（一）英雄烈士近亲属为维护英雄烈士的人格权益；（二）因见义勇为行为主张相关民事权益；
按引导语核对前两项的归属
-/
def check_35eb53f3edd1_11 : Rule :=
  ⟨"有下列情形之一，当事人申请法律援助的，不受经济困难条件的限制", .member, "英雄烈士近亲属为维护英雄烈士的人格权益", "因见义勇为行为主张相关民事权益"⟩
theorem rule_35eb53f3edd1_11 (e : Evidence) (i : Position) :
    review check_35eb53f3edd1_11 e i = .listed ↔
    e.applies check_35eb53f3edd1_11 i (words check_35eb53f3edd1_11 i) = .yes ∧
    e.fact check_35eb53f3edd1_11 i (words check_35eb53f3edd1_11 i) = .yes :=
  positive_iff check_35eb53f3edd1_11 e i
example : tests check_35eb53f3edd1_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《宁夏回族自治区法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036af0e1638c6
原文节选
第十六条（节选）　法律援助申请人有材料证明属于下列人员之一的，免予核查经济困难状况：（一）无固定生活来源的未成年人、老年人、残疾人等特定群体；（二）社会救助、司法救助或者优抚对象；
按引导语核对前两项的归属
-/
def check_35eb53f3edd1_16 : Rule :=
  ⟨"法律援助申请人有材料证明属于下列人员之一的，免予核查经济困难状况", .member, "无固定生活来源的未成年人、老年人、残疾人等特定群体", "社会救助、司法救助或者优抚对象"⟩
theorem rule_35eb53f3edd1_16 (e : Evidence) (i : Position) :
    review check_35eb53f3edd1_16 e i = .listed ↔
    e.applies check_35eb53f3edd1_16 i (words check_35eb53f3edd1_16 i) = .yes ∧
    e.fact check_35eb53f3edd1_16 i (words check_35eb53f3edd1_16 i) = .yes :=
  positive_iff check_35eb53f3edd1_16 e i
example : tests check_35eb53f3edd1_16 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《宁夏回族自治区法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036af0e1638c6
原文节选
第二十九条（节选）　法律援助人员在实施法律援助活动中不得有下列行为：（一）无正当理由拒绝、拖延或者终止办理法律援助事项；（二）无正当理由，擅自将法律援助事项转委托他人办理；
按引导语核对前两项禁止事项
-/
def check_35eb53f3edd1_29 : Rule :=
  ⟨"法律援助人员在实施法律援助活动中不得有下列行为", .ban, "无正当理由拒绝、拖延或者终止办理法律援助事项", "无正当理由，擅自将法律援助事项转委托他人办理"⟩
theorem rule_35eb53f3edd1_29 (e : Evidence) (i : Position) :
    review check_35eb53f3edd1_29 e i = .prohibited ↔
    e.applies check_35eb53f3edd1_29 i (words check_35eb53f3edd1_29 i) = .yes ∧
    e.fact check_35eb53f3edd1_29 i (words check_35eb53f3edd1_29 i) = .yes :=
  positive_iff check_35eb53f3edd1_29 e i
example : tests check_35eb53f3edd1_29 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《宁夏回族自治区法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036af0e1638c6
原文节选
第三十二条（节选）　法律援助机构及其工作人员有下列情形之一的，由设立该法律援助机构的司法行政部门责令限期改正；有违法所得的，责令退还或者没收违法所得；对直接负责的主管人员和其他直接责任人员，依法给予处分：（一）拒绝为符合法律援助条件的人员提供法律援助，或者故意为不符合法律援助条件的人员提供法律援助；（二）指派不符合规定的人员提供法律援助；
按引导语核对前两项的归属
-/
def check_35eb53f3edd1_32 : Rule :=
  ⟨"法律援助机构及其工作人员有下列情形之一的，由设立该法律援助机构的司法行政部门责令限期改正；有违法所得的，责令退还或者没收违法所得；对直接负责的主管人员和其他直接责任人员，依法给予处分", .member, "拒绝为符合法律援助条件的人员提供法律援助，或者故意为不符合法律援助条件的人员提供法律援助", "指派不符合规定的人员提供法律援助"⟩
theorem rule_35eb53f3edd1_32 (e : Evidence) (i : Position) :
    review check_35eb53f3edd1_32 e i = .listed ↔
    e.applies check_35eb53f3edd1_32 i (words check_35eb53f3edd1_32 i) = .yes ∧
    e.fact check_35eb53f3edd1_32 i (words check_35eb53f3edd1_32 i) = .yes :=
  positive_iff check_35eb53f3edd1_32 e i
example : tests check_35eb53f3edd1_32 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《宁夏回族自治区测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e2d1b019c6
原文节选
第十四条（节选）　基础测绘成果应当按照下列规定进行定期更新：（一）全区统一布设的测绘控制网，更新周期不超过十年；（二）全区航空航天遥感影像、基础地理信息数据、自治区系列地图更新周期不超过五年；
按引导语核对前两项的归属
-/
def check_2ddb56b6a1aa_14 : Rule :=
  ⟨"基础测绘成果应当按照下列规定进行定期更新", .member, "全区统一布设的测绘控制网，更新周期不超过十年", "全区航空航天遥感影像、基础地理信息数据、自治区系列地图更新周期不超过五年"⟩
theorem rule_2ddb56b6a1aa_14 (e : Evidence) (i : Position) :
    review check_2ddb56b6a1aa_14 e i = .listed ↔
    e.applies check_2ddb56b6a1aa_14 i (words check_2ddb56b6a1aa_14 i) = .yes ∧
    e.fact check_2ddb56b6a1aa_14 i (words check_2ddb56b6a1aa_14 i) = .yes :=
  positive_iff check_2ddb56b6a1aa_14 e i
example : tests check_2ddb56b6a1aa_14 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《宁夏回族自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41ed0fbd7dea
原文节选
第二十条（节选）　瓶装燃气经营企业在气瓶充装、瓶装燃气经营过程中，不得有下列行为：（一）擅自为非自有气瓶充装燃气；（二）销售未经许可的充装单位充装的瓶装燃气或者销售充装单位擅自为非自有气瓶充装的瓶装燃气；
按引导语核对前两项禁止事项
-/
def check_31dd8a21a374_20 : Rule :=
  ⟨"瓶装燃气经营企业在气瓶充装、瓶装燃气经营过程中，不得有下列行为", .ban, "擅自为非自有气瓶充装燃气", "销售未经许可的充装单位充装的瓶装燃气或者销售充装单位擅自为非自有气瓶充装的瓶装燃气"⟩
theorem rule_31dd8a21a374_20 (e : Evidence) (i : Position) :
    review check_31dd8a21a374_20 e i = .prohibited ↔
    e.applies check_31dd8a21a374_20 i (words check_31dd8a21a374_20 i) = .yes ∧
    e.fact check_31dd8a21a374_20 i (words check_31dd8a21a374_20 i) = .yes :=
  positive_iff check_31dd8a21a374_20 e i
example : tests check_31dd8a21a374_20 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《宁夏回族自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41ed0fbd7dea
原文节选
第二十八条（节选）　燃气用户及相关单位和个人不得有下列行为：（一）擅自操作公用燃气阀门；（二）将燃气管道作为负重支架或者接地引线；
按引导语核对前两项禁止事项
-/
def check_31dd8a21a374_28 : Rule :=
  ⟨"燃气用户及相关单位和个人不得有下列行为", .ban, "擅自操作公用燃气阀门", "将燃气管道作为负重支架或者接地引线"⟩
theorem rule_31dd8a21a374_28 (e : Evidence) (i : Position) :
    review check_31dd8a21a374_28 e i = .prohibited ↔
    e.applies check_31dd8a21a374_28 i (words check_31dd8a21a374_28 i) = .yes ∧
    e.fact check_31dd8a21a374_28 i (words check_31dd8a21a374_28 i) = .yes :=
  positive_iff check_31dd8a21a374_28 e i
example : tests check_31dd8a21a374_28 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《宁夏回族自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41ed0fbd7dea
原文节选
第二十九条（节选）　瓶装燃气用户及相关单位和个人，除应当遵守本条例第二十八条的规定外，还不得有下列行为：（一）使用非法制造、非法改装以及报废的气瓶和超期限未检验或者检验不合格的气瓶；（二）违规使用气液两相气瓶和瓶组供气；
按引导语核对前两项的归属
-/
def check_31dd8a21a374_29 : Rule :=
  ⟨"瓶装燃气用户及相关单位和个人，除应当遵守本条例第二十八条的规定外，还不得有下列行为", .member, "使用非法制造、非法改装以及报废的气瓶和超期限未检验或者检验不合格的气瓶", "违规使用气液两相气瓶和瓶组供气"⟩
theorem rule_31dd8a21a374_29 (e : Evidence) (i : Position) :
    review check_31dd8a21a374_29 e i = .listed ↔
    e.applies check_31dd8a21a374_29 i (words check_31dd8a21a374_29 i) = .yes ∧
    e.fact check_31dd8a21a374_29 i (words check_31dd8a21a374_29 i) = .yes :=
  positive_iff check_31dd8a21a374_29 e i
example : tests check_31dd8a21a374_29 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《宁夏回族自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41ed0fbd7dea
原文节选
第五十三条（节选）　违反本条例规定，燃气用户及相关单位和个人有下列行为之一的，由燃气管理部门责令限期改正；逾期不改正的，对单位可以处一万元以上十万元以下罚款，对个人可以处一千元以下罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任：（一）违规使用气液两相气瓶和瓶组供气的；（二）擅自处理气瓶内的残液或者更换气瓶减压装置的；
按引导语核对前两项的归属
-/
def check_31dd8a21a374_53 : Rule :=
  ⟨"违反本条例规定，燃气用户及相关单位和个人有下列行为之一的，由燃气管理部门责令限期改正；逾期不改正的，对单位可以处一万元以上十万元以下罚款，对个人可以处一千元以下罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任", .member, "违规使用气液两相气瓶和瓶组供气的", "擅自处理气瓶内的残液或者更换气瓶减压装置的"⟩
theorem rule_31dd8a21a374_53 (e : Evidence) (i : Position) :
    review check_31dd8a21a374_53 e i = .listed ↔
    e.applies check_31dd8a21a374_53 i (words check_31dd8a21a374_53 i) = .yes ∧
    e.fact check_31dd8a21a374_53 i (words check_31dd8a21a374_53 i) = .yes :=
  positive_iff check_31dd8a21a374_53 e i
example : tests check_31dd8a21a374_53 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《宁夏回族自治区爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a90782803c2b
原文节选
第十六条（节选）　公共场所应当符合下列要求：(一)建立健全卫生管理制度，配备专职或者兼职卫生管理人员；(二)通风、水质、采光、照明、噪音以及顾客用具和卫生设施应当符合国家卫生标准和要求；
按引导语核对前两项义务
-/
def check_7927c0488fde_16 : Rule :=
  ⟨"公共场所应当符合下列要求", .must, "建立健全卫生管理制度，配备专职或者兼职卫生管理人员", "通风、水质、采光、照明、噪音以及顾客用具和卫生设施应当符合国家卫生标准和要求"⟩
theorem rule_7927c0488fde_16 (e : Evidence) (i : Position) :
    review check_7927c0488fde_16 e i = .fulfilled ↔
    e.applies check_7927c0488fde_16 i (words check_7927c0488fde_16 i) = .yes ∧
    e.fact check_7927c0488fde_16 i (words check_7927c0488fde_16 i) = .yes :=
  positive_iff check_7927c0488fde_16 e i
example : tests check_7927c0488fde_16 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《宁夏回族自治区爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a90782803c2b
原文节选
第三十七条（节选）　禁止吸烟场所的经营者或者管理者应当履行下列控烟职责：(一)建立禁止吸烟管理制度，做好宣传教育工作;(二)在禁止吸烟场所设置明显的禁止吸烟标志;
按引导语核对前两项的归属
-/
def check_7927c0488fde_37 : Rule :=
  ⟨"禁止吸烟场所的经营者或者管理者应当履行下列控烟职责", .member, "建立禁止吸烟管理制度，做好宣传教育工作", "在禁止吸烟场所设置明显的禁止吸烟标志"⟩
theorem rule_7927c0488fde_37 (e : Evidence) (i : Position) :
    review check_7927c0488fde_37 e i = .listed ↔
    e.applies check_7927c0488fde_37 i (words check_7927c0488fde_37 i) = .yes ∧
    e.fact check_7927c0488fde_37 i (words check_7927c0488fde_37 i) = .yes :=
  positive_iff check_7927c0488fde_37 e i
example : tests check_7927c0488fde_37 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《宁夏回族自治区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036bb5b3c3993
原文节选
第十二条（节选）　自治区依法实施下列生态环境保护制度：（一）生态环境影响评价制度；（二）建设项目需要配套建设的环境保护设施应当与主体工程同时设计、同时施工、同时投产使用的制度；
按引导语核对前两项的归属
-/
def check_9caedf8acae3_12 : Rule :=
  ⟨"自治区依法实施下列生态环境保护制度", .member, "生态环境影响评价制度", "建设项目需要配套建设的环境保护设施应当与主体工程同时设计、同时施工、同时投产使用的制度"⟩
theorem rule_9caedf8acae3_12 (e : Evidence) (i : Position) :
    review check_9caedf8acae3_12 e i = .listed ↔
    e.applies check_9caedf8acae3_12 i (words check_9caedf8acae3_12 i) = .yes ∧
    e.fact check_9caedf8acae3_12 i (words check_9caedf8acae3_12 i) = .yes :=
  positive_iff check_9caedf8acae3_12 e i
example : tests check_9caedf8acae3_12 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《宁夏回族自治区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036bb5b3c3993
原文节选
第三十二条（节选）　在城市建成区范围内，不得有下列行为：（一）二十二时至次日六时期间，在用于居住、医疗卫生、文化教育、机关团体办公、社会福利等为主的噪声敏感建筑物集中区域，进行产生噪声的建筑施工作业。抢修、抢险施工作业，因生产工艺要求或者其他特殊需要必须连续施工作业的除外，因特殊需要必须连续施工作业的，应当向建设工程行业主管部门提出申请取得证明，并在施工现场显著位置公示或者以其他方式提前公告附近居民；（二）在举行中等学校招生考试、高等学校招生统一考试期间，在考点周围二百米范围内从事产生或者可能产生环境噪声污染影响考试环境的活动；
按引导语核对前两项禁止事项
-/
def check_9caedf8acae3_32 : Rule :=
  ⟨"在城市建成区范围内，不得有下列行为", .ban, "二十二时至次日六时期间，在用于居住、医疗卫生、文化教育、机关团体办公、社会福利等为主的噪声敏感建筑物集中区域，进行产生噪声的建筑施工作业。抢修、抢险施工作业，因生产工艺要求或者其他特殊需要必须连续施工作业的除外，因特殊需要必须连续施工作业的，应当向建设工程行业主管部门提出申请取得证明，并在施工现场显著位置公示或者以其他方式提前公告附近居民", "在举行中等学校招生考试、高等学校招生统一考试期间，在考点周围二百米范围内从事产生或者可能产生环境噪声污染影响考试环境的活动"⟩
theorem rule_9caedf8acae3_32 (e : Evidence) (i : Position) :
    review check_9caedf8acae3_32 e i = .prohibited ↔
    e.applies check_9caedf8acae3_32 i (words check_9caedf8acae3_32 i) = .yes ∧
    e.fact check_9caedf8acae3_32 i (words check_9caedf8acae3_32 i) = .yes :=
  positive_iff check_9caedf8acae3_32 e i
example : tests check_9caedf8acae3_32 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《宁夏回族自治区生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dcec106bc7c25
原文节选
第十五条（节选）　管道直饮水经营单位应当依法取得相关证照，向所在地卫生健康主管部门备案，并遵守下列规定：（一）以集中式供水或者其他符合卫生标准的水为水源，供水水质符合相关卫生标准；（二）设置能满足制水工艺和卫生要求的用（制）水间；
按引导语核对前两项义务
-/
def check_ab2880f1a728_15 : Rule :=
  ⟨"管道直饮水经营单位应当依法取得相关证照，向所在地卫生健康主管部门备案，并遵守下列规定", .must, "以集中式供水或者其他符合卫生标准的水为水源，供水水质符合相关卫生标准", "设置能满足制水工艺和卫生要求的用（制）水间"⟩
theorem rule_ab2880f1a728_15 (e : Evidence) (i : Position) :
    review check_ab2880f1a728_15 e i = .fulfilled ↔
    e.applies check_ab2880f1a728_15 i (words check_ab2880f1a728_15 i) = .yes ∧
    e.fact check_ab2880f1a728_15 i (words check_ab2880f1a728_15 i) = .yes :=
  positive_iff check_ab2880f1a728_15 e i
example : tests check_ab2880f1a728_15 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《宁夏回族自治区生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dcec106bc7c25
原文节选
第十六条（节选）　现制现售饮用水经营单位应当依法取得相关证照，向所在地卫生健康主管部门备案，并遵守下列规定：（一）以集中式供水或者其他符合卫生标准的水为水源，供水水质符合相关卫生标准；（二）制水设备的设置符合城市管理规定和卫生规范要求；
按引导语核对前两项义务
-/
def check_ab2880f1a728_16 : Rule :=
  ⟨"现制现售饮用水经营单位应当依法取得相关证照，向所在地卫生健康主管部门备案，并遵守下列规定", .must, "以集中式供水或者其他符合卫生标准的水为水源，供水水质符合相关卫生标准", "制水设备的设置符合城市管理规定和卫生规范要求"⟩
theorem rule_ab2880f1a728_16 (e : Evidence) (i : Position) :
    review check_ab2880f1a728_16 e i = .fulfilled ↔
    e.applies check_ab2880f1a728_16 i (words check_ab2880f1a728_16 i) = .yes ∧
    e.fact check_ab2880f1a728_16 i (words check_ab2880f1a728_16 i) = .yes :=
  positive_iff check_ab2880f1a728_16 e i
example : tests check_ab2880f1a728_16 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《宁夏回族自治区生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dcec106bc7c25
原文节选
第三十八条（节选）　违反本条例规定，有下列情形之一的，由卫生健康主管部门责令限期改正；逾期未改正的，按照下列规定处罚：（一）城市集中式供水单位未取得卫生许可擅自供水的，处以三万元以上五万元以下罚款；（二）二次供水单位未取得卫生许可擅自供水的，处以一万元以上三万元以下罚款；
按引导语核对前两项的归属
-/
def check_ab2880f1a728_38 : Rule :=
  ⟨"违反本条例规定，有下列情形之一的，由卫生健康主管部门责令限期改正；逾期未改正的，按照下列规定处罚", .member, "城市集中式供水单位未取得卫生许可擅自供水的，处以三万元以上五万元以下罚款", "二次供水单位未取得卫生许可擅自供水的，处以一万元以上三万元以下罚款"⟩
theorem rule_ab2880f1a728_38 (e : Evidence) (i : Position) :
    review check_ab2880f1a728_38 e i = .listed ↔
    e.applies check_ab2880f1a728_38 i (words check_ab2880f1a728_38 i) = .yes ∧
    e.fact check_ab2880f1a728_38 i (words check_ab2880f1a728_38 i) = .yes :=
  positive_iff check_ab2880f1a728_38 e i
example : tests check_ab2880f1a728_38 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《宁夏回族自治区生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dcec106bc7c25
原文节选
第三十九条（节选）　违反本条例规定，供水单位、涉水产品生产经营单位有下列情形之一的，由卫生健康主管部门、城市供水主管部门依据职责责令限期改正；逾期未改正的，处以一千元以上五千元以下罚款；情节严重的，处以五千元以上二万元以下罚款：（一）未建立生活饮用水卫生管理制度、档案或者未配备专（兼）职卫生管理人员的；（二）未按规定报送水质检测资料的；
按引导语核对前两项的归属
-/
def check_ab2880f1a728_39 : Rule :=
  ⟨"违反本条例规定，供水单位、涉水产品生产经营单位有下列情形之一的，由卫生健康主管部门、城市供水主管部门依据职责责令限期改正；逾期未改正的，处以一千元以上五千元以下罚款；情节严重的，处以五千元以上二万元以下罚款", .member, "未建立生活饮用水卫生管理制度、档案或者未配备专（兼）职卫生管理人员的", "未按规定报送水质检测资料的"⟩
theorem rule_ab2880f1a728_39 (e : Evidence) (i : Position) :
    review check_ab2880f1a728_39 e i = .listed ↔
    e.applies check_ab2880f1a728_39 i (words check_ab2880f1a728_39 i) = .yes ∧
    e.fact check_ab2880f1a728_39 i (words check_ab2880f1a728_39 i) = .yes :=
  positive_iff check_ab2880f1a728_39 e i
example : tests check_ab2880f1a728_39 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《宁夏回族自治区生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dcec106bc7c25
原文节选
第四十一条（节选）　违反本条例规定，管道直饮水或者现制现售饮用水生产经营单位有下列行为之一的，由卫生健康主管部门责令限期改正；逾期未改正的，处以一千元以上五千元以下罚款；情节严重的，处以五千元以上一万元以下罚款:（一）未向卫生健康主管部门备案的；（二）供水水质不符合相关卫生标准的；
按引导语核对前两项的归属
-/
def check_ab2880f1a728_41 : Rule :=
  ⟨"违反本条例规定，管道直饮水或者现制现售饮用水生产经营单位有下列行为之一的，由卫生健康主管部门责令限期改正；逾期未改正的，处以一千元以上五千元以下罚款；情节严重的，处以五千元以上一万元以下罚款", .member, "未向卫生健康主管部门备案的", "供水水质不符合相关卫生标准的"⟩
theorem rule_ab2880f1a728_41 (e : Evidence) (i : Position) :
    review check_ab2880f1a728_41 e i = .listed ↔
    e.applies check_ab2880f1a728_41 i (words check_ab2880f1a728_41 i) = .yes ∧
    e.fact check_ab2880f1a728_41 i (words check_ab2880f1a728_41 i) = .yes :=
  positive_iff check_ab2880f1a728_41 e i
example : tests check_ab2880f1a728_41 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《宁夏回族自治区电动自行车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b21cd4356e58
原文节选
第十条（节选）　电动自行车驾驶人应当掌握车辆性能和驾驶技术，遵守下列交通安全通行规定：（一）驾驶人应当年满十六周岁，且无妨碍安全驾驶的身体缺陷；（二）驾驶人和乘坐人应当规范佩戴安全头盔，乘坐人应当正向骑坐；
按引导语核对前两项义务
-/
def check_780393bb079a_10 : Rule :=
  ⟨"电动自行车驾驶人应当掌握车辆性能和驾驶技术，遵守下列交通安全通行规定", .must, "驾驶人应当年满十六周岁，且无妨碍安全驾驶的身体缺陷", "驾驶人和乘坐人应当规范佩戴安全头盔，乘坐人应当正向骑坐"⟩
theorem rule_780393bb079a_10 (e : Evidence) (i : Position) :
    review check_780393bb079a_10 e i = .fulfilled ↔
    e.applies check_780393bb079a_10 i (words check_780393bb079a_10 i) = .yes ∧
    e.fact check_780393bb079a_10 i (words check_780393bb079a_10 i) = .yes :=
  positive_iff check_780393bb079a_10 e i
example : tests check_780393bb079a_10 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《宁夏回族自治区电动自行车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b21cd4356e58
原文节选
第十一条（节选）　驾驶电动自行车上道路行驶，不得有下列行为：（一）违反交通信号指示通行、超速行驶、逆向行驶或者不按规定车道行驶；（二）驾驶不具备搭载条件的电动自行车载人，十六周岁以上不满十八周岁的未成年人驾驶电动自行车搭载人员；
按引导语核对前两项禁止事项
-/
def check_780393bb079a_11 : Rule :=
  ⟨"驾驶电动自行车上道路行驶，不得有下列行为", .ban, "违反交通信号指示通行、超速行驶、逆向行驶或者不按规定车道行驶", "驾驶不具备搭载条件的电动自行车载人，十六周岁以上不满十八周岁的未成年人驾驶电动自行车搭载人员"⟩
theorem rule_780393bb079a_11 (e : Evidence) (i : Position) :
    review check_780393bb079a_11 e i = .prohibited ↔
    e.applies check_780393bb079a_11 i (words check_780393bb079a_11 i) = .yes ∧
    e.fact check_780393bb079a_11 i (words check_780393bb079a_11 i) = .yes :=
  positive_iff check_780393bb079a_11 e i
example : tests check_780393bb079a_11 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《宁夏回族自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8135afed2e41
原文节选
第四十三条（节选）　信用主体有下列严重失信行为之一的，应当将其列入严重失信主体名单：（一）严重危害人民群众身体健康和生命安全的行为，包括食品药品、生态环境、工程质量、安全生产、消防安全、强制性产品认证等领域的严重失信行为；（二）严重破坏市场公平竞争秩序和社会正常秩序的行为，包括贿赂、逃税骗税、恶意逃废债务、恶意拖欠货款或者服务费、恶意欠薪、非法集资、合同欺诈、传销、无证照经营、制售假冒伪劣产品和故意侵犯知识产权、出借和借用资质投标、围标串标、虚假宣传、恶意误导、侵害消费者或者证券期货投资者合法权益、严重破坏网络空间传播秩序、聚众扰乱社会秩序等严重失信行为；
按引导语核对前两项的归属
-/
def check_54615066a49c_43 : Rule :=
  ⟨"信用主体有下列严重失信行为之一的，应当将其列入严重失信主体名单", .member, "严重危害人民群众身体健康和生命安全的行为，包括食品药品、生态环境、工程质量、安全生产、消防安全、强制性产品认证等领域的严重失信行为", "严重破坏市场公平竞争秩序和社会正常秩序的行为，包括贿赂、逃税骗税、恶意逃废债务、恶意拖欠货款或者服务费、恶意欠薪、非法集资、合同欺诈、传销、无证照经营、制售假冒伪劣产品和故意侵犯知识产权、出借和借用资质投标、围标串标、虚假宣传、恶意误导、侵害消费者或者证券期货投资者合法权益、严重破坏网络空间传播秩序、聚众扰乱社会秩序等严重失信行为"⟩
theorem rule_54615066a49c_43 (e : Evidence) (i : Position) :
    review check_54615066a49c_43 e i = .listed ↔
    e.applies check_54615066a49c_43 i (words check_54615066a49c_43 i) = .yes ∧
    e.fact check_54615066a49c_43 i (words check_54615066a49c_43 i) = .yes :=
  positive_iff check_54615066a49c_43 e i
example : tests check_54615066a49c_43 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《宁夏回族自治区节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196333e6a005cd1
原文节选
第四十三条（节选）　违反本条例规定，有下列行为之一的，责令限期改正，处以五千元以上二万元以下罚款：（一）不按规定报送年度用水情况的；（二）不办理计划用水指标擅自用水的；
按引导语核对前两项的归属
-/
def check_fb7cbc8ec7c5_43 : Rule :=
  ⟨"违反本条例规定，有下列行为之一的，责令限期改正，处以五千元以上二万元以下罚款", .member, "不按规定报送年度用水情况的", "不办理计划用水指标擅自用水的"⟩
theorem rule_fb7cbc8ec7c5_43 (e : Evidence) (i : Position) :
    review check_fb7cbc8ec7c5_43 e i = .listed ↔
    e.applies check_fb7cbc8ec7c5_43 i (words check_fb7cbc8ec7c5_43 i) = .yes ∧
    e.fact check_fb7cbc8ec7c5_43 i (words check_fb7cbc8ec7c5_43 i) = .yes :=
  positive_iff check_fb7cbc8ec7c5_43 e i
example : tests check_fb7cbc8ec7c5_43 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《宁夏回族自治区行政复议条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fbb5131069f
原文节选
第三十六条（节选）　有下列情形之一的，申请人应当提供证据：（一）认为被申请人不履行法定职责的，提供曾经要求被申请人履行法定职责的证据，但是被申请人应当依职权主动履行法定职责或者申请人因正当理由不能提供的除外；（二）提出行政赔偿请求的，提供受行政行为侵害而造成损害的证据，但是因被申请人原因导致申请人无法举证的，由被申请人承担举证责任；
按引导语核对前两项的归属
-/
def check_df8f935d28cb_36 : Rule :=
  ⟨"有下列情形之一的，申请人应当提供证据", .member, "认为被申请人不履行法定职责的，提供曾经要求被申请人履行法定职责的证据，但是被申请人应当依职权主动履行法定职责或者申请人因正当理由不能提供的除外", "提出行政赔偿请求的，提供受行政行为侵害而造成损害的证据，但是因被申请人原因导致申请人无法举证的，由被申请人承担举证责任"⟩
theorem rule_df8f935d28cb_36 (e : Evidence) (i : Position) :
    review check_df8f935d28cb_36 e i = .listed ↔
    e.applies check_df8f935d28cb_36 i (words check_df8f935d28cb_36 i) = .yes ∧
    e.fact check_df8f935d28cb_36 i (words check_df8f935d28cb_36 i) = .yes :=
  positive_iff check_df8f935d28cb_36 e i
example : tests check_df8f935d28cb_36 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《宁夏回族自治区行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dd6e07ae61c38
原文节选
第十条（节选）　行政执法监督机构应当严格履行下列行政执法监督职责:（一）具体实施法律、法规、规章规定由行政执法监督机关或者行政执法监督机构行使的行政执法监督职责;（二）负责统一审查本级人民政府或者本部门制定的行政规范性文件的合法性和适当性;
按引导语核对前两项义务
-/
def check_59a581020a34_10 : Rule :=
  ⟨"行政执法监督机构应当严格履行下列行政执法监督职责", .must, "具体实施法律、法规、规章规定由行政执法监督机关或者行政执法监督机构行使的行政执法监督职责", "负责统一审查本级人民政府或者本部门制定的行政规范性文件的合法性和适当性"⟩
theorem rule_59a581020a34_10 (e : Evidence) (i : Position) :
    review check_59a581020a34_10 e i = .fulfilled ↔
    e.applies check_59a581020a34_10 i (words check_59a581020a34_10 i) = .yes ∧
    e.fact check_59a581020a34_10 i (words check_59a581020a34_10 i) = .yes :=
  positive_iff check_59a581020a34_10 e i
example : tests check_59a581020a34_10 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《宁夏回族自治区计算机信息系统安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc20c30c6e
原文节选
第十七条（节选）　任何单位或者个人不得利用计算机信息系统制作、传播、复制下列有害信息：（一）危害国家统一、主权和领土完整的；（二）泄露国家秘密、危害国家安全或者损害国家荣誉和利益的；
按引导语核对前两项禁止事项
-/
def check_9eda0f7342eb_17 : Rule :=
  ⟨"任何单位或者个人不得利用计算机信息系统制作、传播、复制下列有害信息", .ban, "危害国家统一、主权和领土完整的", "泄露国家秘密、危害国家安全或者损害国家荣誉和利益的"⟩
theorem rule_9eda0f7342eb_17 (e : Evidence) (i : Position) :
    review check_9eda0f7342eb_17 e i = .prohibited ↔
    e.applies check_9eda0f7342eb_17 i (words check_9eda0f7342eb_17 i) = .yes ∧
    e.fact check_9eda0f7342eb_17 i (words check_9eda0f7342eb_17 i) = .yes :=
  positive_iff check_9eda0f7342eb_17 e i
example : tests check_9eda0f7342eb_17 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《宁夏回族自治区计算机信息系统安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc20c30c6e
原文节选
第三十八条（节选）　公安机关、国家安全机关、保密行政管理等部门的工作人员有下列行为之一的，对直接负责的主管人员和其他直接责任人员给予处分；构成犯罪的，依法追究刑事责任：（一）不履行监督检查职责,造成严重后果的；（二）收到备案材料，不按照规定期限和要求办理的；
按引导语核对前两项的归属
-/
def check_9eda0f7342eb_38 : Rule :=
  ⟨"公安机关、国家安全机关、保密行政管理等部门的工作人员有下列行为之一的，对直接负责的主管人员和其他直接责任人员给予处分；构成犯罪的，依法追究刑事责任", .member, "不履行监督检查职责,造成严重后果的", "收到备案材料，不按照规定期限和要求办理的"⟩
theorem rule_9eda0f7342eb_38 (e : Evidence) (i : Position) :
    review check_9eda0f7342eb_38 e i = .listed ↔
    e.applies check_9eda0f7342eb_38 i (words check_9eda0f7342eb_38 i) = .yes ∧
    e.fact check_9eda0f7342eb_38 i (words check_9eda0f7342eb_38 i) = .yes :=
  positive_iff check_9eda0f7342eb_38 e i
example : tests check_9eda0f7342eb_38 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《宁夏回族自治区财政监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eac0606f02341
原文节选
第二十条（节选）　被监督对象有下列情形之一的，由财政部门责令改正，给予警告；直接负责的主管人员和其他直接责任人员属于国家工作人员的，由财政部门提出给予处分的建议；构成犯罪的，依法追究刑事责任：（一）拒绝、阻挠财政部门依法实施监督的；（二）拒绝提供或者不如实提供有关资料的；
按引导语核对前两项的归属
-/
def check_19302e142b0f_20 : Rule :=
  ⟨"被监督对象有下列情形之一的，由财政部门责令改正，给予警告；直接负责的主管人员和其他直接责任人员属于国家工作人员的，由财政部门提出给予处分的建议；构成犯罪的，依法追究刑事责任", .member, "拒绝、阻挠财政部门依法实施监督的", "拒绝提供或者不如实提供有关资料的"⟩
theorem rule_19302e142b0f_20 (e : Evidence) (i : Position) :
    review check_19302e142b0f_20 e i = .listed ↔
    e.applies check_19302e142b0f_20 i (words check_19302e142b0f_20 i) = .yes ∧
    e.fact check_19302e142b0f_20 i (words check_19302e142b0f_20 i) = .yes :=
  positive_iff check_19302e142b0f_20 e i
example : tests check_19302e142b0f_20 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《宁夏回族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a91474853daf
原文节选
第五十二条（节选）　驾驶非机动车应当遵守下列规定：（一）在非机动车道内顺向行驶。在没有划设非机动车道的道路上，自行车、电动自行车应当在距离道路右侧边缘线向左一点五米的范围内行驶，其他非机动车应当在距离道路右侧边缘线向左二点二米范围内行驶；（二）在没有划设非机动车道的道路上，不得并排骑行；在非机动车道内行驶，与相邻行驶的非机动车保持安全距离；在与行人混行的道路上避让行人；
按引导语核对前两项的归属
-/
def check_50e39f718b2e_52 : Rule :=
  ⟨"驾驶非机动车应当遵守下列规定", .member, "在非机动车道内顺向行驶。在没有划设非机动车道的道路上，自行车、电动自行车应当在距离道路右侧边缘线向左一点五米的范围内行驶，其他非机动车应当在距离道路右侧边缘线向左二点二米范围内行驶", "在没有划设非机动车道的道路上，不得并排骑行；在非机动车道内行驶，与相邻行驶的非机动车保持安全距离；在与行人混行的道路上避让行人"⟩
theorem rule_50e39f718b2e_52 (e : Evidence) (i : Position) :
    review check_50e39f718b2e_52 e i = .listed ↔
    e.applies check_50e39f718b2e_52 i (words check_50e39f718b2e_52 i) = .yes ∧
    e.fact check_50e39f718b2e_52 i (words check_50e39f718b2e_52 i) = .yes :=
  positive_iff check_50e39f718b2e_52 e i
example : tests check_50e39f718b2e_52 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《宁夏回族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a91474853daf
原文节选
第五十四条（节选）　行人和乘车人应当遵守下列规定：（一）行人应当在人行道上行走，没有人行道的，应当在距离道路右侧边缘线向左一米的范围内行走；（二）行人不得在车行道上行走或者兜售、发送物品；
按引导语核对前两项的归属
-/
def check_50e39f718b2e_54 : Rule :=
  ⟨"行人和乘车人应当遵守下列规定", .member, "行人应当在人行道上行走，没有人行道的，应当在距离道路右侧边缘线向左一米的范围内行走", "行人不得在车行道上行走或者兜售、发送物品"⟩
theorem rule_50e39f718b2e_54 (e : Evidence) (i : Position) :
    review check_50e39f718b2e_54 e i = .listed ↔
    e.applies check_50e39f718b2e_54 i (words check_50e39f718b2e_54 i) = .yes ∧
    e.fact check_50e39f718b2e_54 i (words check_50e39f718b2e_54 i) = .yes :=
  positive_iff check_50e39f718b2e_54 e i
example : tests check_50e39f718b2e_54 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《宁夏回族自治区道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914fddf00d2b8d
原文节选
第三十二条（节选）　道路货物运输站（场）经营者不得从事下列活动：（一）为运输车辆装卸国家禁运、限运的物品；（二）为无经营许可证或者证照不全的运输经营者提供服务；
按引导语核对前两项禁止事项
-/
def check_3e211e1dfab8_32 : Rule :=
  ⟨"道路货物运输站（场）经营者不得从事下列活动", .ban, "为运输车辆装卸国家禁运、限运的物品", "为无经营许可证或者证照不全的运输经营者提供服务"⟩
theorem rule_3e211e1dfab8_32 (e : Evidence) (i : Position) :
    review check_3e211e1dfab8_32 e i = .prohibited ↔
    e.applies check_3e211e1dfab8_32 i (words check_3e211e1dfab8_32 i) = .yes ∧
    e.fact check_3e211e1dfab8_32 i (words check_3e211e1dfab8_32 i) = .yes :=
  positive_iff check_3e211e1dfab8_32 e i
example : tests check_3e211e1dfab8_32 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《宁夏回族自治区邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612836187f75fa
原文节选
第四十三条（节选）　邮政企业、快递企业应当遵守下列规定：（一）建立并执行邮件、快件收寄验视制度；（二）建立应急保障制度，制定突发事件应急预案和专项预案，发生重大服务阻断时，应当及时向邮政管理部门和有关部门报告；
按引导语核对前两项义务
-/
def check_4014c059d9c5_43 : Rule :=
  ⟨"邮政企业、快递企业应当遵守下列规定", .must, "建立并执行邮件、快件收寄验视制度", "建立应急保障制度，制定突发事件应急预案和专项预案，发生重大服务阻断时，应当及时向邮政管理部门和有关部门报告"⟩
theorem rule_4014c059d9c5_43 (e : Evidence) (i : Position) :
    review check_4014c059d9c5_43 e i = .fulfilled ↔
    e.applies check_4014c059d9c5_43 i (words check_4014c059d9c5_43 i) = .yes ∧
    e.fact check_4014c059d9c5_43 i (words check_4014c059d9c5_43 i) = .yes :=
  positive_iff check_4014c059d9c5_43 e i
example : tests check_4014c059d9c5_43 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《宁夏回族自治区邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612836187f75fa
原文节选
第四十九条（节选）　违反本条例第二十一条第七项、第四十一条第五项、第七项、第八项、第九项规定的，分别按照下列规定处罚；构成犯罪的，依法追究刑事责任：（一）使用邮运车辆从事邮件运递以外的经营性活动和运输国家禁止、限制运输的物品，或者以出租、转借等方式允许其他单位或者个人使用邮运车辆的，由邮政管理部门责令改正，处一万元以上五万元以下罚款，有违法所得的，没收违法所得；（二）未经批准，擅自仿印邮票图案的，由邮政管理部门处以五千元以下罚款，并没收非法所得和非法物品；
按引导语核对前两项的归属
-/
def check_4014c059d9c5_49 : Rule :=
  ⟨"违反本条例第二十一条第七项、第四十一条第五项、第七项、第八项、第九项规定的，分别按照下列规定处罚；构成犯罪的，依法追究刑事责任", .member, "使用邮运车辆从事邮件运递以外的经营性活动和运输国家禁止、限制运输的物品，或者以出租、转借等方式允许其他单位或者个人使用邮运车辆的，由邮政管理部门责令改正，处一万元以上五万元以下罚款，有违法所得的，没收违法所得", "未经批准，擅自仿印邮票图案的，由邮政管理部门处以五千元以下罚款，并没收非法所得和非法物品"⟩
theorem rule_4014c059d9c5_49 (e : Evidence) (i : Position) :
    review check_4014c059d9c5_49 e i = .listed ↔
    e.applies check_4014c059d9c5_49 i (words check_4014c059d9c5_49 i) = .yes ∧
    e.fact check_4014c059d9c5_49 i (words check_4014c059d9c5_49 i) = .yes :=
  positive_iff check_4014c059d9c5_49 e i
example : tests check_4014c059d9c5_49 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《宁夏回族自治区防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284442b003b3
原文节选
第三十九条（节选）　县级以上人民政府应当适时组织地震、发展改革、住房城乡建设、民政、公安、国土资源、交通运输、水利、铁路、电力、通信等主管部门和单位对下列防震减灾工作情况进行专项监督检查：（一）城乡规划、土地利用总体规划、环境保护规划等与防震减灾规划的衔接与实施；（二）活断层探测、地震小区划、震害预测、地震安全性评价结果的应用；
按引导语核对前两项的归属
-/
def check_32d46db29ecb_39 : Rule :=
  ⟨"县级以上人民政府应当适时组织地震、发展改革、住房城乡建设、民政、公安、国土资源、交通运输、水利、铁路、电力、通信等主管部门和单位对下列防震减灾工作情况进行专项监督检查", .member, "城乡规划、土地利用总体规划、环境保护规划等与防震减灾规划的衔接与实施", "活断层探测、地震小区划、震害预测、地震安全性评价结果的应用"⟩
theorem rule_32d46db29ecb_39 (e : Evidence) (i : Position) :
    review check_32d46db29ecb_39 e i = .listed ↔
    e.applies check_32d46db29ecb_39 i (words check_32d46db29ecb_39 i) = .yes ∧
    e.fact check_32d46db29ecb_39 i (words check_32d46db29ecb_39 i) = .yes :=
  positive_iff check_32d46db29ecb_39 e i
example : tests check_32d46db29ecb_39 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《宁夏回族自治区防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284442b003b3
原文节选
第四十九条（节选）　本条例下列用语的含义：（一）地震监测设施，是指用于地震信息检测、传输和处理的设备、仪器和装置以及配套的监测场地。（二）抗震设防要求，是指建设工程抗御地震破坏的准则和在一定风险水准下抗震设计采用的地震烈度或地震动参数。
按引导语核对前两项的归属
-/
def check_32d46db29ecb_49 : Rule :=
  ⟨"本条例下列用语的含义", .member, "地震监测设施，是指用于地震信息检测、传输和处理的设备、仪器和装置以及配套的监测场地", "抗震设防要求，是指建设工程抗御地震破坏的准则和在一定风险水准下抗震设计采用的地震烈度或地震动参数"⟩
theorem rule_32d46db29ecb_49 (e : Evidence) (i : Position) :
    review check_32d46db29ecb_49 e i = .listed ↔
    e.applies check_32d46db29ecb_49 i (words check_32d46db29ecb_49 i) = .yes ∧
    e.fact check_32d46db29ecb_49 i (words check_32d46db29ecb_49 i) = .yes :=
  positive_iff check_32d46db29ecb_49 e i
example : tests check_32d46db29ecb_49 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《宁夏回族自治区食品生产加工小作坊小经营店和食品小摊点管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5f0f910912
原文节选
第十六条（节选）　小餐饮经营者从事餐饮经营活动，应当具备下列条件：（一）食品处理区布局合理，能够有效防止食品存放、加工过程中产生的交叉污染，食品处理区内不得设置卫生间；（二）配备有效的冷藏、洗涤、油烟排放设施，食品原料及容器隔墙离地存放，有专门存放餐厨垃圾的带盖容器；
按引导语核对前两项的归属
-/
def check_a1ca83c44c25_16 : Rule :=
  ⟨"小餐饮经营者从事餐饮经营活动，应当具备下列条件", .member, "食品处理区布局合理，能够有效防止食品存放、加工过程中产生的交叉污染，食品处理区内不得设置卫生间", "配备有效的冷藏、洗涤、油烟排放设施，食品原料及容器隔墙离地存放，有专门存放餐厨垃圾的带盖容器"⟩
theorem rule_a1ca83c44c25_16 (e : Evidence) (i : Position) :
    review check_a1ca83c44c25_16 e i = .listed ↔
    e.applies check_a1ca83c44c25_16 i (words check_a1ca83c44c25_16 i) = .yes ∧
    e.fact check_a1ca83c44c25_16 i (words check_a1ca83c44c25_16 i) = .yes :=
  positive_iff check_a1ca83c44c25_16 e i
example : tests check_a1ca83c44c25_16 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《宁夏回族自治区食品生产加工小作坊小经营店和食品小摊点管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5f0f910912
原文节选
第三十八条（节选）　违反本条例规定，食品小作坊、小经营店和食品小摊点有下列情形之一的，由县级以上人民政府食品安全监督管理部门责令限期改正，予以警告；逾期未改正的，处以一百元以上一千元以下罚款：（一）未按规定执行进货查验制度的；（二）采购、使用不符合食品安全标准的食品、食品原料、食品添加剂和食品相关产品的；
按引导语核对前两项的归属
-/
def check_a1ca83c44c25_38 : Rule :=
  ⟨"违反本条例规定，食品小作坊、小经营店和食品小摊点有下列情形之一的，由县级以上人民政府食品安全监督管理部门责令限期改正，予以警告；逾期未改正的，处以一百元以上一千元以下罚款", .member, "未按规定执行进货查验制度的", "采购、使用不符合食品安全标准的食品、食品原料、食品添加剂和食品相关产品的"⟩
theorem rule_a1ca83c44c25_38 (e : Evidence) (i : Position) :
    review check_a1ca83c44c25_38 e i = .listed ↔
    e.applies check_a1ca83c44c25_38 i (words check_a1ca83c44c25_38 i) = .yes ∧
    e.fact check_a1ca83c44c25_38 i (words check_a1ca83c44c25_38 i) = .yes :=
  positive_iff check_a1ca83c44c25_38 e i
example : tests check_a1ca83c44c25_38 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《宁夏回族自治区食品生产加工小作坊小经营店和食品小摊点管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5f0f910912
原文节选
第四十条（节选）　违反本条例规定，食品小作坊、小经营店和食品小摊点有下列情形之一的，由县级以上人民政府食品安全监督管理部门吊销登记证或者收回备案卡，并处以五千元以上二万元以下罚款；构成违反治安管理行为的，由公安机关依法给予治安管理处罚：（一）在其生产经营场所内发生食品安全事故，未及时开展有效处置，造成不良影响或者损失的；（二）隐瞒、谎报、缓报食品安全事故的；
按引导语核对前两项的归属
-/
def check_a1ca83c44c25_40 : Rule :=
  ⟨"违反本条例规定，食品小作坊、小经营店和食品小摊点有下列情形之一的，由县级以上人民政府食品安全监督管理部门吊销登记证或者收回备案卡，并处以五千元以上二万元以下罚款；构成违反治安管理行为的，由公安机关依法给予治安管理处罚", .member, "在其生产经营场所内发生食品安全事故，未及时开展有效处置，造成不良影响或者损失的", "隐瞒、谎报、缓报食品安全事故的"⟩
theorem rule_a1ca83c44c25_40 (e : Evidence) (i : Position) :
    review check_a1ca83c44c25_40 e i = .listed ↔
    e.applies check_a1ca83c44c25_40 i (words check_a1ca83c44c25_40 i) = .yes ∧
    e.fact check_a1ca83c44c25_40 i (words check_a1ca83c44c25_40 i) = .yes :=
  positive_iff check_a1ca83c44c25_40 e i
example : tests check_a1ca83c44c25_40 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
