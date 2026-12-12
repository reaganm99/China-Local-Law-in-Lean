import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《平潭综合实验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd92083e96
原文节选
第四十六条（节选）　实验区设立台湾青年创业基地，形成集聚示范效应的，由省级财政给予奖励。
办理管理主体
-/
def check_f566009be44a_46 : Rule := ⟨"实验区设立台湾青年创业基地，形成集聚示范效应的，", "省级财政", .administer, "给予奖励", false, false⟩
theorem rule_f566009be44a_46 (e : Evidence) :
    review check_f566009be44a_46 e = .missing ↔ gap check_f566009be44a_46 e :=
  gap_iff check_f566009be44a_46 e
example : tests check_f566009be44a_46 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《福建省事业单位人事争议处理规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a9fa457730aa4
原文节选
第十一条（节选）　人事争议仲裁规则、仲裁员守则由省人事争议仲裁委员会制订，
制定编制主体
-/
def check_5182caef76ce_11 : Rule := ⟨"人事争议仲裁规则、仲裁员守则", "省人事争议仲裁委员会", .prepare, "制订", false, false⟩
theorem rule_5182caef76ce_11 (e : Evidence) :
    review check_5182caef76ce_11 e = .missing ↔ gap check_5182caef76ce_11 e :=
  gap_iff check_5182caef76ce_11 e
example : tests check_5182caef76ce_11 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《福建省交通建设工程质量安全条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ec4235410f6
原文节选
第五十四条（节选）　具体办法由省人民政府规定。
制定编制主体
-/
def check_88fe87251209_54 : Rule := ⟨"具体办法", "省人民政府", .prepare, "规定", false, false⟩
theorem rule_88fe87251209_54 (e : Evidence) :
    review check_88fe87251209_54 e = .missing ↔ gap check_88fe87251209_54 e :=
  gap_iff check_88fe87251209_54 e
example : tests check_88fe87251209_54 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《福建省人民代表大会代表建议、批评和意见办理工作规定》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019665a338f06ddb
原文节选
第十五条（节选）　代表在闭会期间提出的建议、批评和意见，由省人大常委会代表工作机构受理。
办理管理主体
-/
def check_99fcf72dac5d_15 : Rule := ⟨"代表在闭会期间提出的建议、批评和意见，", "省人大常委会代表工作机构", .administer, "受理", false, false⟩
theorem rule_99fcf72dac5d_15 (e : Evidence) :
    review check_99fcf72dac5d_15 e = .missing ↔ gap check_99fcf72dac5d_15 e :=
  gap_iff check_99fcf72dac5d_15 e
example : tests check_99fcf72dac5d_15 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《福建省人民代表大会常务委员会主任会议议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280469224607
原文节选
第十一条（节选）　主任会议决定的事项，由常务委员会办事机构、工作机构办理；
办理管理主体
-/
def check_08620a7be872_11 : Rule := ⟨"主任会议决定的事项，", "常务委员会办事机构、工作机构", .administer, "办理", false, false⟩
theorem rule_08620a7be872_11 (e : Evidence) :
    review check_08620a7be872_11 e = .missing ↔ gap check_08620a7be872_11 e :=
  gap_iff check_08620a7be872_11 e
example : tests check_08620a7be872_11 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《福建省人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804628737a18ca
原文节选
第四条（节选）　省人大常委会任免事项的具体工作，由省人大常委会人事代表工作机构负责。
办理管理主体
-/
def check_810702b3ed5d_4 : Rule := ⟨"省人大常委会任免事项的具体工作，", "省人大常委会人事代表工作机构", .administer, "负责", false, false⟩
theorem rule_810702b3ed5d_4 (e : Evidence) :
    review check_810702b3ed5d_4 e = .missing ↔ gap check_810702b3ed5d_4 e :=
  gap_iff check_810702b3ed5d_4 e
example : tests check_810702b3ed5d_4 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《福建省人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804628737a18ca
原文节选
第十四条（节选）　任免案由主任会议决定提请省人大常委会会议审议。
决定审批主体
-/
def check_810702b3ed5d_14 : Rule := ⟨"任免案", "主任会议", .decide, "决定提请省人大常委会会议审议", false, false⟩
theorem rule_810702b3ed5d_14 (e : Evidence) :
    review check_810702b3ed5d_14 e = .missing ↔ gap check_810702b3ed5d_14 e :=
  gap_iff check_810702b3ed5d_14 e
example : tests check_810702b3ed5d_14 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《福建省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80188dcfcb1ee56e9
原文节选
第九条（节选）　会议日程由主任会议决定。
决定审批主体
-/
def check_4a0f2003a56d_9 : Rule := ⟨"会议日程", "主任会议", .decide, "决定", false, false⟩
theorem rule_4a0f2003a56d_9 (e : Evidence) :
    review check_4a0f2003a56d_9 e = .missing ↔ gap check_4a0f2003a56d_9 e :=
  gap_iff check_4a0f2003a56d_9 e
example : tests check_4a0f2003a56d_9 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《福建省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ef713b6d219a5
原文节选
第三条（节选）　省人民代表大会会议每年至少举行一次，于第一季度召开，会议召开的日期、地点由省人民代表大会常务委员会决定并予以公布。
决定审批主体
-/
def check_5c39907991c8_3 : Rule := ⟨"省人民代表大会会议每年至少举行一次，于第一季度召开，会议召开的日期、地点", "省人民代表大会常务委员会", .decide, "决定并予以公布", false, false⟩
theorem rule_5c39907991c8_3 (e : Evidence) :
    review check_5c39907991c8_3 e = .missing ↔ gap check_5c39907991c8_3 e :=
  gap_iff check_5c39907991c8_3 e
example : tests check_5c39907991c8_3 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《福建省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ef713b6d219a5
原文节选
第六十六条（节选）　省人民代表大会通过的地方性法规，由主席团发布省人民代表大会公告予以公布。
公告发布主体
-/
def check_5c39907991c8_66 : Rule := ⟨"省人民代表大会通过的地方性法规，", "主席团发布省人民代表大会", .publish, "公告予以公布", false, false⟩
theorem rule_5c39907991c8_66 (e : Evidence) :
    review check_5c39907991c8_66 e = .missing ↔ gap check_5c39907991c8_66 e :=
  gap_iff check_5c39907991c8_66 e
example : tests check_5c39907991c8_66 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《福建省价格管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc01233cf5
原文节选
第十三条（节选）　具体听证办法由省价格主管部门另行制定。
制定编制主体
-/
def check_888be99381b8_13 : Rule := ⟨"具体听证办法", "省价格主管部门", .prepare, "制定", false, true⟩
theorem rule_888be99381b8_13 (e : Evidence) :
    review check_888be99381b8_13 e = .missing ↔ gap check_888be99381b8_13 e :=
  gap_iff check_888be99381b8_13 e
example : tests check_888be99381b8_13 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《福建省价格管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc01233cf5
原文节选
第十四条（节选）　基金的使用应在价格、成本调查和测算的基础上由有关部门提出意见报同级政府批准。
制定编制主体
-/
def check_888be99381b8_14 : Rule := ⟨"基金的使用应在价格、成本调查和测算的基础上", "有关部门", .prepare, "提出意见报同级政府批准", false, false⟩
theorem rule_888be99381b8_14 (e : Evidence) :
    review check_888be99381b8_14 e = .missing ↔ gap check_888be99381b8_14 e :=
  gap_iff check_888be99381b8_14 e
example : tests check_888be99381b8_14 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《福建省企业职工合法权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286280f8218d
原文节选
第二十条（节选）　计提标准由省人民政府另行规定。
制定编制主体
-/
def check_f623fb229e98_20 : Rule := ⟨"计提标准", "省人民政府", .prepare, "规定", false, true⟩
theorem rule_f623fb229e98_20 (e : Evidence) :
    review check_f623fb229e98_20 e = .missing ↔ gap check_f623fb229e98_20 e :=
  gap_iff check_f623fb229e98_20 e
