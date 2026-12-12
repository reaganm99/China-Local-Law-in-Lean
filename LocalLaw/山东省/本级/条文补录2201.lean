import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《山东省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce41c30e39
原文节选
第五十七条（节选）　义务教育经费投入实行由县级以上人民政府根据职责共同负担、省人民政府负责统筹落实的体制。
办理管理主体
-/
def check_98ff8c4e68c3_57 : Rule := ⟨"义务教育经费投入实行", "县级以上人民政府根据职责共同负担、省人民政府", .administer, "负责统筹落实的体制", false, false⟩
theorem rule_98ff8c4e68c3_57 (e : Evidence) :
    review check_98ff8c4e68c3_57 e = .missing ↔ gap check_98ff8c4e68c3_57 e :=
  gap_iff check_98ff8c4e68c3_57 e
example : tests check_98ff8c4e68c3_57 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山东省人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682c4bd9b80656
原文节选
第八条（节选）　省人民代表大会常务委员会主任会议提出的属于省人民代表大会常务委员会职权范围内的议案，由省人民代表大会常务委员会最近召开的常务委员会会议审议。
决定审批主体
-/
def check_015d39ae1895_8 : Rule := ⟨"省人民代表大会常务委员会主任会议提出的属于省人民代表大会常务委员会职权范围内的议案，", "省人民代表大会常务委员会最近召开的常务委员会会议", .decide, "审议", false, false⟩
theorem rule_015d39ae1895_8 (e : Evidence) :
    review check_015d39ae1895_8 e = .missing ↔ gap check_015d39ae1895_8 e :=
  gap_iff check_015d39ae1895_8 e
example : tests check_015d39ae1895_8 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山东省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190c3b781933bee
原文节选
第五条（节选）　常务委员会会议召开的日期由常务委员会主任会议决定。
决定审批主体
-/
def check_0328901fc30f_5 : Rule := ⟨"常务委员会会议召开的日期", "常务委员会主任会议", .decide, "决定", false, false⟩
theorem rule_0328901fc30f_5 (e : Evidence) :
    review check_0328901fc30f_5 e = .missing ↔ gap check_0328901fc30f_5 e :=
  gap_iff check_0328901fc30f_5 e
example : tests check_0328901fc30f_5 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山东省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190c3b781933bee
原文节选
第七条（节选）　常务委员会会议议程草案由常务委员会主任会议拟订，
制定编制主体
-/
def check_0328901fc30f_7 : Rule := ⟨"常务委员会会议议程草案", "常务委员会主任会议", .prepare, "拟订", false, false⟩
theorem rule_0328901fc30f_7 (e : Evidence) :
    review check_0328901fc30f_7 e = .missing ↔ gap check_0328901fc30f_7 e :=
  gap_iff check_0328901fc30f_7 e
example : tests check_0328901fc30f_7 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山东省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0fede61229e3
原文节选
第五条（节选）　会议召开的日期、地点由省人民代表大会常务委员会决定并予以公布。
决定审批主体
-/
def check_54d1c01650ec_5 : Rule := ⟨"会议召开的日期、地点", "省人民代表大会常务委员会", .decide, "决定并予以公布", false, false⟩
theorem rule_54d1c01650ec_5 (e : Evidence) :
    review check_54d1c01650ec_5 e = .missing ↔ gap check_54d1c01650ec_5 e :=
  gap_iff check_54d1c01650ec_5 e
example : tests check_54d1c01650ec_5 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山东省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0fede61229e3
原文节选
第十七条（节选）　代表团审议议案和有关报告，由代表团全体会议、代表小组会议审议。
决定审批主体
-/
def check_54d1c01650ec_17 : Rule := ⟨"代表团审议议案和有关报告，", "代表团全体会议、代表小组会议", .decide, "审议", false, false⟩
theorem rule_54d1c01650ec_17 (e : Evidence) :
    review check_54d1c01650ec_17 e = .missing ↔ gap check_54d1c01650ec_17 e :=
  gap_iff check_54d1c01650ec_17 e
example : tests check_54d1c01650ec_17 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山东省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0fede61229e3
原文节选
第五十条（节选）　省人民代表大会会议选举的具体办法，由大会全体会议决定。
决定审批主体
-/
def check_54d1c01650ec_50 : Rule := ⟨"省人民代表大会会议选举的具体办法，", "大会全体会议", .decide, "决定", false, false⟩
theorem rule_54d1c01650ec_50 (e : Evidence) :
    review check_54d1c01650ec_50 e = .missing ↔ gap check_54d1c01650ec_50 e :=
  gap_iff check_54d1c01650ec_50 e
example : tests check_54d1c01650ec_50 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山东省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0fede61229e3
原文节选
第五十四条（节选）　具体办法由大会全体会议决定。
决定审批主体
-/
def check_54d1c01650ec_54 : Rule := ⟨"具体办法", "大会全体会议", .decide, "决定", false, false⟩
theorem rule_54d1c01650ec_54 (e : Evidence) :
    review check_54d1c01650ec_54 e = .missing ↔ gap check_54d1c01650ec_54 e :=
  gap_iff check_54d1c01650ec_54 e
example : tests check_54d1c01650ec_54 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山东省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0fede61229e3
原文节选
第七十三条（节选）　省人民代表大会通过的地方性法规，由主席团发布省人民代表大会公告予以公布。
公告发布主体
-/
def check_54d1c01650ec_73 : Rule := ⟨"省人民代表大会通过的地方性法规，", "主席团发布省人民代表大会", .publish, "公告予以公布", false, false⟩
theorem rule_54d1c01650ec_73 (e : Evidence) :
    review check_54d1c01650ec_73 e = .missing ↔ gap check_54d1c01650ec_73 e :=
  gap_iff check_54d1c01650ec_73 e
example : tests check_54d1c01650ec_73 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山东省体育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288556233d3b
原文节选
第二十八条（节选）　全省综合性运动会由省体育行政部门管理，
办理管理主体
-/
def check_3c17d88d1e05_28 : Rule := ⟨"全省综合性运动会", "省体育行政部门", .administer, "管理", false, false⟩
theorem rule_3c17d88d1e05_28 (e : Evidence) :
    review check_3c17d88d1e05_28 e = .missing ↔ gap check_3c17d88d1e05_28 e :=
  gap_iff check_3c17d88d1e05_28 e