example : tests check_f623fb229e98_20 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《福建省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf59e3174d63
原文节选
第十九条（节选）　具体办法由省人民政府另行制定。
制定编制主体
-/
def check_26a4d8af53d9_19 : Rule := ⟨"具体办法", "省人民政府", .prepare, "制定", false, true⟩
theorem rule_26a4d8af53d9_19 (e : Evidence) :
    review check_26a4d8af53d9_19 e = .missing ↔ gap check_26a4d8af53d9_19 e :=
  gap_iff check_26a4d8af53d9_19 e
example : tests check_26a4d8af53d9_19 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《福建省促进首台（套）技术装备推广应用条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f08aa998963b6
原文节选
第四条（节选）　具体评定工作由省人民政府工业和信息化部门负责。
办理管理主体
-/
def check_adacbab48a8b_4 : Rule := ⟨"具体评定工作", "省人民政府工业和信息化部门", .administer, "负责", false, false⟩
theorem rule_adacbab48a8b_4 (e : Evidence) :
    review check_adacbab48a8b_4 e = .missing ↔ gap check_adacbab48a8b_4 e :=
  gap_iff check_adacbab48a8b_4 e
example : tests check_adacbab48a8b_4 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《福建省保护华侨投资权益若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286422002315
原文节选
第三条（节选）　华侨投资者的主体资格，由投资所在地的县（市、区）以上人民政府的侨务行政主管部门确认。
决定审批主体
-/
def check_00e72ec6a4c3_3 : Rule := ⟨"华侨投资者的主体资格，", "投资所在地的县（市、区）以上人民政府的侨务行政主管部门", .decide, "确认", false, false⟩
theorem rule_00e72ec6a4c3_3 (e : Evidence) :
    review check_00e72ec6a4c3_3 e = .missing ↔ gap check_00e72ec6a4c3_3 e :=
  gap_iff check_00e72ec6a4c3_3 e
example : tests check_00e72ec6a4c3_3 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《福建省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f544a33571
原文节选
第三十一条（节选）　农民专业合作社示范社兴办加工、储存企业等所需的非农建设用地，由县级以上地方人民政府国土资源部门统筹安排用地计划，
组织实施主体
-/
def check_a8884e08eb54_31 : Rule := ⟨"农民专业合作社示范社兴办加工、储存企业等所需的非农建设用地，", "县级以上地方人民政府国土资源部门", .organize, "统筹安排用地计划", false, false⟩
theorem rule_a8884e08eb54_31 (e : Evidence) :
    review check_a8884e08eb54_31 e = .missing ↔ gap check_a8884e08eb54_31 e :=
  gap_iff check_a8884e08eb54_31 e
example : tests check_a8884e08eb54_31 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《福建省农民负担监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe971d3fc4
原文节选
第十九条（节选）　审计村提留的收取和使用，由乡级以上农民负担监督管理部门负责。
办理管理主体
-/
def check_0e82387f850e_19 : Rule := ⟨"审计村提留的收取和使用，", "乡级以上农民负担监督管理部门", .administer, "负责", false, false⟩
theorem rule_0e82387f850e_19 (e : Evidence) :
    review check_0e82387f850e_19 e = .missing ↔ gap check_0e82387f850e_19 e :=
  gap_iff check_0e82387f850e_19 e
example : tests check_0e82387f850e_19 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《福建省初级卫生保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff3e3a407b
原文节选
第五条（节选）　初级卫生保健工作的考核实行自评、复核审评制度，由省人民政府卫生行政部门负责组织实施。
办理管理主体
-/
def check_476a402fd75c_5 : Rule := ⟨"初级卫生保健工作的考核实行自评、复核审评制度，", "省人民政府卫生行政部门", .administer, "负责组织实施", false, false⟩
theorem rule_476a402fd75c_5 (e : Evidence) :
    review check_476a402fd75c_5 e = .missing ↔ gap check_476a402fd75c_5 e :=
  gap_iff check_476a402fd75c_5 e
example : tests check_476a402fd75c_5 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《福建省华侨历史文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db43932325326
原文节选
第十条（节选）　认定工作由设区的市人民政府侨务主管部门牵头组织开展。
组织实施主体
-/
def check_b7c73e090ffa_10 : Rule := ⟨"认定工作", "设区的市人民政府侨务主管部门", .organize, "牵头组织开展", false, false⟩
theorem rule_b7c73e090ffa_10 (e : Evidence) :
    review check_b7c73e090ffa_10 e = .missing ↔ gap check_b7c73e090ffa_10 e :=
  gap_iff check_b7c73e090ffa_10 e
example : tests check_b7c73e090ffa_10 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《福建省华侨捐赠兴办公益事业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287420b2320b
原文节选
第九条（节选）　表彰办法由省人民政府制定。
制定编制主体
-/
def check_6549541c9c36_9 : Rule := ⟨"表彰办法", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_6549541c9c36_9 (e : Evidence) :
    review check_6549541c9c36_9 e = .missing ↔ gap check_6549541c9c36_9 e :=
  gap_iff check_6549541c9c36_9 e
example : tests check_6549541c9c36_9 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《福建省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ced0e4d67
原文节选
第二条（节选）　华侨身份需要确认的，由县级以上地方人民政府侨务主管部门办理。
办理管理主体
-/
def check_adcfa1acd905_2 : Rule := ⟨"华侨身份需要确认的，", "县级以上地方人民政府侨务主管部门", .administer, "办理", false, false⟩
theorem rule_adcfa1acd905_2 (e : Evidence) :
    review check_adcfa1acd905_2 e = .missing ↔ gap check_adcfa1acd905_2 e :=
  gap_iff check_adcfa1acd905_2 e
example : tests check_adcfa1acd905_2 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《福建省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ced0e4d67
原文节选
第十三条（节选）　华侨亲属要求将华侨的遗体（骸骨、骨灰）从境外运入本省的，由民政、海关等有关部门受理，
办理管理主体
-/
def check_adcfa1acd905_13 : Rule := ⟨"华侨亲属要求将华侨的遗体（骸骨、骨灰）从境外运入本省的，", "民政、海关等有关部门", .administer, "受理", false, false⟩
theorem rule_adcfa1acd905_13 (e : Evidence) :
    review check_adcfa1acd905_13 e = .missing ↔ gap check_adcfa1acd905_13 e :=
  gap_iff check_adcfa1acd905_13 e
example : tests check_adcfa1acd905_13 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《福建省县、乡两级人民代表大会代表直接选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ee4463b1212
原文节选
第十二条（节选）　县、乡两级选举工作的有关事宜，由县级人民代表大会常务委员会、乡镇人民代表大会主席团办理。
办理管理主体
-/
def check_27c48bbf3fdd_12 : Rule := ⟨"县、乡两级选举工作的有关事宜，", "县级人民代表大会常务委员会、乡镇人民代表大会主席团", .administer, "办理", false, false⟩
theorem rule_27c48bbf3fdd_12 (e : Evidence) :
    review check_27c48bbf3fdd_12 e = .missing ↔ gap check_27c48bbf3fdd_12 e :=
  gap_iff check_27c48bbf3fdd_12 e
example : tests check_27c48bbf3fdd_12 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《福建省县、乡两级人民代表大会代表直接选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ee4463b1212
原文节选
第十四条（节选）　县级人民代表大会代表的具体名额，由省人民代表大会常务委员会依法确定，
决定审批主体
-/
def check_27c48bbf3fdd_14 : Rule := ⟨"县级人民代表大会代表的具体名额，", "省人民代表大会常务委员会", .decide, "确定", true, false⟩
theorem rule_27c48bbf3fdd_14 (e : Evidence) :
    review check_27c48bbf3fdd_14 e = .missing ↔ gap check_27c48bbf3fdd_14 e :=
  gap_iff check_27c48bbf3fdd_14 e
example : tests check_27c48bbf3fdd_14 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .pending, .met, .outside, .pending, .pending] := by rfl

/- 《福建省县、乡两级人民代表大会代表直接选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ee4463b1212
原文节选
第十八条（节选）　驻军应选县级人民代表大会代表的名额，由驻地县级选举委员会报本级人民代表大会常务委员会决定。
决定审批主体
-/
def check_27c48bbf3fdd_18 : Rule := ⟨"驻军应选县级人民代表大会代表的名额，", "驻地县级选举委员会报本级人民代表大会常务委员会", .decide, "决定", false, false⟩
theorem rule_27c48bbf3fdd_18 (e : Evidence) :
    review check_27c48bbf3fdd_18 e = .missing ↔ gap check_27c48bbf3fdd_18 e :=
  gap_iff check_27c48bbf3fdd_18 e