example : tests check_3c17d88d1e05_28 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山东省供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964807485316b1
原文节选
第二十七条（节选）　具体办法由设区的市、县（市）人民政府制定。
制定编制主体
-/
def check_a01acc47c94e_27 : Rule := ⟨"具体办法", "设区的市、县（市）人民政府", .prepare, "制定", false, false⟩
theorem rule_a01acc47c94e_27 (e : Evidence) :
    review check_a01acc47c94e_27 e = .missing ↔ gap check_a01acc47c94e_27 e :=
  gap_iff check_a01acc47c94e_27 e
example : tests check_a01acc47c94e_27 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山东省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed184803c88
原文节选
第八条（节选）　乡道规划、村道规划由县级人民政府交通运输主管部门协助乡镇人民政府组织编制，
组织实施主体
-/
def check_c8ff79c0c7bf_8 : Rule := ⟨"乡道规划、村道规划", "县级人民政府交通运输主管部门协助乡镇人民政府", .organize, "组织编制", false, false⟩
theorem rule_c8ff79c0c7bf_8 (e : Evidence) :
    review check_c8ff79c0c7bf_8 e = .missing ↔ gap check_c8ff79c0c7bf_8 e :=
  gap_iff check_c8ff79c0c7bf_8 e
example : tests check_c8ff79c0c7bf_8 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山东省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed184803c88
原文节选
第十九条（节选）　在保修期限内发生的质量问题，由施工单位负责修复。
办理管理主体
-/
def check_c8ff79c0c7bf_19 : Rule := ⟨"在保修期限内发生的质量问题，", "施工单位", .administer, "负责修复", false, false⟩
theorem rule_c8ff79c0c7bf_19 (e : Evidence) :
    review check_c8ff79c0c7bf_19 e = .missing ↔ gap check_c8ff79c0c7bf_19 e :=
  gap_iff check_c8ff79c0c7bf_19 e
example : tests check_c8ff79c0c7bf_19 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山东省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed184803c88
原文节选
第二十六条（节选）　县道的养护由县级人民政府交通运输主管部门组织实施。
组织实施主体
-/
def check_c8ff79c0c7bf_26 : Rule := ⟨"县道的养护", "县级人民政府交通运输主管部门", .organize, "组织实施", false, false⟩
theorem rule_c8ff79c0c7bf_26 (e : Evidence) :
    review check_c8ff79c0c7bf_26 e = .missing ↔ gap check_c8ff79c0c7bf_26 e :=
  gap_iff check_c8ff79c0c7bf_26 e
example : tests check_c8ff79c0c7bf_26 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山东省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed184803c88
原文节选
第三十一条（节选）　农村公路养护作业的临时用地、砂石料场，以及因养护需要挖砂、采石、取土、取水的，由县（市、区）和乡镇人民政府统筹解决，
组织实施主体
-/
def check_c8ff79c0c7bf_31 : Rule := ⟨"农村公路养护作业的临时用地、砂石料场，以及因养护需要挖砂、采石、取土、取水的，", "县（市、区）和乡镇人民政府", .organize, "统筹解决", false, false⟩
theorem rule_c8ff79c0c7bf_31 (e : Evidence) :
    review check_c8ff79c0c7bf_31 e = .missing ↔ gap check_c8ff79c0c7bf_31 e :=
  gap_iff check_c8ff79c0c7bf_31 e
example : tests check_c8ff79c0c7bf_31 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山东省刘公岛甲午战争纪念地保护管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825f65f6868
原文节选
第二条（节选）　纪念地的保护范围，由省人民政府组织有关部门划定，
组织实施主体
-/
def check_7effc0f8ff6e_2 : Rule := ⟨"纪念地的保护范围，", "省人民政府", .organize, "组织有关部门划定", false, false⟩
theorem rule_7effc0f8ff6e_2 (e : Evidence) :
    review check_7effc0f8ff6e_2 e = .missing ↔ gap check_7effc0f8ff6e_2 e :=
  gap_iff check_7effc0f8ff6e_2 e
example : tests check_7effc0f8ff6e_2 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山东省劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827c8936a8d
原文节选
第四十二条（节选）　用人单位尚未建立工会的，由上级工会指导劳动者推举产生的代表依法申请仲裁。
办理管理主体
-/
def check_ad20becafe1b_42 : Rule := ⟨"用人单位尚未建立工会的，", "上级工会", .administer, "指导劳动者推举产生的代表依法申请仲裁", false, false⟩
theorem rule_ad20becafe1b_42 (e : Evidence) :
    review check_ad20becafe1b_42 e = .missing ↔ gap check_ad20becafe1b_42 e :=
  gap_iff check_ad20becafe1b_42 e
example : tests check_ad20becafe1b_42 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山东省劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a039940ca
原文节选
第三十二条（节选）　尚未建立工会的企业，由上级工会指导劳动者推举的代表与企业订立。
办理管理主体
-/
def check_7912c8cb29ce_32 : Rule := ⟨"尚未建立工会的企业，", "上级工会", .administer, "指导劳动者推举的代表与企业订立", false, false⟩
theorem rule_7912c8cb29ce_32 (e : Evidence) :
    review check_7912c8cb29ce_32 e = .missing ↔ gap check_7912c8cb29ce_32 e :=
  gap_iff check_7912c8cb29ce_32 e
example : tests check_7912c8cb29ce_32 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山东省劳动和社会保障监察条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b835f2ba3cd8
原文节选
第八条（节选）　县（市、区）和设区的市人力资源社会保障行政部门的劳动和社会保障监察管辖范围，由设区的市人民政府确定。
决定审批主体
-/
def check_87fc29f19990_8 : Rule := ⟨"县（市、区）和设区的市人力资源社会保障行政部门的劳动和社会保障监察管辖范围，", "设区的市人民政府", .decide, "确定", false, false⟩
theorem rule_87fc29f19990_8 (e : Evidence) :
    review check_87fc29f19990_8 e = .missing ↔ gap check_87fc29f19990_8 e :=
  gap_iff check_87fc29f19990_8 e