example : tests check_27c48bbf3fdd_18 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《福建省反间谍工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c547b132a539e
原文节选
第六条（节选）　协调机制日常工作由国家安全机关负责。
办理管理主体
-/
def check_d97fede34703_6 : Rule := ⟨"协调机制日常工作", "国家安全机关", .administer, "负责", false, false⟩
theorem rule_d97fede34703_6 (e : Evidence) :
    review check_d97fede34703_6 e = .missing ↔ gap check_d97fede34703_6 e :=
  gap_iff check_d97fede34703_6 e
example : tests check_d97fede34703_6 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《福建省台湾船舶停泊点管理办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa8313016545f89fc202cf
原文节选
第十八条（节选）　本办法所称停泊点和避风点，由省人民政府公布。
公告发布主体
-/
def check_bc1610477d42_18 : Rule := ⟨"本办法所称停泊点和避风点，", "省人民政府", .publish, "公布", false, false⟩
theorem rule_bc1610477d42_18 (e : Evidence) :
    review check_bc1610477d42_18 e = .missing ↔ gap check_bc1610477d42_18 e :=
  gap_iff check_bc1610477d42_18 e
example : tests check_bc1610477d42_18 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《福建省台湾船舶停泊点管理办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa8313016545f89fc202cf
原文节选
第十九条（节选）　本办法由省人民政府台湾事务办公室负责应用解释。
办理管理主体
-/
def check_bc1610477d42_19 : Rule := ⟨"本办法", "省人民政府台湾事务办公室", .administer, "负责应用解释", false, false⟩
theorem rule_bc1610477d42_19 (e : Evidence) :
    review check_bc1610477d42_19 e = .missing ↔ gap check_bc1610477d42_19 e :=
  gap_iff check_bc1610477d42_19 e
example : tests check_bc1610477d42_19 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《福建省国家工作人员宪法宣誓办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a016434e299f1749f
原文节选
第八条（节选）　地方各级人民政府、监察委员会、人民法院、人民检察院任命的国家工作人员，由任命机关组织进行宪法宣誓。
组织实施主体
-/
def check_9dceb38df6b9_8 : Rule := ⟨"地方各级人民政府、监察委员会、人民法院、人民检察院任命的国家工作人员，", "任命机关", .organize, "组织进行宪法宣誓", false, false⟩
theorem rule_9dceb38df6b9_8 (e : Evidence) :
    review check_9dceb38df6b9_8 e = .missing ↔ gap check_9dceb38df6b9_8 e :=
  gap_iff check_9dceb38df6b9_8 e
example : tests check_9dceb38df6b9_8 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《福建省土地登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801a8f1432d
原文节选
第二十五条（节选）　土地登记申请经初步审查符合登记条件的，由登记部门组织地籍调查，
组织实施主体
-/
def check_2e6325da2d62_25 : Rule := ⟨"土地登记申请经初步审查符合登记条件的，", "登记部门", .organize, "组织地籍调查", false, false⟩
theorem rule_2e6325da2d62_25 (e : Evidence) :
    review check_2e6325da2d62_25 e = .missing ↔ gap check_2e6325da2d62_25 e :=
  gap_iff check_2e6325da2d62_25 e
example : tests check_2e6325da2d62_25 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《福建省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f6760a871945
原文节选
第二十四条（节选）　农用地转用审批权限属于省人民政府，征地审批权限属于国务院的，由省人民政府审批农用地转用后报国务院办理征地审批手续；
决定审批主体
-/
def check_a6764ba02342_24 : Rule := ⟨"农用地转用审批权限属于省人民政府，征地审批权限属于国务院的，", "省人民政府", .decide, "审批农用地转用后报国务院办理征地审批手续", false, false⟩
theorem rule_a6764ba02342_24 (e : Evidence) :
    review check_a6764ba02342_24 e = .missing ↔ gap check_a6764ba02342_24 e :=
  gap_iff check_a6764ba02342_24 e
example : tests check_a6764ba02342_24 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《福建省城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c2a61e6b07
原文节选
第三十条（节选）　跨行政区域的，由共同的上一级人民政府城乡生活垃圾监督管理部门确定并向责任区域公示。
决定审批主体
-/
def check_d29a035b8004_30 : Rule := ⟨"跨行政区域的，", "共同的上一级人民政府城乡生活垃圾监督管理部门", .decide, "确定并向责任区域公示", false, false⟩
theorem rule_d29a035b8004_30 (e : Evidence) :
    review check_d29a035b8004_30 e = .missing ↔ gap check_d29a035b8004_30 e :=
  gap_iff check_d29a035b8004_30 e
example : tests check_d29a035b8004_30 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《福建省城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c2a61e6b07
原文节选
第三十五条（节选）　城乡生活垃圾由设区的市、县（市、区）人民政府组织收集、运输，
组织实施主体
-/
def check_d29a035b8004_35 : Rule := ⟨"城乡生活垃圾", "设区的市、县（市、区）人民政府", .organize, "组织收集、运输", false, false⟩
theorem rule_d29a035b8004_35 (e : Evidence) :
    review check_d29a035b8004_35 e = .missing ↔ gap check_d29a035b8004_35 e :=
  gap_iff check_d29a035b8004_35 e
example : tests check_d29a035b8004_35 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《福建省城市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc11a644349b
原文节选
第二十条（节选）　城市公共地段的古树名木，由园林绿化主管部门组织养护；
组织实施主体
-/
def check_437065f75dd8_20 : Rule := ⟨"城市公共地段的古树名木，", "园林绿化主管部门", .organize, "组织养护", false, false⟩
theorem rule_437065f75dd8_20 (e : Evidence) :
    review check_437065f75dd8_20 e = .missing ↔ gap check_437065f75dd8_20 e :=
  gap_iff check_437065f75dd8_20 e
example : tests check_437065f75dd8_20 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《福建省城镇企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a3e8536fc
原文节选
第三十三条（节选）　具体调整标准由省人民政府确定并公布。
决定审批主体
-/
def check_ba140424a521_33 : Rule := ⟨"具体调整标准", "省人民政府", .decide, "确定并公布", false, false⟩
theorem rule_ba140424a521_33 (e : Evidence) :
    review check_ba140424a521_33 e = .missing ↔ gap check_ba140424a521_33 e :=
  gap_iff check_ba140424a521_33 e
example : tests check_ba140424a521_33 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《福建省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181615df5880a38
原文节选
第二十八条（节选）　失业保险调剂金的调剂以及地方财政补贴的具体办法，由省人民政府规定。
制定编制主体
-/
def check_0bf2f3cfdc27_28 : Rule := ⟨"失业保险调剂金的调剂以及地方财政补贴的具体办法，", "省人民政府", .prepare, "规定", false, false⟩
theorem rule_0bf2f3cfdc27_28 (e : Evidence) :
    review check_0bf2f3cfdc27_28 e = .missing ↔ gap check_0bf2f3cfdc27_28 e :=
  gap_iff check_0bf2f3cfdc27_28 e
example : tests check_0bf2f3cfdc27_28 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《福建省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f87152390c
原文节选
第十八条（节选）　另发给丧葬补助金和一次性生活补助金，发放标准由县级人民政府另行规定。
制定编制主体
-/
def check_0f8ef197873c_18 : Rule := ⟨"另发给丧葬补助金和一次性生活补助金，发放标准", "县级人民政府", .prepare, "规定", false, true⟩
theorem rule_0f8ef197873c_18 (e : Evidence) :
    review check_0f8ef197873c_18 e = .missing ↔ gap check_0f8ef197873c_18 e :=
  gap_iff check_0f8ef197873c_18 e
example : tests check_0f8ef197873c_18 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《福建省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f87152390c
原文节选
第二十二条（节选）　具体办法由省人民政府教育行政部门另行规定。
制定编制主体
-/
def check_0f8ef197873c_22 : Rule := ⟨"具体办法", "省人民政府教育行政部门", .prepare, "规定", false, true⟩
theorem rule_0f8ef197873c_22 (e : Evidence) :
    review check_0f8ef197873c_22 e = .missing ↔ gap check_0f8ef197873c_22 e :=
  gap_iff check_0f8ef197873c_22 e
example : tests check_0f8ef197873c_22 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《福建省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f87152390c
原文节选
第二十三条（节选）　具体补助办法由县级人民政府规定。
制定编制主体
-/
def check_0f8ef197873c_23 : Rule := ⟨"具体补助办法", "县级人民政府", .prepare, "规定", false, false⟩
theorem rule_0f8ef197873c_23 (e : Evidence) :
    review check_0f8ef197873c_23 e = .missing ↔ gap check_0f8ef197873c_23 e :=
  gap_iff check_0f8ef197873c_23 e
example : tests check_0f8ef197873c_23 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《福建省女职工劳动保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101718711c594629a
原文节选
第十三条（节选）　符合《福建省人口与计划生育条例》规定生育子女的，女职工产假为一百五十八天至一百八十天，具体天数由用人单位规定，
制定编制主体
-/
def check_6c1afcf18f76_13 : Rule := ⟨"符合《福建省人口与计划生育条例》规定生育子女的，女职工产假为一百五十八天至一百八十天，具体天数", "用人单位", .prepare, "规定", false, false⟩
theorem rule_6c1afcf18f76_13 (e : Evidence) :
    review check_6c1afcf18f76_13 e = .missing ↔ gap check_6c1afcf18f76_13 e :=
  gap_iff check_6c1afcf18f76_13 e
example : tests check_6c1afcf18f76_13 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《福建省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768eca91611120
原文节选
第三十六条（节选）　宗教教职人员名单依法由县级以上地方人民政府宗教事务部门向社会公布。
公告发布主体
-/
def check_ac423f2b220e_36 : Rule := ⟨"宗教教职人员名单依法", "县级以上地方人民政府宗教事务部门", .publish, "向社会公布", false, false⟩
theorem rule_ac423f2b220e_36 (e : Evidence) :
    review check_ac423f2b220e_36 e = .missing ↔ gap check_ac423f2b220e_36 e :=
  gap_iff check_ac423f2b220e_36 e
example : tests check_ac423f2b220e_36 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《福建省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f093133052
原文节选
第十一条（节选）　普通话水平测试等级证书由省人民政府语言文字工作委员会颁发。
办理管理主体
-/
def check_7c0a4edf3beb_11 : Rule := ⟨"普通话水平测试等级证书", "省人民政府语言文字工作委员会", .administer, "颁发", false, false⟩
theorem rule_7c0a4edf3beb_11 (e : Evidence) :
    review check_7c0a4edf3beb_11 e = .missing ↔ gap check_7c0a4edf3beb_11 e :=
  gap_iff check_7c0a4edf3beb_11 e
example : tests check_7c0a4edf3beb_11 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《福建省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f093133052
原文节选
第二十条（节选）　有关部门未能按照本办法第五条规定履行职责的，由县级以上地方人民政府语言文字工作委员会责令改正；
责令改正主体
-/
def check_7c0a4edf3beb_20 : Rule := ⟨"有关部门未能按照本办法第五条规定履行职责的，", "县级以上地方人民政府语言文字工作委员会", .orderCorrection, "责令改正", false, false⟩
theorem rule_7c0a4edf3beb_20 (e : Evidence) :
    review check_7c0a4edf3beb_20 e = .missing ↔ gap check_7c0a4edf3beb_20 e :=
  gap_iff check_7c0a4edf3beb_20 e