example : tests check_87fc29f19990_8 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山东省南水北调条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d93685181b
原文节选
第九条（节选）　南水北调配套工程管理范围和保护范围，由设区的市、县（市、区）人民政府组织划定；
组织实施主体
-/
def check_fc34e37477a7_9 : Rule := ⟨"南水北调配套工程管理范围和保护范围，", "设区的市、县（市、区）人民政府", .organize, "组织划定", false, false⟩
theorem rule_fc34e37477a7_9 (e : Evidence) :
    review check_fc34e37477a7_9 e = .missing ↔ gap check_fc34e37477a7_9 e :=
  gap_iff check_fc34e37477a7_9 e
example : tests check_fc34e37477a7_9 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山东省南水北调条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d93685181b
原文节选
第四十八条（节选）　南水北调工程沿线区域实行生态保护补偿机制，具体办法由省人民政府制定。
制定编制主体
-/
def check_fc34e37477a7_48 : Rule := ⟨"南水北调工程沿线区域实行生态保护补偿机制，具体办法", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_fc34e37477a7_48 (e : Evidence) :
    review check_fc34e37477a7_48 e = .missing ↔ gap check_fc34e37477a7_48 e :=
  gap_iff check_fc34e37477a7_48 e
example : tests check_fc34e37477a7_48 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山东省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b60828c3f45
原文节选
第三十六条（节选）　具体数额，由选举委员会确定。
决定审批主体
-/
def check_1e09e07284c3_36 : Rule := ⟨"具体数额，", "选举委员会", .decide, "确定", false, false⟩
theorem rule_1e09e07284c3_36 (e : Evidence) :
    review check_1e09e07284c3_36 e = .missing ↔ gap check_1e09e07284c3_36 e :=
  gap_iff check_1e09e07284c3_36 e
example : tests check_1e09e07284c3_36 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山东省台儿庄古城保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3f06604da
原文节选
第十一条（节选）　专项保护经费的使用管理办法，由枣庄市人民政府制定。
制定编制主体
-/
def check_8da92f8a6530_11 : Rule := ⟨"专项保护经费的使用管理办法，", "枣庄市人民政府", .prepare, "制定", false, false⟩
theorem rule_8da92f8a6530_11 (e : Evidence) :
    review check_8da92f8a6530_11 e = .missing ↔ gap check_8da92f8a6530_11 e :=
  gap_iff check_8da92f8a6530_11 e
example : tests check_8da92f8a6530_11 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山东省台湾同胞投资保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016854dccda00d9f
原文节选
第二十五条（节选）　台湾同胞投资者和台湾同胞投资企业中的台湾同胞职工的子女，需要就读学前教育机构的，由居住地县（市、区）人民政府教育行政部门统筹安排，
组织实施主体
-/
def check_78a160f67446_25 : Rule := ⟨"台湾同胞投资者和台湾同胞投资企业中的台湾同胞职工的子女，需要就读学前教育机构的，", "居住地县（市、区）人民政府教育行政部门", .organize, "统筹安排", false, false⟩
theorem rule_78a160f67446_25 (e : Evidence) :
    review check_78a160f67446_25 e = .missing ↔ gap check_78a160f67446_25 e :=
  gap_iff check_78a160f67446_25 e
example : tests check_78a160f67446_25 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山东省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742493219073bd
原文节选
第十九条（节选）　被征收住宅房屋的最低补偿标准由设区的市人民政府确定，
决定审批主体
-/
def check_344b89e5164a_19 : Rule := ⟨"被征收住宅房屋的最低补偿标准", "设区的市人民政府", .decide, "确定", false, false⟩
theorem rule_344b89e5164a_19 (e : Evidence) :
    review check_344b89e5164a_19 e = .missing ↔ gap check_344b89e5164a_19 e :=
  gap_iff check_344b89e5164a_19 e
example : tests check_344b89e5164a_19 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山东省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742493219073bd
原文节选
第三十六条（节选）　搬迁费、临时安置费、停产停业损失补偿费的具体标准，由设区的市人民政府制定并向社会公布。
制定编制主体
-/
def check_344b89e5164a_36 : Rule := ⟨"搬迁费、临时安置费、停产停业损失补偿费的具体标准，", "设区的市人民政府", .prepare, "制定并向社会公布", false, false⟩
theorem rule_344b89e5164a_36 (e : Evidence) :
    review check_344b89e5164a_36 e = .missing ↔ gap check_344b89e5164a_36 e :=
  gap_iff check_344b89e5164a_36 e
example : tests check_344b89e5164a_36 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山东省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742493219073bd
原文节选
第三十七条（节选）　同一征收项目的房屋征收评估工作，一般由一个房地产价格评估机构承担。
办理管理主体
-/
def check_344b89e5164a_37 : Rule := ⟨"同一征收项目的房屋征收评估工作，一般", "一个房地产价格评估机构", .administer, "承担", false, false⟩
theorem rule_344b89e5164a_37 (e : Evidence) :
    review check_344b89e5164a_37 e = .missing ↔ gap check_344b89e5164a_37 e :=
  gap_iff check_344b89e5164a_37 e
example : tests check_344b89e5164a_37 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山东省地方史志工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc10fa1adc
原文节选
第十四条（节选）　以县级以上行政区划冠名的综合地情文献由同级人民政府史志工作机构组织编纂。
组织实施主体
-/
def check_c0ce3d3cc229_14 : Rule := ⟨"以县级以上行政区划冠名的综合地情文献", "同级人民政府史志工作机构", .organize, "组织编纂", false, false⟩
theorem rule_c0ce3d3cc229_14 (e : Evidence) :
    review check_c0ce3d3cc229_14 e = .missing ↔ gap check_c0ce3d3cc229_14 e :=
  gap_iff check_c0ce3d3cc229_14 e
example : tests check_c0ce3d3cc229_14 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189f739191227b7
原文节选
第三十三条（节选）　省人民代表大会通过的地方性法规由省人民代表大会主席团发布公告予以公布。
公告发布主体
-/
def check_0a3ad8d73c99_33 : Rule := ⟨"省人民代表大会通过的地方性法规", "省人民代表大会主席团", .publish, "发布公告予以公布", false, false⟩
theorem rule_0a3ad8d73c99_33 (e : Evidence) :
    review check_0a3ad8d73c99_33 e = .missing ↔ gap check_0a3ad8d73c99_33 e :=
  gap_iff check_0a3ad8d73c99_33 e