example : tests check_7c0a4edf3beb_20 =
    [.missing, .missing, .missing, .missing, .missing, .met, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《福建省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db816a6df6136
原文节选
第三十三条（节选）　村民委员会不依照法律、法规的规定履行法定义务的，由乡、民族乡、镇的人民政府责令改正。
责令改正主体
-/
def check_e013f4ca8f2e_33 : Rule := ⟨"村民委员会不依照法律、法规的规定履行法定义务的，", "乡、民族乡、镇的人民政府", .orderCorrection, "责令改正", false, false⟩
theorem rule_e013f4ca8f2e_33 (e : Evidence) :
    review check_e013f4ca8f2e_33 e = .missing ↔ gap check_e013f4ca8f2e_33 e :=
  gap_iff check_e013f4ca8f2e_33 e
example : tests check_e013f4ca8f2e_33 =
    [.missing, .missing, .missing, .missing, .missing, .met, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《福建省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e510abc6610
原文节选
第五条（节选）　内陆水域的渔业，由行政区域内有关设区的市、县（市、区）人民政府渔业行政主管部门及其所属的渔政渔港监督管理机构监督管理；
办理管理主体
-/
def check_8324ad2d5752_5 : Rule := ⟨"内陆水域的渔业，", "行政区域内有关设区的市、县（市、区）人民政府渔业行政主管部门及其所属的渔政渔港监督管理机构", .administer, "监督管理", false, false⟩
theorem rule_8324ad2d5752_5 (e : Evidence) :
    review check_8324ad2d5752_5 e = .missing ↔ gap check_8324ad2d5752_5 e :=
  gap_iff check_8324ad2d5752_5 e
example : tests check_8324ad2d5752_5 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《福建省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e510abc6610
原文节选
第十四条（节选）　补偿的具体办法由省人民政府制定。
制定编制主体
-/
def check_8324ad2d5752_14 : Rule := ⟨"补偿的具体办法", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_8324ad2d5752_14 (e : Evidence) :
    review check_8324ad2d5752_14 e = .missing ↔ gap check_8324ad2d5752_14 e :=
  gap_iff check_8324ad2d5752_14 e
example : tests check_8324ad2d5752_14 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《福建省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e510abc6610
原文节选
第二十七条（节选）　海洋大型拖网、围网作业的捕捞许可证，由省人民政府渔业行政主管部门批准发放；
决定审批主体
-/
def check_8324ad2d5752_27 : Rule := ⟨"海洋大型拖网、围网作业的捕捞许可证，", "省人民政府渔业行政主管部门", .decide, "批准发放", false, false⟩
theorem rule_8324ad2d5752_27 (e : Evidence) :
    review check_8324ad2d5752_27 e = .missing ↔ gap check_8324ad2d5752_27 e :=
  gap_iff check_8324ad2d5752_27 e
example : tests check_8324ad2d5752_27 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《福建省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e510abc6610
原文节选
第三十六条（节选）　进行人工放流、增殖水生动物、水生植物的内陆水域，由有关设区的市、县（市、区）人民政府制定管理办法，
制定编制主体
-/
def check_8324ad2d5752_36 : Rule := ⟨"进行人工放流、增殖水生动物、水生植物的内陆水域，", "有关设区的市、县（市、区）人民政府", .prepare, "制定管理办法", false, false⟩
theorem rule_8324ad2d5752_36 (e : Evidence) :
    review check_8324ad2d5752_36 e = .missing ↔ gap check_8324ad2d5752_36 e :=
  gap_iff check_8324ad2d5752_36 e
example : tests check_8324ad2d5752_36 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《福建省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e510abc6610
原文节选
第三十七条（节选）　禁渔区、禁渔期依法由省人民政府渔业行政主管部门规定并及时向社会公布。
制定编制主体
-/
def check_8324ad2d5752_37 : Rule := ⟨"禁渔区、禁渔期依法", "省人民政府渔业行政主管部门", .prepare, "规定并及时向社会公布", false, false⟩
theorem rule_8324ad2d5752_37 (e : Evidence) :
    review check_8324ad2d5752_37 e = .missing ↔ gap check_8324ad2d5752_37 e :=
  gap_iff check_8324ad2d5752_37 e
example : tests check_8324ad2d5752_37 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《福建省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e510abc6610
原文节选
第六十条（节选）　处置的具体办法由省人民政府制定。
制定编制主体
-/
def check_8324ad2d5752_60 : Rule := ⟨"处置的具体办法", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_8324ad2d5752_60 (e : Evidence) :
    review check_8324ad2d5752_60 e = .missing ↔ gap check_8324ad2d5752_60 e :=
  gap_iff check_8324ad2d5752_60 e
example : tests check_8324ad2d5752_60 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《福建省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bc7c3b0855c4
原文节选
第二十七条（节选）　当事人拒不饲养和保管的，由执法机关依法处理。
办理管理主体
-/
def check_428e7be28098_27 : Rule := ⟨"当事人拒不饲养和保管的，", "执法机关", .administer, "处理", true, false⟩
theorem rule_428e7be28098_27 (e : Evidence) :
    review check_428e7be28098_27 e = .missing ↔ gap check_428e7be28098_27 e :=
  gap_iff check_428e7be28098_27 e
example : tests check_428e7be28098_27 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .outside, .pending, .pending] := by rfl

/- 《福建省少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128052fd346d3
原文节选
第七条（节选）　民族乡的建立和撤销，由省人民政府批准。
决定审批主体
-/
def check_1c6b2fd5b196_7 : Rule := ⟨"民族乡的建立和撤销，", "省人民政府", .decide, "批准", false, false⟩
theorem rule_1c6b2fd5b196_7 (e : Evidence) :
    review check_1c6b2fd5b196_7 e = .missing ↔ gap check_1c6b2fd5b196_7 e :=
  gap_iff check_1c6b2fd5b196_7 e
example : tests check_1c6b2fd5b196_7 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《福建省居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed530ca793849
原文节选
第十七条（节选）　具体方式由居民选举委员会确定。
决定审批主体
-/
def check_0e1c11fbaba7_17 : Rule := ⟨"具体方式", "居民选举委员会", .decide, "确定", false, false⟩
theorem rule_0e1c11fbaba7_17 (e : Evidence) :
    review check_0e1c11fbaba7_17 e = .missing ↔ gap check_0e1c11fbaba7_17 e :=
  gap_iff check_0e1c11fbaba7_17 e
example : tests check_0e1c11fbaba7_17 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《福建省扫除文盲工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802d16e446f
原文节选
第六条（节选）　扫除文盲教育的教材由省教育行政管理部门审定。
决定审批主体
-/
def check_7db38cd1d778_6 : Rule := ⟨"扫除文盲教育的教材", "省教育行政管理部门", .decide, "审定", false, false⟩
theorem rule_7db38cd1d778_6 (e : Evidence) :
    review check_7db38cd1d778_6 e = .missing ↔ gap check_7db38cd1d778_6 e :=
  gap_iff check_7db38cd1d778_6 e
example : tests check_7db38cd1d778_6 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《福建省招收台湾学生若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287119122f2f
原文节选
第十五条（节选）　本规定由福建省教育行政主管部门负责应用解释。
办理管理主体
-/
def check_51b8f05c8d4d_15 : Rule := ⟨"本规定", "福建省教育行政主管部门", .administer, "负责应用解释", false, false⟩
theorem rule_51b8f05c8d4d_15 (e : Evidence) :
    review check_51b8f05c8d4d_15 e = .missing ↔ gap check_51b8f05c8d4d_15 e :=
  gap_iff check_51b8f05c8d4d_15 e
example : tests check_51b8f05c8d4d_15 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《福建省接受台湾同胞捐赠管理办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a9fc210290b25
原文节选
第七条（节选）　台湾同胞捐赠的进口物资，由省人民政府台湾事务办公室审批。
决定审批主体
-/
def check_7cdcbcab7822_7 : Rule := ⟨"台湾同胞捐赠的进口物资，", "省人民政府台湾事务办公室", .decide, "审批", false, false⟩
theorem rule_7cdcbcab7822_7 (e : Evidence) :
    review check_7cdcbcab7822_7 e = .missing ↔ gap check_7cdcbcab7822_7 e :=
  gap_iff check_7cdcbcab7822_7 e
example : tests check_7cdcbcab7822_7 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《福建省接受台湾同胞捐赠管理办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a9fc210290b25
原文节选
第十七条（节选）　具体表彰办法，由省人民政府制定。
制定编制主体
-/
def check_7cdcbcab7822_17 : Rule := ⟨"具体表彰办法，", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_7cdcbcab7822_17 (e : Evidence) :
    review check_7cdcbcab7822_17 e = .missing ↔ gap check_7cdcbcab7822_17 e :=
  gap_iff check_7cdcbcab7822_17 e
example : tests check_7cdcbcab7822_17 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《福建省无线电管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016434ecd6375df4
原文节选
第八条（节选）　设置、使用有固定台址的无线电台，由无线电台所在地的无线电管理派出机构实施许可。
组织实施主体
-/
def check_e46d7b36361b_8 : Rule := ⟨"设置、使用有固定台址的无线电台，", "无线电台所在地的无线电管理派出机构", .organize, "实施许可", false, false⟩
theorem rule_e46d7b36361b_8 (e : Evidence) :
    review check_e46d7b36361b_8 e = .missing ↔ gap check_e46d7b36361b_8 e :=
  gap_iff check_e46d7b36361b_8 e
example : tests check_e46d7b36361b_8 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《福建省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819db9d932019db9ded7400047
原文节选
第十六条（节选）　具体方式由村民选举委员会确定。
决定审批主体
-/
def check_ef70b5ebcc81_16 : Rule := ⟨"具体方式", "村民选举委员会", .decide, "确定", false, false⟩
theorem rule_ef70b5ebcc81_16 (e : Evidence) :
    review check_ef70b5ebcc81_16 e = .missing ↔ gap check_ef70b5ebcc81_16 e :=
  gap_iff check_ef70b5ebcc81_16 e
example : tests check_ef70b5ebcc81_16 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《福建省村镇建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859b7fe1919
原文节选
第十二条（节选）　乡（镇）域总体规划、集镇建设规划由乡（镇）人民政府组织编制；
组织实施主体
-/
def check_75a7ddc08d4e_12 : Rule := ⟨"乡（镇）域总体规划、集镇建设规划", "乡（镇）人民政府", .organize, "组织编制", false, false⟩
theorem rule_75a7ddc08d4e_12 (e : Evidence) :
    review check_75a7ddc08d4e_12 e = .missing ↔ gap check_75a7ddc08d4e_12 e :=
  gap_iff check_75a7ddc08d4e_12 e
example : tests check_75a7ddc08d4e_12 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《福建省村集体财务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f0a1f369c6645
原文节选
第十九条（节选）　具体招标办法由县级人民政府制定。
制定编制主体
-/
def check_a4e5b9f52cc8_19 : Rule := ⟨"具体招标办法", "县级人民政府", .prepare, "制定", false, false⟩
theorem rule_a4e5b9f52cc8_19 (e : Evidence) :
    review check_a4e5b9f52cc8_19 e = .missing ↔ gap check_a4e5b9f52cc8_19 e :=
  gap_iff check_a4e5b9f52cc8_19 e
example : tests check_a4e5b9f52cc8_19 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《福建省村集体财务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f0a1f369c6645
原文节选
第三十条（节选）　具体审计事项由乡（镇）以上农村经营管理机构承担。
办理管理主体
-/
def check_a4e5b9f52cc8_30 : Rule := ⟨"具体审计事项", "乡（镇）以上农村经营管理机构", .administer, "承担", false, false⟩
theorem rule_a4e5b9f52cc8_30 (e : Evidence) :
    review check_a4e5b9f52cc8_30 e = .missing ↔ gap check_a4e5b9f52cc8_30 e :=
  gap_iff check_a4e5b9f52cc8_30 e
example : tests check_a4e5b9f52cc8_30 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《福建省林木林地权属争议处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1a2333170
原文节选
第十八条（节选）　协商不成的，由当事人所在地人民政府共同的上一级地方人民政府确定委托管理者，
决定审批主体
-/
def check_4d05489d519a_18 : Rule := ⟨"协商不成的，", "当事人所在地人民政府共同的上一级地方人民政府", .decide, "确定委托管理者", false, false⟩
theorem rule_4d05489d519a_18 (e : Evidence) :
    review check_4d05489d519a_18 e = .missing ↔ gap check_4d05489d519a_18 e :=
  gap_iff check_4d05489d519a_18 e
example : tests check_4d05489d519a_18 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《福建省林木林地权属争议处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1a2333170
原文节选
第十九条（节选）　乡（镇）行政区域内发生的个人之间的林木林地权属争议由林木林地所在地的乡（镇）人民政府依法处理。
办理管理主体
-/
def check_4d05489d519a_19 : Rule := ⟨"乡（镇）行政区域内发生的个人之间的林木林地权属争议", "林木林地所在地的乡（镇）人民政府", .administer, "处理", true, false⟩
theorem rule_4d05489d519a_19 (e : Evidence) :
    review check_4d05489d519a_19 e = .missing ↔ gap check_4d05489d519a_19 e :=
  gap_iff check_4d05489d519a_19 e
example : tests check_4d05489d519a_19 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .outside, .pending, .pending] := by rfl

/- 《福建省档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc623d3d61
原文节选
第八条（节选）　档案登记办法，由省人民政府制定。
制定编制主体
-/
def check_e1e500a7f7be_8 : Rule := ⟨"档案登记办法，", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_e1e500a7f7be_8 (e : Evidence) :
    review check_e1e500a7f7be_8 e = .missing ↔ gap check_e1e500a7f7be_8 e :=
  gap_iff check_e1e500a7f7be_8 e
example : tests check_e1e500a7f7be_8 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《福建省森林和野生动物类型自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016998f59978689a
原文节选
第十六条（节选）　保护区管理机构的人员编制、基建投资、经费等应按规定分别纳入省、市（地）、县（市、区）的计划，由同级林业行政主管部门负责组织实施。
办理管理主体
-/
def check_8c2a5e439b99_16 : Rule := ⟨"保护区管理机构的人员编制、基建投资、经费等应按规定分别纳入省、市（地）、县（市、区）的计划，", "同级林业行政主管部门", .administer, "负责组织实施", false, false⟩
theorem rule_8c2a5e439b99_16 (e : Evidence) :
    review check_8c2a5e439b99_16 e = .missing ↔ gap check_8c2a5e439b99_16 e :=
  gap_iff check_8c2a5e439b99_16 e
example : tests check_8c2a5e439b99_16 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《福建省森林和野生动物类型自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016998f59978689a
原文节选
第二十一条（节选）　2.地方保护区内的旅游小区，由省林业行政主管部门审批。
决定审批主体
-/
def check_8c2a5e439b99_21 : Rule := ⟨"2.地方保护区内的旅游小区，", "省林业行政主管部门", .decide, "审批", false, false⟩
theorem rule_8c2a5e439b99_21 (e : Evidence) :
    review check_8c2a5e439b99_21 e = .missing ↔ gap check_8c2a5e439b99_21 e :=
  gap_iff check_8c2a5e439b99_21 e
example : tests check_8c2a5e439b99_21 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《福建省森林条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf0b0e403be8
原文节选
第二十九条（节选）　林业检查站由县级以上人民政府林业主管部门管理。
办理管理主体
-/
def check_16e65e9f344c_29 : Rule := ⟨"林业检查站", "县级以上人民政府林业主管部门", .administer, "管理", false, false⟩
theorem rule_16e65e9f344c_29 (e : Evidence) :
    review check_16e65e9f344c_29 e = .missing ↔ gap check_16e65e9f344c_29 e :=
  gap_iff check_16e65e9f344c_29 e
example : tests check_16e65e9f344c_29 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《福建省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5532e3580
原文节选
第三十二条（节选）　森林、林木、林地的经营者确实无力承担更新造林任务的，由火灾发生地县级人民政府负责采取更新造林措施，
办理管理主体
-/
def check_7241dc953955_32 : Rule := ⟨"森林、林木、林地的经营者确实无力承担更新造林任务的，", "火灾发生地县级人民政府", .administer, "负责采取更新造林措施", false, false⟩
theorem rule_7241dc953955_32 (e : Evidence) :
    review check_7241dc953955_32 e = .missing ↔ gap check_7241dc953955_32 e :=
  gap_iff check_7241dc953955_32 e
example : tests check_7241dc953955_32 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《福建省武夷山世界文化和自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f328955ed1834
原文节选
第六条（节选）　专项经费的筹集、使用办法由省人民政府制定。
制定编制主体
-/
def check_0bc4ca759e9e_6 : Rule := ⟨"专项经费的筹集、使用办法", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_0bc4ca759e9e_6 (e : Evidence) :
    review check_0bc4ca759e9e_6 e = .missing ↔ gap check_0bc4ca759e9e_6 e :=
  gap_iff check_0bc4ca759e9e_6 e
example : tests check_0bc4ca759e9e_6 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《福建省武夷山世界文化和自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f328955ed1834
原文节选
第十条（节选）　武夷山风景名胜区和九曲溪生态保护区按照保护规划，划分为特别保护地带、一般保护地带和其他保护地带，由省人民政府组织划定并设立标志。
组织实施主体
-/
def check_0bc4ca759e9e_10 : Rule := ⟨"武夷山风景名胜区和九曲溪生态保护区按照保护规划，划分为特别保护地带、一般保护地带和其他保护地带，", "省人民政府", .organize, "组织划定并设立标志", false, false⟩
theorem rule_0bc4ca759e9e_10 (e : Evidence) :
    review check_0bc4ca759e9e_10 e = .missing ↔ gap check_0bc4ca759e9e_10 e :=
  gap_iff check_0bc4ca759e9e_10 e
example : tests check_0bc4ca759e9e_10 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《福建省武夷山国家公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190256e7de652ff
原文节选
第三十一条（节选）　具体方案由省人民政府组织制定并督促实施。
组织实施主体
-/
def check_3111ea86d4ef_31 : Rule := ⟨"具体方案", "省人民政府", .organize, "组织制定并督促实施", false, false⟩
theorem rule_3111ea86d4ef_31 (e : Evidence) :
    review check_3111ea86d4ef_31 e = .missing ↔ gap check_3111ea86d4ef_31 e :=
  gap_iff check_3111ea86d4ef_31 e
example : tests check_3111ea86d4ef_31 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《福建省武夷山国家公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190256e7de652ff
原文节选
第三十七条（节选）　国家公园生态补偿的具体实施办法由省人民政府制定。
制定编制主体
-/
def check_3111ea86d4ef_37 : Rule := ⟨"国家公园生态补偿的具体实施办法", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_3111ea86d4ef_37 (e : Evidence) :
    review check_3111ea86d4ef_37 e = .missing ↔ gap check_3111ea86d4ef_37 e :=
  gap_iff check_3111ea86d4ef_37 e
example : tests check_3111ea86d4ef_37 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《福建省武夷山国家公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190256e7de652ff
原文节选
第四十条（节选）　特许经营的具体管理办法由省人民政府制定。
制定编制主体
-/
def check_3111ea86d4ef_40 : Rule := ⟨"特许经营的具体管理办法", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_3111ea86d4ef_40 (e : Evidence) :
    review check_3111ea86d4ef_40 e = .missing ↔ gap check_3111ea86d4ef_40 e :=
  gap_iff check_3111ea86d4ef_40 e
example : tests check_3111ea86d4ef_40 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《福建省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a046ba8499283f
原文节选
第四十一条（节选）　设区的市、县（市、区）饮用水水源保护区的划定，由有关设区的市、县（市、区）人民政府提出划定方案，
制定编制主体
-/
def check_b68f96ee18c7_41 : Rule := ⟨"设区的市、县（市、区）饮用水水源保护区的划定，", "有关设区的市、县（市、区）人民政府", .prepare, "提出划定方案", false, false⟩
theorem rule_b68f96ee18c7_41 (e : Evidence) :
    review check_b68f96ee18c7_41 e = .missing ↔ gap check_b68f96ee18c7_41 e :=
  gap_iff check_b68f96ee18c7_41 e
example : tests check_b68f96ee18c7_41 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《福建省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c121726aeb
原文节选
第十四条（节选）　跨流域调水方案由调出流域与调入流域所在地人民政府共同的上一级人民政府水行政主管部门拟定，
制定编制主体
-/
def check_2cd644869775_14 : Rule := ⟨"跨流域调水方案", "调出流域与调入流域所在地人民政府共同的上一级人民政府水行政主管部门", .prepare, "拟定", false, false⟩
theorem rule_2cd644869775_14 (e : Evidence) :
    review check_2cd644869775_14 e = .missing ↔ gap check_2cd644869775_14 e :=
  gap_iff check_2cd644869775_14 e