example : tests check_0a3ad8d73c99_33 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189f739191227b7
原文节选
第五十三条（节选）　常务委员会通过的地方性法规由常务委员会发布公告予以公布。
公告发布主体
-/
def check_0a3ad8d73c99_53 : Rule := ⟨"常务委员会通过的地方性法规", "常务委员会", .publish, "发布公告予以公布", false, false⟩
theorem rule_0a3ad8d73c99_53 (e : Evidence) :
    review check_0a3ad8d73c99_53 e = .missing ↔ gap check_0a3ad8d73c99_53 e :=
  gap_iff check_0a3ad8d73c99_53 e
example : tests check_0a3ad8d73c99_53 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189f739191227b7
原文节选
第六十条（节选）　省人民代表大会常务委员会批准设区的市的地方性法规，由常务委员会工作机构提出初步审查意见，
制定编制主体
-/
def check_0a3ad8d73c99_60 : Rule := ⟨"省人民代表大会常务委员会批准设区的市的地方性法规，", "常务委员会工作机构", .prepare, "提出初步审查意见", false, false⟩
theorem rule_0a3ad8d73c99_60 (e : Evidence) :
    review check_0a3ad8d73c99_60 e = .missing ↔ gap check_0a3ad8d73c99_60 e :=
  gap_iff check_0a3ad8d73c99_60 e
example : tests check_0a3ad8d73c99_60 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189f739191227b7
原文节选
第六十九条（节选）　省人民代表大会常务委员会工作机构研究拟订地方性法规解释草案，由主任会议决定列入常务委员会会议议程。
决定审批主体
-/
def check_0a3ad8d73c99_69 : Rule := ⟨"省人民代表大会常务委员会工作机构研究拟订地方性法规解释草案，", "主任会议", .decide, "决定列入常务委员会会议议程", false, false⟩
theorem rule_0a3ad8d73c99_69 (e : Evidence) :
    review check_0a3ad8d73c99_69 e = .missing ↔ gap check_0a3ad8d73c99_69 e :=
  gap_iff check_0a3ad8d73c99_69 e
example : tests check_0a3ad8d73c99_69 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189f739191227b7
原文节选
第九十二条（节选）　设区的市的地方性法规案的提出、审议和表决程序，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》的相关规定，由本级人民代表大会规定。
制定编制主体
-/
def check_0a3ad8d73c99_92 : Rule := ⟨"设区的市的地方性法规案的提出、审议和表决程序，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》的相关规定，", "本级人民代表大会", .prepare, "规定", false, false⟩
theorem rule_0a3ad8d73c99_92 (e : Evidence) :
    review check_0a3ad8d73c99_92 e = .missing ↔ gap check_0a3ad8d73c99_92 e :=
  gap_iff check_0a3ad8d73c99_92 e
example : tests check_0a3ad8d73c99_92 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山东省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbc1f59924d2
原文节选
第十条（节选）　城市总体规划、县城总体规划由城市、县人民政府组织编制，
组织实施主体
-/
def check_7633544400d9_10 : Rule := ⟨"城市总体规划、县城总体规划", "城市、县人民政府", .organize, "组织编制", false, false⟩
theorem rule_7633544400d9_10 (e : Evidence) :
    review check_7633544400d9_10 e = .missing ↔ gap check_7633544400d9_10 e :=
  gap_iff check_7633544400d9_10 e
example : tests check_7633544400d9_10 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山东省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbc1f59924d2
原文节选
第三十九条（节选）　建设项目选址意见书的具体管理办法，由省城乡规划主管部门制定。
制定编制主体
-/
def check_7633544400d9_39 : Rule := ⟨"建设项目选址意见书的具体管理办法，", "省城乡规划主管部门", .prepare, "制定", false, false⟩
theorem rule_7633544400d9_39 (e : Evidence) :
    review check_7633544400d9_39 e = .missing ↔ gap check_7633544400d9_39 e :=
  gap_iff check_7633544400d9_39 e
example : tests check_7633544400d9_39 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山东省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbc1f59924d2
原文节选
第五十九条（节选）　乡村建设规划许可证管理办法由省城乡规划主管部门制定。
制定编制主体
-/
def check_7633544400d9_59 : Rule := ⟨"乡村建设规划许可证管理办法", "省城乡规划主管部门", .prepare, "制定", false, false⟩
theorem rule_7633544400d9_59 (e : Evidence) :
    review check_7633544400d9_59 e = .missing ↔ gap check_7633544400d9_59 e :=
  gap_iff check_7633544400d9_59 e
example : tests check_7633544400d9_59 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山东省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbc1f59924d2
原文节选
第六十一条（节选）　具体办法由省人民政府制定。
制定编制主体
-/
def check_7633544400d9_61 : Rule := ⟨"具体办法", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_7633544400d9_61 (e : Evidence) :
    review check_7633544400d9_61 e = .missing ↔ gap check_7633544400d9_61 e :=
  gap_iff check_7633544400d9_61 e
example : tests check_7633544400d9_61 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山东省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbc1f59924d2
原文节选
第七十一条（节选）　建设单位委托无城乡规划编制资质的单位和个人承担城乡规划编制业务的，由城乡规划主管部门责令改正，
责令改正主体
-/
def check_7633544400d9_71 : Rule := ⟨"建设单位委托无城乡规划编制资质的单位和个人承担城乡规划编制业务的，", "城乡规划主管部门", .orderCorrection, "责令改正", false, false⟩
theorem rule_7633544400d9_71 (e : Evidence) :
    review check_7633544400d9_71 e = .missing ↔ gap check_7633544400d9_71 e :=
  gap_iff check_7633544400d9_71 e