example : tests check_2cd644869775_14 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《福建省河道保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c1d7086af2
原文节选
第七条（节选）　三级、四级、五级河道具体名录由省人民政府水行政主管部门制定公布。
制定编制主体
-/
def check_798fa7fb70fa_7 : Rule := ⟨"三级、四级、五级河道具体名录", "省人民政府水行政主管部门", .prepare, "制定公布", false, false⟩
theorem rule_798fa7fb70fa_7 (e : Evidence) :
    review check_798fa7fb70fa_7 e = .missing ↔ gap check_798fa7fb70fa_7 e :=
  gap_iff check_798fa7fb70fa_7 e
example : tests check_798fa7fb70fa_7 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《福建省沿海防护林条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fcd4f2704b4e
原文节选
第十一条（节选）　沿海基干林带、农田林网由县级以上地方人民政府负责组织营造、更新，
办理管理主体
-/
def check_dadd7591e1dd_11 : Rule := ⟨"沿海基干林带、农田林网", "县级以上地方人民政府", .administer, "负责组织营造、更新", false, false⟩
theorem rule_dadd7591e1dd_11 (e : Evidence) :
    review check_dadd7591e1dd_11 e = .missing ↔ gap check_dadd7591e1dd_11 e :=
  gap_iff check_dadd7591e1dd_11 e
example : tests check_dadd7591e1dd_11 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《福建省沿海防护林条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fcd4f2704b4e
原文节选
第二十七条（节选）　恢复植被和林业生产条件、树木补种的具体规范，由省人民政府林业主管部门制定。
制定编制主体
-/
def check_dadd7591e1dd_27 : Rule := ⟨"恢复植被和林业生产条件、树木补种的具体规范，", "省人民政府林业主管部门", .prepare, "制定", false, false⟩
theorem rule_dadd7591e1dd_27 (e : Evidence) :
    review check_dadd7591e1dd_27 e = .missing ↔ gap check_dadd7591e1dd_27 e :=
  gap_iff check_dadd7591e1dd_27 e
example : tests check_dadd7591e1dd_27 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《福建省浅海滩涂水产增养殖管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c62af26b15
原文节选
第十四条（节选）　水产增养殖招标方案由同级人民政府渔业行政主管部门编制。
制定编制主体
-/
def check_c9b5488f0aca_14 : Rule := ⟨"水产增养殖招标方案", "同级人民政府渔业行政主管部门", .prepare, "编制", false, false⟩
theorem rule_c9b5488f0aca_14 (e : Evidence) :
    review check_c9b5488f0aca_14 e = .missing ↔ gap check_c9b5488f0aca_14 e :=
  gap_iff check_c9b5488f0aca_14 e
example : tests check_c9b5488f0aca_14 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《福建省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a05b8dcaf7263
原文节选
第四十八条（节选）　测绘地理信息基础设施保护由县级以上地方人民政府测绘地理信息主管部门负责。
办理管理主体
-/
def check_5ca802163610_48 : Rule := ⟨"测绘地理信息基础设施保护", "县级以上地方人民政府测绘地理信息主管部门", .administer, "负责", false, false⟩
theorem rule_5ca802163610_48 (e : Evidence) :
    review check_5ca802163610_48 e = .missing ↔ gap check_5ca802163610_48 e :=
  gap_iff check_5ca802163610_48 e
example : tests check_5ca802163610_48 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《福建省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c02f486adb
原文节选
第九条（节选）　跨行政区域的项目用海，由共同的上一级地方人民政府审批。
决定审批主体
-/
def check_5d90097a694d_9 : Rule := ⟨"跨行政区域的项目用海，", "共同的上一级地方人民政府", .decide, "审批", false, false⟩
theorem rule_5d90097a694d_9 (e : Evidence) :
    review check_5d90097a694d_9 e = .missing ↔ gap check_5d90097a694d_9 e :=
  gap_iff check_5d90097a694d_9 e
example : tests check_5d90097a694d_9 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《福建省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dd0b283c4b9b
原文节选
第十九条（节选）　具体标准和要求由省人民政府消防救援机构规定。
制定编制主体
-/
def check_ef8e53219b83_19 : Rule := ⟨"具体标准和要求", "省人民政府消防救援机构", .prepare, "规定", false, false⟩
theorem rule_ef8e53219b83_19 (e : Evidence) :
    review check_ef8e53219b83_19 e = .missing ↔ gap check_ef8e53219b83_19 e :=
  gap_iff check_ef8e53219b83_19 e
example : tests check_ef8e53219b83_19 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《福建省港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800d7d84242
原文节选
第六条（节选）　全省港口布局规划，由省人民政府根据全国港口布局规划和本省国民经济和社会发展的要求组织编制，
制定编制主体
-/
def check_5ab1fd097ab2_6 : Rule := ⟨"全省港口布局规划，", "省人民政府根据全国港口布局规划和本省国民经济和社会发展的要求组织", .prepare, "编制", false, false⟩
theorem rule_5ab1fd097ab2_6 (e : Evidence) :
    review check_5ab1fd097ab2_6 e = .missing ↔ gap check_5ab1fd097ab2_6 e :=
  gap_iff check_5ab1fd097ab2_6 e
example : tests check_5ab1fd097ab2_6 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《福建省港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800d7d84242
原文节选
第八条（节选）　港区控制性详细规划由港口行政管理部门编制,包括港区功能定位、港区主要功能布局、港区陆域布置规划、港区水域布置规划、港区港界划分及相应的港区配套设施规划。
制定编制主体
-/
def check_5ab1fd097ab2_8 : Rule := ⟨"港区控制性详细规划", "港口行政管理部门", .prepare, "编制,包括港区功能定位、港区主要功能布局、港区陆域布置规划、港区水域布置规划、港区港界划分及相应的港区配套设施规划", false, false⟩
theorem rule_5ab1fd097ab2_8 (e : Evidence) :
    review check_5ab1fd097ab2_8 e = .missing ↔ gap check_5ab1fd097ab2_8 e :=
  gap_iff check_5ab1fd097ab2_8 e
example : tests check_5ab1fd097ab2_8 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《福建省港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800d7d84242
原文节选
第十三条（节选）　具体办法由省人民政府制定。
制定编制主体
-/
def check_5ab1fd097ab2_13 : Rule := ⟨"具体办法", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_5ab1fd097ab2_13 (e : Evidence) :
    review check_5ab1fd097ab2_13 e = .missing ↔ gap check_5ab1fd097ab2_13 e :=
  gap_iff check_5ab1fd097ab2_13 e
example : tests check_5ab1fd097ab2_13 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《福建省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018529e99f426c47
原文节选
第二十条（节选）　省级湿地公园认定管理办法由省人民政府制定。
制定编制主体
-/
def check_34bc449f8e32_20 : Rule := ⟨"省级湿地公园认定管理办法", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_34bc449f8e32_20 (e : Evidence) :
    review check_34bc449f8e32_20 e = .missing ↔ gap check_34bc449f8e32_20 e :=
  gap_iff check_34bc449f8e32_20 e
example : tests check_34bc449f8e32_20 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《福建省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979c95a1c86bbf
原文节选
第十九条（节选）　管道燃气特许经营的招标方案由设区的市、县（市）人民政府燃气管理部门组织制定，
组织实施主体
-/
def check_1289ae3a3fe4_19 : Rule := ⟨"管道燃气特许经营的招标方案", "设区的市、县（市）人民政府燃气管理部门", .organize, "组织制定", false, false⟩
theorem rule_1289ae3a3fe4_19 (e : Evidence) :
    review check_1289ae3a3fe4_19 e = .missing ↔ gap check_1289ae3a3fe4_19 e :=
  gap_iff check_1289ae3a3fe4_19 e