example : tests check_7633544400d9_71 =
    [.missing, .missing, .missing, .missing, .missing, .met, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山东省城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01eb717715792
原文节选
第二十七条（节选）　城市公共绿地、道路绿化等，由城市建设主管部门负责管理。
办理管理主体
-/
def check_64e2ab4459f9_27 : Rule := ⟨"城市公共绿地、道路绿化等，", "城市建设主管部门", .administer, "负责管理", false, false⟩
theorem rule_64e2ab4459f9_27 (e : Evidence) :
    review check_64e2ab4459f9_27 e = .missing ↔ gap check_64e2ab4459f9_27 e :=
  gap_iff check_64e2ab4459f9_27 e
example : tests check_64e2ab4459f9_27 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山东省实施《中华人民共和国产品质量法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612886e6533e67
原文节选
第七条（节选）　省级产品质量监督检查计划由省质量技术监督部门组织制订、实施；
组织实施主体
-/
def check_cc2341f87d88_7 : Rule := ⟨"省级产品质量监督检查计划", "省质量技术监督部门", .organize, "组织制订、实施", false, false⟩
theorem rule_cc2341f87d88_7 (e : Evidence) :
    review check_cc2341f87d88_7 e = .missing ↔ gap check_cc2341f87d88_7 e :=
  gap_iff check_cc2341f87d88_7 e
example : tests check_cc2341f87d88_7 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山东省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db93ceb357e2c
原文节选
第五十四条（节选）　乡镇人民政府、街道办事处及其工作人员干预依法属于村民自治范围事项的，由县（市、区）人民政府责令改正。
责令改正主体
-/
def check_6b19ac689f38_54 : Rule := ⟨"乡镇人民政府、街道办事处及其工作人员干预依法属于村民自治范围事项的，", "县（市、区）人民政府", .orderCorrection, "责令改正", false, false⟩
theorem rule_6b19ac689f38_54 (e : Evidence) :
    review check_6b19ac689f38_54 e = .missing ↔ gap check_6b19ac689f38_54 e :=
  gap_iff check_6b19ac689f38_54 e
example : tests check_6b19ac689f38_54 =
    [.missing, .missing, .missing, .missing, .missing, .met, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山东省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02529b66e0a
原文节选
第二十条（节选）　专项渔业资源品种的捕捞许可证，由省人民政府渔业行政主管部门批准发放。
决定审批主体
-/
def check_18009cbf8e22_20 : Rule := ⟨"专项渔业资源品种的捕捞许可证，", "省人民政府渔业行政主管部门", .decide, "批准发放", false, false⟩
theorem rule_18009cbf8e22_20 (e : Evidence) :
    review check_18009cbf8e22_20 e = .missing ↔ gap check_18009cbf8e22_20 e :=
  gap_iff check_18009cbf8e22_20 e
example : tests check_18009cbf8e22_20 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山东省实施《中华人民共和国煤炭法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf51c04849d6
原文节选
第十二条（节选）　煤矿建设工程项目中安全设施和条件的验收，由煤矿安全监察机构负责。
办理管理主体
-/
def check_f44f060c38a5_12 : Rule := ⟨"煤矿建设工程项目中安全设施和条件的验收，", "煤矿安全监察机构", .administer, "负责", false, false⟩
theorem rule_f44f060c38a5_12 (e : Evidence) :
    review check_f44f060c38a5_12 e = .missing ↔ gap check_f44f060c38a5_12 e :=
  gap_iff check_f44f060c38a5_12 e
example : tests check_f44f060c38a5_12 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山东省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed55b133c9e
原文节选
第十九条（节选）　其他项目，由设区的市人民政府水行政主管部门审查同意。
决定审批主体
-/
def check_765f52c60101_19 : Rule := ⟨"其他项目，", "设区的市人民政府水行政主管部门", .decide, "审查同意", false, false⟩
theorem rule_765f52c60101_19 (e : Evidence) :
    review check_765f52c60101_19 e = .missing ↔ gap check_765f52c60101_19 e :=
  gap_iff check_765f52c60101_19 e
example : tests check_765f52c60101_19 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山东省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed55b133c9e
原文节选
第三十六条（节选）　其它工程所需资金主要由设区的市、县（市、区）财政承担。
办理管理主体
-/
def check_765f52c60101_36 : Rule := ⟨"其它工程所需资金主要", "设区的市、县（市、区）财政", .administer, "承担", false, false⟩
theorem rule_765f52c60101_36 (e : Evidence) :
    review check_765f52c60101_36 e = .missing ↔ gap check_765f52c60101_36 e :=
  gap_iff check_765f52c60101_36 e
example : tests check_765f52c60101_36 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山东省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829ea786ccc
原文节选
第二十四条（节选）　本实施办法具体应用中的问题由省人民政府主管部门负责解释。
办理管理主体
-/
def check_97c81e100efc_24 : Rule := ⟨"本实施办法具体应用中的问题", "省人民政府主管部门", .administer, "负责解释", false, false⟩
theorem rule_97c81e100efc_24 (e : Evidence) :
    review check_97c81e100efc_24 e = .missing ↔ gap check_97c81e100efc_24 e :=
  gap_iff check_97c81e100efc_24 e
example : tests check_97c81e100efc_24 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山东省就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a196040db
原文节选
第四十二条（节选）　就业困难人员的认定办法由设区的市人民政府制定。
制定编制主体
-/
def check_b44000a27e24_42 : Rule := ⟨"就业困难人员的认定办法", "设区的市人民政府", .prepare, "制定", false, false⟩
theorem rule_b44000a27e24_42 (e : Evidence) :
    review check_b44000a27e24_42 e = .missing ↔ gap check_b44000a27e24_42 e :=
  gap_iff check_b44000a27e24_42 e
example : tests check_b44000a27e24_42 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山东省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174249947007093
原文节选
第二十五条（节选）　由专业经营单位负责投资建设的供水、供电、供气、供热等专业经营设施设备的设计，
办理管理主体
-/
def check_a1f0a083c243_25 : Rule := ⟨"", "专业经营单位", .administer, "负责投资建设的供水、供电、供气、供热等专业经营设施设备的设计", false, false⟩
theorem rule_a1f0a083c243_25 (e : Evidence) :
    review check_a1f0a083c243_25 e = .missing ↔ gap check_a1f0a083c243_25 e :=
  gap_iff check_a1f0a083c243_25 e
example : tests check_a1f0a083c243_25 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山东省建设工程抗震设防条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df8fe02c22d02
原文节选
第九条（节选）　建设工程抗震设防要求由县级以上人民政府地震工作主管部门确定。
决定审批主体
-/
def check_6d8e39b17234_9 : Rule := ⟨"建设工程抗震设防要求", "县级以上人民政府地震工作主管部门", .decide, "确定", false, false⟩
theorem rule_6d8e39b17234_9 (e : Evidence) :
    review check_6d8e39b17234_9 e = .missing ↔ gap check_6d8e39b17234_9 e :=
  gap_iff check_6d8e39b17234_9 e
example : tests check_6d8e39b17234_9 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山东省开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019512e163a062b8
原文节选
第二条（节选）　化工园区由省人民政府及其相关部门制定具体管理办法。
制定编制主体
-/
def check_18d6218f977b_2 : Rule := ⟨"化工园区", "省人民政府及其相关部门", .prepare, "制定具体管理办法", false, false⟩
theorem rule_18d6218f977b_2 (e : Evidence) :
    review check_18d6218f977b_2 e = .missing ↔ gap check_18d6218f977b_2 e :=
  gap_iff check_18d6218f977b_2 e
example : tests check_18d6218f977b_2 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山东省技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830cad67459
原文节选
第七条（节选）　技术贸易机构占有、使用国有资产的，按照规定由国有资产管理部门办理产权登记。
办理管理主体
-/
def check_65ecae6791f3_7 : Rule := ⟨"技术贸易机构占有、使用国有资产的，按照规定", "国有资产管理部门", .administer, "办理产权登记", false, false⟩
theorem rule_65ecae6791f3_7 (e : Evidence) :
    review check_65ecae6791f3_7 e = .missing ↔ gap check_65ecae6791f3_7 e :=
  gap_iff check_65ecae6791f3_7 e
example : tests check_65ecae6791f3_7 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山东省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0420ecf74f0
原文节选
第十五条（节选）　对督导中发现的问题，由教育督导机构向被督导单位提出整改意见。
制定编制主体
-/
def check_f565d27448f3_15 : Rule := ⟨"对督导中发现的问题，", "教育督导机构向被督导单位", .prepare, "提出整改意见", false, false⟩
theorem rule_f565d27448f3_15 (e : Evidence) :
    review check_f565d27448f3_15 e = .missing ↔ gap check_f565d27448f3_15 e :=
  gap_iff check_f565d27448f3_15 e
example : tests check_f565d27448f3_15 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山东省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fdf98b133c3
原文节选
第二十条（节选）　改造、迁移、拆除费用由文物保护单位所在地县级以上人民政府承担；
办理管理主体
-/
def check_bf4fbe9dcf81_20 : Rule := ⟨"改造、迁移、拆除费用", "文物保护单位所在地县级以上人民政府", .administer, "承担", false, false⟩
theorem rule_bf4fbe9dcf81_20 (e : Evidence) :
    review check_bf4fbe9dcf81_20 e = .missing ↔ gap check_bf4fbe9dcf81_20 e :=
  gap_iff check_bf4fbe9dcf81_20 e
example : tests check_bf4fbe9dcf81_20 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山东省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fdf98b133c3
原文节选
第二十八条（节选）　考古调查、勘探发现文物的，由属地县级以上人民政府组织实施原址保护，
组织实施主体
-/
def check_bf4fbe9dcf81_28 : Rule := ⟨"考古调查、勘探发现文物的，", "属地县级以上人民政府", .organize, "组织实施原址保护", false, false⟩
theorem rule_bf4fbe9dcf81_28 (e : Evidence) :
    review check_bf4fbe9dcf81_28 e = .missing ↔ gap check_bf4fbe9dcf81_28 e :=
  gap_iff check_bf4fbe9dcf81_28 e
example : tests check_bf4fbe9dcf81_28 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山东省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128364e5e7626
原文节选
第六十八条（节选）　县级以上人民政府未建立旅游投诉统一受理转办机制，以及未建立健全旅游联合执法、综合执法机制的，由上一级人民政府责令改正。
责令改正主体
-/
def check_09bd5585ebde_68 : Rule := ⟨"县级以上人民政府未建立旅游投诉统一受理转办机制，以及未建立健全旅游联合执法、综合执法机制的，", "上一级人民政府", .orderCorrection, "责令改正", false, false⟩
theorem rule_09bd5585ebde_68 (e : Evidence) :
    review check_09bd5585ebde_68 e = .missing ↔ gap check_09bd5585ebde_68 e :=
  gap_iff check_09bd5585ebde_68 e
example : tests check_09bd5585ebde_68 =
    [.missing, .missing, .missing, .missing, .missing, .met, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山东省气象设施和气象探测环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6dec507b2
原文节选
第十八条（节选）　需要迁移其他气象台站的，由省气象主管机构审批，
决定审批主体
-/
def check_ccd185ade6df_18 : Rule := ⟨"需要迁移其他气象台站的，", "省气象主管机构", .decide, "审批", false, false⟩
theorem rule_ccd185ade6df_18 (e : Evidence) :
    review check_ccd185ade6df_18 e = .missing ↔ gap check_ccd185ade6df_18 e :=
  gap_iff check_ccd185ade6df_18 e
example : tests check_ccd185ade6df_18 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山东省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018df8e6795c49a8
原文节选
第三十五条（节选）　水土保持补偿费专项用于水土流失预防和治理，由水行政主管部门负责组织实施。
办理管理主体
-/
def check_30cb59a90895_35 : Rule := ⟨"水土保持补偿费专项用于水土流失预防和治理，", "水行政主管部门", .administer, "负责组织实施", false, false⟩
theorem rule_30cb59a90895_35 (e : Evidence) :
    review check_30cb59a90895_35 e = .missing ↔ gap check_30cb59a90895_35 e :=
  gap_iff check_30cb59a90895_35 e
example : tests check_30cb59a90895_35 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山东省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed64f703ca7
原文节选
第三十九条（节选）　船员培训由具备相应培训资质的机构负责。
办理管理主体
-/
def check_be691cf34257_39 : Rule := ⟨"船员培训", "具备相应培训资质的机构", .administer, "负责", false, false⟩
theorem rule_be691cf34257_39 (e : Evidence) :
    review check_be691cf34257_39 e = .missing ↔ gap check_be691cf34257_39 e :=
  gap_iff check_be691cf34257_39 e
example : tests check_be691cf34257_39 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山东省法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128350d227513
原文节选
第十二条（节选）　申请人向两个以上法律援助机构提出法律援助申请的，由最初收到申请的法律援助机构受理。
办理管理主体
-/
def check_5df19917c446_12 : Rule := ⟨"申请人向两个以上法律援助机构提出法律援助申请的，", "最初收到申请的法律援助机构", .administer, "受理", false, false⟩
theorem rule_5df19917c446_12 (e : Evidence) :
    review check_5df19917c446_12 e = .missing ↔ gap check_5df19917c446_12 e :=
  gap_iff check_5df19917c446_12 e
example : tests check_5df19917c446_12 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山东省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101702d5f474f483a
原文节选
第十一条（节选）　经批准迁建永久性测量标志的，迁建费用由工程建设单位承担。
办理管理主体
-/
def check_c01ec17fe3ce_11 : Rule := ⟨"经批准迁建永久性测量标志的，迁建费用", "工程建设单位", .administer, "承担", false, false⟩
theorem rule_c01ec17fe3ce_11 (e : Evidence) :
    review check_c01ec17fe3ce_11 e = .missing ↔ gap check_c01ec17fe3ce_11 e :=
  gap_iff check_c01ec17fe3ce_11 e
example : tests check_c01ec17fe3ce_11 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山东省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848916e079e
原文节选
第十七条（节选）　跨行政区域的项目用海，由共同的上一级人民政府审批。
决定审批主体
-/
def check_26f07fd0c6c7_17 : Rule := ⟨"跨行政区域的项目用海，", "共同的上一级人民政府", .decide, "审批", false, false⟩
theorem rule_26f07fd0c6c7_17 (e : Evidence) :
    review check_26f07fd0c6c7_17 e = .missing ↔ gap check_26f07fd0c6c7_17 e :=
  gap_iff check_26f07fd0c6c7_17 e
example : tests check_26f07fd0c6c7_17 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山东省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b354cc2ce0838
原文节选
第五十八条（节选）　单位专职消防队、志愿消防队参加扑救外单位火灾所损耗的燃料、灭火剂和器材、装备等，由火灾发生地设区的市、县（市、区）人民政府给予补偿。
办理管理主体
-/
def check_ca9dd422bfcd_58 : Rule := ⟨"单位专职消防队、志愿消防队参加扑救外单位火灾所损耗的燃料、灭火剂和器材、装备等，", "火灾发生地设区的市、县（市、区）人民政府", .administer, "给予补偿", false, false⟩
theorem rule_ca9dd422bfcd_58 (e : Evidence) :
    review check_ca9dd422bfcd_58 e = .missing ↔ gap check_ca9dd422bfcd_58 e :=
  gap_iff check_ca9dd422bfcd_58 e
example : tests check_ca9dd422bfcd_58 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山东省种子条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a2a0ed82f00ae
原文节选
第二十九条（节选）　从事种子进出口业务的种子生产经营许可证，由省人民政府农业农村、林业主管部门审核，
决定审批主体
-/
def check_d9e5e12fe0d8_29 : Rule := ⟨"从事种子进出口业务的种子生产经营许可证，", "省人民政府农业农村、林业主管部门", .decide, "审核", false, false⟩
theorem rule_d9e5e12fe0d8_29 (e : Evidence) :
    review check_d9e5e12fe0d8_29 e = .missing ↔ gap check_d9e5e12fe0d8_29 e :=
  gap_iff check_d9e5e12fe0d8_29 e
example : tests check_d9e5e12fe0d8_29 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山东省突发事件应急保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b8060a913c7e
原文节选
第五十五条（节选）　非本地户籍人口因突发事件造成基本生活困难的，由突发事件发生地县（市、区）人民政府民政部门和乡镇人民政府、街道办事处实施临时救助。
组织实施主体
-/
def check_b3e14f148fa0_55 : Rule := ⟨"非本地户籍人口因突发事件造成基本生活困难的，", "突发事件发生地县（市、区）人民政府民政部门和乡镇人民政府、街道办事处", .organize, "实施临时救助", false, false⟩
theorem rule_b3e14f148fa0_55 (e : Evidence) :
    review check_b3e14f148fa0_55 e = .missing ↔ gap check_b3e14f148fa0_55 e :=
  gap_iff check_b3e14f148fa0_55 e
example : tests check_b3e14f148fa0_55 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山东省统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf592ff24d07
原文节选
第十三条（节选）　利用统计调查损害社会公共利益或进行欺诈活动的，由县级以上人民政府统计机构责令改正，
责令改正主体
-/
def check_4a8782d81a4a_13 : Rule := ⟨"利用统计调查损害社会公共利益或进行欺诈活动的，", "县级以上人民政府统计机构", .orderCorrection, "责令改正", false, false⟩
theorem rule_4a8782d81a4a_13 (e : Evidence) :
    review check_4a8782d81a4a_13 e = .missing ↔ gap check_4a8782d81a4a_13 e :=
  gap_iff check_4a8782d81a4a_13 e
example : tests check_4a8782d81a4a_13 =
    [.missing, .missing, .missing, .missing, .missing, .met, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山东省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289340b949d9
原文节选
第三十一条（节选）　逐步建立和完善具有本省户籍的八十周岁以上老年人高龄津贴制度，具体办法由省人民政府制定。
制定编制主体
-/
def check_e3e16226b9ab_31 : Rule := ⟨"逐步建立和完善具有本省户籍的八十周岁以上老年人高龄津贴制度，具体办法", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_e3e16226b9ab_31 (e : Evidence) :
    review check_e3e16226b9ab_31 e = .missing ↔ gap check_e3e16226b9ab_31 e :=
  gap_iff check_e3e16226b9ab_31 e
example : tests check_e3e16226b9ab_31 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山东省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289340b949d9
原文节选
第六十条（节选）　不按照规定履行优待老年人义务的，由有关主管部门责令改正。
责令改正主体
-/
def check_e3e16226b9ab_60 : Rule := ⟨"不按照规定履行优待老年人义务的，", "有关主管部门", .orderCorrection, "责令改正", false, false⟩
theorem rule_e3e16226b9ab_60 (e : Evidence) :
    review check_e3e16226b9ab_60 e = .missing ↔ gap check_e3e16226b9ab_60 e :=
  gap_iff check_e3e16226b9ab_60 e
example : tests check_e3e16226b9ab_60 =
    [.missing, .missing, .missing, .missing, .missing, .met, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山东省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df8185d890658
原文节选
第十三条（节选）　高等职业学校教育是培养高水平技术技能人才的主要途径，由专科、本科及以上教育层次的高等职业学校和普通高等学校实施。
组织实施主体
-/
def check_e10d17b81038_13 : Rule := ⟨"高等职业学校教育是培养高水平技术技能人才的主要途径，", "专科、本科及以上教育层次的高等职业学校和普通高等学校", .organize, "实施", false, false⟩
theorem rule_e10d17b81038_13 (e : Evidence) :
    review check_e10d17b81038_13 e = .missing ↔ gap check_e10d17b81038_13 e :=
  gap_iff check_e10d17b81038_13 e
example : tests check_e10d17b81038_13 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山东省职业病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128895a724039
原文节选
第二十二条（节选）　从事职业性健康检查的机构由省级以上卫生行政部门实施资格认证。
组织实施主体
-/
def check_35c975c35eb8_22 : Rule := ⟨"从事职业性健康检查的机构", "省级以上卫生行政部门", .organize, "实施资格认证", false, false⟩
theorem rule_35c975c35eb8_22 (e : Evidence) :
    review check_35c975c35eb8_22 e = .missing ↔ gap check_35c975c35eb8_22 e :=
  gap_iff check_35c975c35eb8_22 e
example : tests check_35c975c35eb8_22 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山东省职业病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128895a724039
原文节选
第二十九条（节选）　在新单位发现患有职业病的，由新单位负责工伤保险的处理。
办理管理主体
-/
def check_35c975c35eb8_29 : Rule := ⟨"在新单位发现患有职业病的，", "新单位", .administer, "负责工伤保险的处理", false, false⟩
theorem rule_35c975c35eb8_29 (e : Evidence) :
    review check_35c975c35eb8_29 e = .missing ↔ gap check_35c975c35eb8_29 e :=
  gap_iff check_35c975c35eb8_29 e
example : tests check_35c975c35eb8_29 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山东省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018df91634095415
原文节选
第六条（节选）　制定和调整行政事业性收费标准，由省人民政府有关部门提出具体方案，
制定编制主体
-/
def check_31db93e940da_6 : Rule := ⟨"制定和调整行政事业性收费标准，", "省人民政府有关部门", .prepare, "提出具体方案", false, false⟩
theorem rule_31db93e940da_6 (e : Evidence) :
    review check_31db93e940da_6 e = .missing ↔ gap check_31db93e940da_6 e :=
  gap_iff check_31db93e940da_6 e
example : tests check_31db93e940da_6 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山东省资源综合利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287238c93042
原文节选
第二十三条（节选）　筑路、筑港、筑坝施工地点与粉煤灰、煤矸石、赤泥等堆存处的距离，由设区的市人民政府规定。
制定编制主体
-/
def check_6f95209abc2d_23 : Rule := ⟨"筑路、筑港、筑坝施工地点与粉煤灰、煤矸石、赤泥等堆存处的距离，", "设区的市人民政府", .prepare, "规定", false, false⟩
theorem rule_6f95209abc2d_23 (e : Evidence) :
    review check_6f95209abc2d_23 e = .missing ↔ gap check_6f95209abc2d_23 e :=
  gap_iff check_6f95209abc2d_23 e
example : tests check_6f95209abc2d_23 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山东省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b67d6043faa
原文节选
第三十八条（节选）　涵洞框架、铁路地界内的线路边坡挡土墙，由铁路运输企业负责管理、维护；
办理管理主体
-/
def check_643007594580_38 : Rule := ⟨"涵洞框架、铁路地界内的线路边坡挡土墙，", "铁路运输企业", .administer, "负责管理、维护", false, false⟩
theorem rule_643007594580_38 (e : Evidence) :
    review check_643007594580_38 e = .missing ↔ gap check_643007594580_38 e :=
  gap_iff check_643007594580_38 e
example : tests check_643007594580_38 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山东省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b67d6043faa
原文节选
第三十九条（节选）　铁路沿线的地质灾害风险隐患，属于铁路用地范围以内的，由铁路运输企业负责整治；
办理管理主体
-/
def check_643007594580_39 : Rule := ⟨"铁路沿线的地质灾害风险隐患，属于铁路用地范围以内的，", "铁路运输企业", .administer, "负责整治", false, false⟩
theorem rule_643007594580_39 (e : Evidence) :
    review check_643007594580_39 e = .missing ↔ gap check_643007594580_39 e :=
  gap_iff check_643007594580_39 e
example : tests check_643007594580_39 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山东省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128422c6101af
原文节选
第五条（节选）　县级以上人民政府抗震救灾指挥机构负责统一领导、指挥和协调本行政区域的抗震救灾工作，其日常工作由本级人民政府地震工作主管部门承担。
办理管理主体
-/
def check_b9015641e74c_5 : Rule := ⟨"县级以上人民政府抗震救灾指挥机构负责统一领导、指挥和协调本行政区域的抗震救灾工作，其日常工作", "本级人民政府地震工作主管部门", .administer, "承担", false, false⟩
theorem rule_b9015641e74c_5 (e : Evidence) :
    review check_b9015641e74c_5 e = .missing ↔ gap check_b9015641e74c_5 e :=
  gap_iff check_b9015641e74c_5 e
example : tests check_b9015641e74c_5 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山东省青岛西海岸新区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f0226bc0
原文节选
第十一条（节选）　经济功能区实行法定机构管理模式的，由西海岸新区管理委员会提出方案，
制定编制主体
-/
def check_6408202c07ad_11 : Rule := ⟨"经济功能区实行法定机构管理模式的，", "西海岸新区管理委员会", .prepare, "提出方案", false, false⟩
theorem rule_6408202c07ad_11 (e : Evidence) :
    review check_6408202c07ad_11 e = .missing ↔ gap check_6408202c07ad_11 e :=
  gap_iff check_6408202c07ad_11 e
example : tests check_6408202c07ad_11 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《泰山风景名胜区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b84db3e03d3e
原文节选
第十五条（节选）　泰山风景名胜资源实行有偿使用，具体办法由省人民政府制定。
制定编制主体
-/
def check_d05e811d8f05_15 : Rule := ⟨"泰山风景名胜资源实行有偿使用，具体办法", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_d05e811d8f05_15 (e : Evidence) :
    review check_d05e811d8f05_15 e = .missing ↔ gap check_d05e811d8f05_15 e :=
  gap_iff check_d05e811d8f05_15 e
example : tests check_d05e811d8f05_15 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