example : tests check_1289ae3a3fe4_19 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《福建省电力设施建设保护和供用电秩序维护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff877c40c2
原文节选
第六十五条（节选）　电力设施建设中有关补偿的具体标准由省人民政府制定。
制定编制主体
-/
def check_e3195043a382_65 : Rule := ⟨"电力设施建设中有关补偿的具体标准", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_e3195043a382_65 (e : Evidence) :
    review check_e3195043a382_65 e = .missing ↔ gap check_e3195043a382_65 e :=
  gap_iff check_e3195043a382_65 e
example : tests check_e3195043a382_65 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《福建省矿产资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0460e1fb01f7b
原文节选
第十六条（节选）　协商不成的，由勘查作业区所在地县级以上地质矿产主管部门协调处理。
组织实施主体
-/
def check_db10386e0afb_16 : Rule := ⟨"协商不成的，", "勘查作业区所在地县级以上地质矿产主管部门", .organize, "协调处理", false, false⟩
theorem rule_db10386e0afb_16 (e : Evidence) :
    review check_db10386e0afb_16 e = .missing ↔ gap check_db10386e0afb_16 e :=
  gap_iff check_db10386e0afb_16 e
example : tests check_db10386e0afb_16 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《福建省矿产资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0460e1fb01f7b
原文节选
第二十五条（节选）　协商不成的，按照分级管理权限，由矿区所在地的县级以上地质矿产主管部门提出意见，
制定编制主体
-/
def check_db10386e0afb_25 : Rule := ⟨"协商不成的，按照分级管理权限，", "矿区所在地的县级以上地质矿产主管部门", .prepare, "提出意见", false, false⟩
theorem rule_db10386e0afb_25 (e : Evidence) :
    review check_db10386e0afb_25 e = .missing ↔ gap check_db10386e0afb_25 e :=
  gap_iff check_db10386e0afb_25 e
example : tests check_db10386e0afb_25 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《福建省私营企业工会若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853b3a21349
原文节选
第十四条（节选）　本规定由各级地方总工会和产业工会监督实施。
办理管理主体
-/
def check_1c002fee1a01_14 : Rule := ⟨"本规定", "各级地方总工会和产业工会", .administer, "监督实施", false, false⟩
theorem rule_1c002fee1a01_14 (e : Evidence) :
    review check_1c002fee1a01_14 e = .missing ↔ gap check_1c002fee1a01_14 e :=
  gap_iff check_1c002fee1a01_14 e
example : tests check_1c002fee1a01_14 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《福建省航道条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd82033e83
原文节选
第七条（节选）　全省航道规划，由省人民政府交通运输主管部门依法组织编制，
组织实施主体
-/
def check_8279be21f511_7 : Rule := ⟨"全省航道规划，", "省人民政府交通运输主管部门", .organize, "组织编制", true, false⟩
theorem rule_8279be21f511_7 (e : Evidence) :
    review check_8279be21f511_7 e = .missing ↔ gap check_8279be21f511_7 e :=
  gap_iff check_8279be21f511_7 e
example : tests check_8279be21f511_7 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .pending, .met, .outside, .pending, .pending] := by rfl

/- 《福建省行政执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c73cd96ca07b9
原文节选
第十三条（节选）　县级以上地方人民政府所属行政执法机关的行政执法主体资格由本级人民政府依法确认，
决定审批主体
-/
def check_10af3cef6da8_13 : Rule := ⟨"县级以上地方人民政府所属行政执法机关的行政执法主体资格", "本级人民政府", .decide, "确认", true, false⟩
theorem rule_10af3cef6da8_13 (e : Evidence) :
    review check_10af3cef6da8_13 e = .missing ↔ gap check_10af3cef6da8_13 e :=
  gap_iff check_10af3cef6da8_13 e
example : tests check_10af3cef6da8_13 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .pending, .met, .outside, .pending, .pending] := by rfl

/- 《福建省行政执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c73cd96ca07b9
原文节选
第二十三条（节选）　行政执法资格考试、行政执法标志和证件的管理办法由省人民政府另行规定。
制定编制主体
-/
def check_10af3cef6da8_23 : Rule := ⟨"行政执法资格考试、行政执法标志和证件的管理办法", "省人民政府", .prepare, "规定", false, true⟩
theorem rule_10af3cef6da8_23 (e : Evidence) :
    review check_10af3cef6da8_23 e = .missing ↔ gap check_10af3cef6da8_23 e :=
  gap_iff check_10af3cef6da8_23 e
example : tests check_10af3cef6da8_23 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《福建省违法建设处置若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281dec785f38
原文节选
第十四条（节选）　城镇违法建筑尚可采取改正措施消除对规划实施影响的，由违法建设处置部门责令限期改正，
责令改正主体
-/
def check_bb9214469b24_14 : Rule := ⟨"城镇违法建筑尚可采取改正措施消除对规划实施影响的，", "违法建设处置部门", .orderCorrection, "责令限期改正", false, false⟩
theorem rule_bb9214469b24_14 (e : Evidence) :
    review check_bb9214469b24_14 e = .missing ↔ gap check_bb9214469b24_14 e :=
  gap_iff check_bb9214469b24_14 e
example : tests check_bb9214469b24_14 =
    [.missing, .missing, .missing, .missing, .missing, .met, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《福建省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666479cfe74e9
原文节选
第五十四条（节选）　客运车辆行驶公路营运里程与驾驶员的配比、安全监管等规定由省人民政府另行制定。
制定编制主体
-/
def check_5a4237eca946_54 : Rule := ⟨"客运车辆行驶公路营运里程与驾驶员的配比、安全监管等规定", "省人民政府", .prepare, "制定", false, true⟩
theorem rule_5a4237eca946_54 (e : Evidence) :
    review check_5a4237eca946_54 e = .missing ↔ gap check_5a4237eca946_54 e :=
  gap_iff check_5a4237eca946_54 e
example : tests check_5a4237eca946_54 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《福建省重要水生动物苗种和亲体管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871977f2fa9
原文节选
第七条（节选）　具体的禁渔区、禁渔期由省人民政府渔业行政主管部门公布实施。
公告发布主体
-/
def check_5620425e5eb3_7 : Rule := ⟨"具体的禁渔区、禁渔期", "省人民政府渔业行政主管部门", .publish, "公布实施", false, false⟩
theorem rule_5620425e5eb3_7 (e : Evidence) :
    review check_5620425e5eb3_7 e = .missing ↔ gap check_5620425e5eb3_7 e :=
  gap_iff check_5620425e5eb3_7 e
example : tests check_5620425e5eb3_7 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《福建省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800531641a1
原文节选
第九条（节选）　设立国家级风景名胜区，由省人民政府提出申请，
制定编制主体
-/
def check_73e408255b19_9 : Rule := ⟨"设立国家级风景名胜区，", "省人民政府", .prepare, "提出申请", false, false⟩
theorem rule_73e408255b19_9 (e : Evidence) :
    review check_73e408255b19_9 e = .missing ↔ gap check_73e408255b19_9 e :=
  gap_iff check_73e408255b19_9 e
example : tests check_73e408255b19_9 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《福建省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800531641a1
原文节选
第十五条（节选）　国家级风景名胜区规划，由省人民政府住房和城乡建设主管部门组织编制。
组织实施主体
-/
def check_73e408255b19_15 : Rule := ⟨"国家级风景名胜区规划，", "省人民政府住房和城乡建设主管部门", .organize, "组织编制", false, false⟩
theorem rule_73e408255b19_15 (e : Evidence) :
    review check_73e408255b19_15 e = .missing ↔ gap check_73e408255b19_15 e :=
  gap_iff check_73e408255b19_15 e
example : tests check_73e408255b19_15 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《福建省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800531641a1
原文节选
第二十五条（节选）　其他建设项目选址方案，由风景名胜区管理机构审核，
决定审批主体
-/
def check_73e408255b19_25 : Rule := ⟨"其他建设项目选址方案，", "风景名胜区管理机构", .decide, "审核", false, false⟩
theorem rule_73e408255b19_25 (e : Evidence) :
    review check_73e408255b19_25 e = .missing ↔ gap check_73e408255b19_25 e :=
  gap_iff check_73e408255b19_25 e
example : tests check_73e408255b19_25 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
