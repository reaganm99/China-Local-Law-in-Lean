import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《东湖国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040ce95767d61
原文节选
第九条（节选）　具体办法由省、市人民政府制定，
制定编制主体
-/
def check_db4bbb9103b7_9 : Rule := ⟨"具体办法", "省、市人民政府", .prepare, "制定", false, false⟩
theorem rule_db4bbb9103b7_9 (e : Evidence) :
    review check_db4bbb9103b7_9 e = .missing ↔ gap check_db4bbb9103b7_9 e :=
  gap_iff check_db4bbb9103b7_9 e
example : tests check_db4bbb9103b7_9 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《东湖国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040ce95767d61
原文节选
第十一条（节选）　具体审批事项由省、市人民政府确定并对外公布。
决定审批主体
-/
def check_db4bbb9103b7_11 : Rule := ⟨"具体审批事项", "省、市人民政府", .decide, "确定并对外公布", false, false⟩
theorem rule_db4bbb9103b7_11 (e : Evidence) :
    review check_db4bbb9103b7_11 e = .missing ↔ gap check_db4bbb9103b7_11 e :=
  gap_iff check_db4bbb9103b7_11 e
example : tests check_db4bbb9103b7_11 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖北省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282eb55d721f
原文节选
第十八条（节选）　具体奖励办法由教育主管部门、学校制定。
制定编制主体
-/
def check_5516b293877e_18 : Rule := ⟨"具体奖励办法", "教育主管部门、学校", .prepare, "制定", false, false⟩
theorem rule_5516b293877e_18 (e : Evidence) :
    review check_5516b293877e_18 e = .missing ↔ gap check_5516b293877e_18 e :=
  gap_iff check_5516b293877e_18 e
example : tests check_5516b293877e_18 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖北省交通建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286a77142905
原文节选
第十一条（节选）　在省人民政府规定限额内资金可自行筹措的交通建设项目，其项目建议书、可行性研究报告、初步设计，由省交通主管部门审批，
决定审批主体
-/
def check_23f9fa0dddb8_11 : Rule := ⟨"在省人民政府规定限额内资金可自行筹措的交通建设项目，其项目建议书、可行性研究报告、初步设计，", "省交通主管部门", .decide, "审批", false, false⟩
theorem rule_23f9fa0dddb8_11 (e : Evidence) :
    review check_23f9fa0dddb8_11 e = .missing ↔ gap check_23f9fa0dddb8_11 e :=
  gap_iff check_23f9fa0dddb8_11 e
example : tests check_23f9fa0dddb8_11 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖北省人体器官捐献条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019487ad84c25aaf
原文节选
第二十一条（节选）　救助基金的使用和监督管理办法由省人民政府制定。
制定编制主体
-/
def check_f66958f37e39_21 : Rule := ⟨"救助基金的使用和监督管理办法", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_f66958f37e39_21 (e : Evidence) :
    review check_f66958f37e39_21 e = .missing ↔ gap check_f66958f37e39_21 e :=
  gap_iff check_f66958f37e39_21 e
example : tests check_f66958f37e39_21 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖北省人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301840cb71b5f7e9c
原文节选
第五条（节选）　专门委员会的设立、合并、撤销和名称变更，由省人民代表大会决定。
决定审批主体
-/
def check_d82efa15a255_5 : Rule := ⟨"专门委员会的设立、合并、撤销和名称变更，", "省人民代表大会", .decide, "决定", false, false⟩
theorem rule_d82efa15a255_5 (e : Evidence) :
    review check_d82efa15a255_5 e = .missing ↔ gap check_d82efa15a255_5 e :=
  gap_iff check_d82efa15a255_5 e
example : tests check_d82efa15a255_5 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖北省人民代表大会代表约见国家机关负责人办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f995293a50
原文节选
第七条（节选）　约见对象为省级国家机关负责人的，由省人大常委会代表工作机构负责组织；
办理管理主体
-/
def check_72a3a43f4e28_7 : Rule := ⟨"约见对象为省级国家机关负责人的，", "省人大常委会代表工作机构", .administer, "负责组织", false, false⟩
theorem rule_72a3a43f4e28_7 (e : Evidence) :
    review check_72a3a43f4e28_7 e = .missing ↔ gap check_72a3a43f4e28_7 e :=
  gap_iff check_72a3a43f4e28_7 e
example : tests check_72a3a43f4e28_7 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖北省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a21b8bebf1229
原文节选
第五十三条（节选）　常务委员会通过的法规由常务委员会发布公告予以公布。
公告发布主体
-/
def check_52bf21deac90_53 : Rule := ⟨"常务委员会通过的法规", "常务委员会", .publish, "发布公告予以公布", false, false⟩
theorem rule_52bf21deac90_53 (e : Evidence) :
    review check_52bf21deac90_53 e = .missing ↔ gap check_52bf21deac90_53 e :=
  gap_iff check_52bf21deac90_53 e
example : tests check_52bf21deac90_53 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖北省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a21b8bebf1229
原文节选
第六十七条（节选）　常务委员会工作机构研究拟订法规解释草案，由主任会议决定列入常务委员会会议议程。
决定审批主体
-/
def check_52bf21deac90_67 : Rule := ⟨"常务委员会工作机构研究拟订法规解释草案，", "主任会议", .decide, "决定列入常务委员会会议议程", false, false⟩
theorem rule_52bf21deac90_67 (e : Evidence) :
    review check_52bf21deac90_67 e = .missing ↔ gap check_52bf21deac90_67 e :=
  gap_iff check_52bf21deac90_67 e
example : tests check_52bf21deac90_67 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖北省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9f1a6bf4b6c
原文节选
第八条（节选）　常委会会议的议程草案，由主任会议拟定，
制定编制主体
-/
def check_38997af1f283_8 : Rule := ⟨"常委会会议的议程草案，", "主任会议", .prepare, "拟定", false, false⟩
theorem rule_38997af1f283_8 (e : Evidence) :
    review check_38997af1f283_8 e = .missing ↔ gap check_38997af1f283_8 e :=
  gap_iff check_38997af1f283_8 e
example : tests check_38997af1f283_8 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖北省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9f1a6bf4b6c
原文节选
第三十二条（节选）　对重大问题，由主任会议决定专项交办，
决定审批主体
-/
def check_38997af1f283_32 : Rule := ⟨"对重大问题，", "主任会议", .decide, "决定专项交办", false, false⟩
theorem rule_38997af1f283_32 (e : Evidence) :
    review check_38997af1f283_32 e = .missing ↔ gap check_38997af1f283_32 e :=
  gap_iff check_38997af1f283_32 e
example : tests check_38997af1f283_32 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖北省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9f1a6bf4b6c
原文节选
第四十一条（节选）　申辩意见由主任会议决定印发常委会会议。
决定审批主体
-/
def check_38997af1f283_41 : Rule := ⟨"申辩意见", "主任会议", .decide, "决定印发常委会会议", false, false⟩
theorem rule_38997af1f283_41 (e : Evidence) :
    review check_38997af1f283_41 e = .missing ↔ gap check_38997af1f283_41 e :=
  gap_iff check_38997af1f283_41 e
example : tests check_38997af1f283_41 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖北省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e66cbf0376660
原文节选
第二十条（节选）　旁听办法由常务委员会另行规定。
制定编制主体
-/
def check_84590a6880d3_20 : Rule := ⟨"旁听办法", "常务委员会", .prepare, "规定", false, true⟩
theorem rule_84590a6880d3_20 (e : Evidence) :
    review check_84590a6880d3_20 e = .missing ↔ gap check_84590a6880d3_20 e :=
  gap_iff check_84590a6880d3_20 e
example : tests check_84590a6880d3_20 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《湖北省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e66cbf0376660
原文节选
第五十三条（节选）　宣誓仪式由常务委员会主任会议组织。
组织实施主体
-/
def check_84590a6880d3_53 : Rule := ⟨"宣誓仪式", "常务委员会主任会议", .organize, "组织", false, false⟩
theorem rule_84590a6880d3_53 (e : Evidence) :
    review check_84590a6880d3_53 e = .missing ↔ gap check_84590a6880d3_53 e :=
  gap_iff check_84590a6880d3_53 e
example : tests check_84590a6880d3_53 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖北省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e66cbf0376660
原文节选
第七十条（节选）　省人民代表大会通过的地方性法规，由主席团以省人民代表大会公告形式予以公布。
公告发布主体
-/
def check_84590a6880d3_70 : Rule := ⟨"省人民代表大会通过的地方性法规，", "主席团以省人民代表大会", .publish, "公告形式予以公布", false, false⟩
theorem rule_84590a6880d3_70 (e : Evidence) :
    review check_84590a6880d3_70 e = .missing ↔ gap check_84590a6880d3_70 e :=
  gap_iff check_84590a6880d3_70 e
example : tests check_84590a6880d3_70 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖北省企业工会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019614a1b28b54c8
原文节选
第四十条（节选）　县级以上地方总工会设立企业工会工作人员权益保障金，经费由本级工会承担。
办理管理主体
-/
def check_a5e0560f81e7_40 : Rule := ⟨"县级以上地方总工会设立企业工会工作人员权益保障金，经费", "本级工会", .administer, "承担", false, false⟩
theorem rule_a5e0560f81e7_40 (e : Evidence) :
    review check_a5e0560f81e7_40 e = .missing ↔ gap check_a5e0560f81e7_40 e :=
  gap_iff check_a5e0560f81e7_40 e
example : tests check_a5e0560f81e7_40 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖北省信息化条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86cda3b30bb7
原文节选
第十四条（节选）　具体评估办法由省人民政府制定。
制定编制主体
-/
def check_fc111b2819ed_14 : Rule := ⟨"具体评估办法", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_fc111b2819ed_14 (e : Evidence) :
    review check_fc111b2819ed_14 e = .missing ↔ gap check_fc111b2819ed_14 e :=
  gap_iff check_fc111b2819ed_14 e
example : tests check_fc111b2819ed_14 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖北省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301840cbe179a7ef3
原文节选
第十六条（节选）　捐赠的全民健身设施，由受捐赠单位负责维护和管理。
办理管理主体
-/
def check_6b7b02789fb2_16 : Rule := ⟨"捐赠的全民健身设施，", "受捐赠单位", .administer, "负责维护和管理", false, false⟩
theorem rule_6b7b02789fb2_16 (e : Evidence) :
    review check_6b7b02789fb2_16 e = .missing ↔ gap check_6b7b02789fb2_16 e :=
  gap_iff check_6b7b02789fb2_16 e
example : tests check_6b7b02789fb2_16 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖北省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128921c7748bd
原文节选
第九条（节选）　公路建设、养护、管理和服务所需砂石场、土料场、生产用地等，由县级以上人民政府组织有关部门依法划定并办理土地使用、矿产开采、规划建设等有关手续。
组织实施主体
-/
def check_90ef4a6a5fc5_9 : Rule := ⟨"公路建设、养护、管理和服务所需砂石场、土料场、生产用地等，", "县级以上人民政府", .organize, "组织有关部门依法划定并办理土地使用、矿产开采、规划建设等有关手续", false, false⟩
theorem rule_90ef4a6a5fc5_9 (e : Evidence) :
    review check_90ef4a6a5fc5_9 e = .missing ↔ gap check_90ef4a6a5fc5_9 e :=
  gap_iff check_90ef4a6a5fc5_9 e
example : tests check_90ef4a6a5fc5_9 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖北省农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805de2c478b
原文节选
第九条（节选）　乡道、村道规划由县级人民政府交通主管部门协助乡（镇）人民政府编制，
制定编制主体
-/
def check_d1ff492bedb4_9 : Rule := ⟨"乡道、村道规划", "县级人民政府交通主管部门协助乡（镇）人民政府", .prepare, "编制", false, false⟩
theorem rule_d1ff492bedb4_9 (e : Evidence) :
    review check_d1ff492bedb4_9 e = .missing ↔ gap check_d1ff492bedb4_9 e :=
  gap_iff check_d1ff492bedb4_9 e
example : tests check_d1ff492bedb4_9 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖北省农村可再生能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040d44a3351fb
原文节选
第六条（节选）　农村可再生能源开发利用和建设的管理工作由县级以上人民政府农业农村主管部门具体负责，
办理管理主体
-/
def check_93db01053232_6 : Rule := ⟨"农村可再生能源开发利用和建设的管理工作", "县级以上人民政府农业农村主管部门", .administer, "具体负责", false, false⟩
theorem rule_93db01053232_6 (e : Evidence) :
    review check_93db01053232_6 e = .missing ↔ gap check_93db01053232_6 e :=
  gap_iff check_93db01053232_6 e
example : tests check_93db01053232_6 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖北省农村土地承包经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128118dcf5206
原文节选
第二十九条（节选）　具体办法由省人民政府另行制定。
制定编制主体
-/
def check_5f82e110aae9_29 : Rule := ⟨"具体办法", "省人民政府", .prepare, "制定", false, true⟩
theorem rule_5f82e110aae9_29 (e : Evidence) :
    review check_5f82e110aae9_29 e = .missing ↔ gap check_5f82e110aae9_29 e :=
  gap_iff check_5f82e110aae9_29 e
example : tests check_5f82e110aae9_29 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《湖北省分洪区安全建设与管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9df286f4abe
原文节选
第五条（节选）　市和县（市、区）行政区域内中小河流分洪区的分洪运用，由本级人民政府决定，
决定审批主体
-/
def check_65e679f0a48d_5 : Rule := ⟨"市和县（市、区）行政区域内中小河流分洪区的分洪运用，", "本级人民政府", .decide, "决定", false, false⟩
theorem rule_65e679f0a48d_5 (e : Evidence) :
    review check_65e679f0a48d_5 e = .missing ↔ gap check_65e679f0a48d_5 e :=
  gap_iff check_65e679f0a48d_5 e
example : tests check_65e679f0a48d_5 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖北省分洪区安全建设与管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9df286f4abe
原文节选
第二十五条（节选）　部队防守任务由省防汛指挥部门确定。
决定审批主体
-/
def check_65e679f0a48d_25 : Rule := ⟨"部队防守任务", "省防汛指挥部门", .decide, "确定", false, false⟩
theorem rule_65e679f0a48d_25 (e : Evidence) :
    review check_65e679f0a48d_25 e = .missing ↔ gap check_65e679f0a48d_25 e :=
  gap_iff check_65e679f0a48d_25 e
example : tests check_65e679f0a48d_25 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖北省分洪区安全建设与管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9df286f4abe
原文节选
第二十八条（节选）　重点分洪区内通往乡（镇）的转移公路（桥涵）应纳入县级交通部门发展规划，由交通部门和乡（镇）人民政府负责管理养护。
办理管理主体
-/
def check_65e679f0a48d_28 : Rule := ⟨"重点分洪区内通往乡（镇）的转移公路（桥涵）应纳入县级交通部门发展规划，", "交通部门和乡（镇）人民政府", .administer, "负责管理养护", false, false⟩
theorem rule_65e679f0a48d_28 (e : Evidence) :
    review check_65e679f0a48d_28 e = .missing ↔ gap check_65e679f0a48d_28 e :=
  gap_iff check_65e679f0a48d_28 e
example : tests check_65e679f0a48d_28 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖北省各级人民代表大会代表补选办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286395e5229c
原文节选
第十一条（节选）　补选的乡级人民代表大会代表，由本级代表资格审查委员会审查并确认其代表资格是否有效。
决定审批主体
-/
def check_c3099b1ff433_11 : Rule := ⟨"补选的乡级人民代表大会代表，", "本级代表资格审查委员会", .decide, "审查并确认其代表资格是否有效", false, false⟩
theorem rule_c3099b1ff433_11 (e : Evidence) :
    review check_c3099b1ff433_11 e = .missing ↔ gap check_c3099b1ff433_11 e :=
  gap_iff check_c3099b1ff433_11 e
example : tests check_c3099b1ff433_11 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖北省各级人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b95c1857bfd
原文节选
第十条（节选）　根据省长、市长、州长、县长、区长的提名，决定本级人民政府秘书长、厅长、局长、委员会主任等组成人员的任免，由本级人民政府报上一级人民政府备案。
办理管理主体
-/
def check_6d0701d9bc1f_10 : Rule := ⟨"根据省长、市长、州长、县长、区长的提名，决定本级人民政府秘书长、厅长、局长、委员会主任等组成人员的任免，", "本级人民政府报上一级人民政府", .administer, "备案", false, false⟩
theorem rule_6d0701d9bc1f_10 (e : Evidence) :
    review check_6d0701d9bc1f_10 e = .missing ↔ gap check_6d0701d9bc1f_10 e :=
  gap_iff check_6d0701d9bc1f_10 e
example : tests check_6d0701d9bc1f_10 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖北省各级人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b95c1857bfd
原文节选
第二十八条（节选）　决定代理检察长后，由本级人民检察院报经上一级人民检察院报该级人大常委会备案。
办理管理主体
-/
def check_6d0701d9bc1f_28 : Rule := ⟨"决定代理检察长后，", "本级人民检察院报经上一级人民检察院报该级人大常委会", .administer, "备案", false, false⟩
theorem rule_6d0701d9bc1f_28 (e : Evidence) :
    review check_6d0701d9bc1f_28 e = .missing ↔ gap check_6d0701d9bc1f_28 e :=
  gap_iff check_6d0701d9bc1f_28 e
example : tests check_6d0701d9bc1f_28 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖北省各级人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b95c1857bfd
原文节选
第四十八条（节选）　本级人民政府秘书长、厅长、局长、委员会主任等组成人员出缺时，省长、市长、州长、县长、区长一般在四个月内提请本级人大常委会决定任命人选，由本级人民政府报上一级人民政府备案。
办理管理主体
-/
def check_6d0701d9bc1f_48 : Rule := ⟨"本级人民政府秘书长、厅长、局长、委员会主任等组成人员出缺时，省长、市长、州长、县长、区长一般在四个月内提请本级人大常委会决定任命人选，", "本级人民政府报上一级人民政府", .administer, "备案", false, false⟩
theorem rule_6d0701d9bc1f_48 (e : Evidence) :
    review check_6d0701d9bc1f_48 e = .missing ↔ gap check_6d0701d9bc1f_48 e :=
  gap_iff check_6d0701d9bc1f_48 e
example : tests check_6d0701d9bc1f_48 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖北省土地管理实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857485c1698
原文节选
第七条（节选）　单位和个人依法使用的国有土地，由土地使用者向土地所在地的县以上土地行政主管部门提出土地登记申请，
制定编制主体
-/
def check_4631bcea6ac5_7 : Rule := ⟨"单位和个人依法使用的国有土地，", "土地使用者向土地所在地的县以上土地行政主管部门", .prepare, "提出土地登记申请", false, false⟩
theorem rule_4631bcea6ac5_7 (e : Evidence) :
    review check_4631bcea6ac5_7 e = .missing ↔ gap check_4631bcea6ac5_7 e :=
  gap_iff check_4631bcea6ac5_7 e
example : tests check_4631bcea6ac5_7 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖北省土地管理实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857485c1698
原文节选
第十条（节选）　县人民政府所在地镇和省人民政府授权省土地行政主管部门指定镇的土地利用总体规划，由镇人民政府编制，
制定编制主体
-/
def check_4631bcea6ac5_10 : Rule := ⟨"县人民政府所在地镇和省人民政府授权省土地行政主管部门指定镇的土地利用总体规划，", "镇人民政府", .prepare, "编制", false, false⟩
theorem rule_4631bcea6ac5_10 (e : Evidence) :
    review check_4631bcea6ac5_10 e = .missing ↔ gap check_4631bcea6ac5_10 e :=
  gap_iff check_4631bcea6ac5_10 e
example : tests check_4631bcea6ac5_10 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖北省土地管理实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857485c1698
原文节选
第十二条（节选）　土地利用年度计划（含农用地转用计划指标、耕地保有量计划指标、土地开发整理计划指标）申请和审批的具体办法由省人民政府另行制定。
制定编制主体
-/
def check_4631bcea6ac5_12 : Rule := ⟨"土地利用年度计划（含农用地转用计划指标、耕地保有量计划指标、土地开发整理计划指标）申请和审批的具体办法", "省人民政府", .prepare, "制定", false, true⟩
theorem rule_4631bcea6ac5_12 (e : Evidence) :
    review check_4631bcea6ac5_12 e = .missing ↔ gap check_4631bcea6ac5_12 e :=
  gap_iff check_4631bcea6ac5_12 e
example : tests check_4631bcea6ac5_12 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《湖北省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb295a9350cc4
原文节选
第四十八条（节选）　国有土地出让、划拨的，土壤环境质量状况评估和报备由自然资源主管部门负责。
办理管理主体
-/
def check_b306c911ce54_48 : Rule := ⟨"国有土地出让、划拨的，土壤环境质量状况评估和报备", "自然资源主管部门", .administer, "负责", false, false⟩
theorem rule_b306c911ce54_48 (e : Evidence) :
    review check_b306c911ce54_48 e = .missing ↔ gap check_b306c911ce54_48 e :=
  gap_iff check_b306c911ce54_48 e
example : tests check_b306c911ce54_48 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖北省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040cf54a14573
原文节选
第三十六条（节选）　跨行政区域的，由共同的上一级市容环卫主管部门确定。
决定审批主体
-/
def check_9cd7a1ce2d4c_36 : Rule := ⟨"跨行政区域的，", "共同的上一级市容环卫主管部门", .decide, "确定", false, false⟩
theorem rule_9cd7a1ce2d4c_36 (e : Evidence) :
    review check_9cd7a1ce2d4c_36 e = .missing ↔ gap check_9cd7a1ce2d4c_36 e :=
  gap_iff check_9cd7a1ce2d4c_36 e
example : tests check_9cd7a1ce2d4c_36 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖北省城镇供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cf87607d84
原文节选
第二十一条（节选）　城镇供水设施以结算水表为界，结算水表用水端以前的供水设施（含水表），由供水单位负责维护；
办理管理主体
-/
def check_8d89cff50cae_21 : Rule := ⟨"城镇供水设施以结算水表为界，结算水表用水端以前的供水设施（含水表），", "供水单位", .administer, "负责维护", false, false⟩
theorem rule_8d89cff50cae_21 (e : Evidence) :
    review check_8d89cff50cae_21 e = .missing ↔ gap check_8d89cff50cae_21 e :=
  gap_iff check_8d89cff50cae_21 e
example : tests check_8d89cff50cae_21 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖北省城镇供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cf87607d84
原文节选
第二十八条（节选）　特许经营实施办法由省人民政府制定。
制定编制主体
-/
def check_8d89cff50cae_28 : Rule := ⟨"特许经营实施办法", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_8d89cff50cae_28 (e : Evidence) :
    review check_8d89cff50cae_28 e = .missing ↔ gap check_8d89cff50cae_28 e :=
  gap_iff check_8d89cff50cae_28 e
example : tests check_8d89cff50cae_28 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖北省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cff0e77d93
原文节选
第八条（节选）　具体办法由省人民政府制定。
制定编制主体
-/
def check_5be3f7717b57_8 : Rule := ⟨"具体办法", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_5be3f7717b57_8 (e : Evidence) :
    review check_5be3f7717b57_8 e = .missing ↔ gap check_5be3f7717b57_8 e :=
  gap_iff check_5be3f7717b57_8 e
example : tests check_5be3f7717b57_8 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖北省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cff0e77d93
原文节选
第四十七条（节选）　高排放机动车、非道路移动机械目录由市人民政府制定。
制定编制主体
-/
def check_5be3f7717b57_47 : Rule := ⟨"高排放机动车、非道路移动机械目录", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_5be3f7717b57_47 (e : Evidence) :
    review check_5be3f7717b57_47 e = .missing ↔ gap check_5be3f7717b57_47 e :=
  gap_iff check_5be3f7717b57_47 e
example : tests check_5be3f7717b57_47 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖北省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cff0e77d93
原文节选
第四十九条（节选）　具体办法由省人民政府制定。
制定编制主体
-/
def check_5be3f7717b57_49 : Rule := ⟨"具体办法", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_5be3f7717b57_49 (e : Evidence) :
    review check_5be3f7717b57_49 e = .missing ↔ gap check_5be3f7717b57_49 e :=
  gap_iff check_5be3f7717b57_49 e
example : tests check_5be3f7717b57_49 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖北省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cff0e77d93
原文节选
第六十六条（节选）　具体办法由省人民政府制定。
制定编制主体
-/
def check_5be3f7717b57_66 : Rule := ⟨"具体办法", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_5be3f7717b57_66 (e : Evidence) :
    review check_5be3f7717b57_66 e = .missing ↔ gap check_5be3f7717b57_66 e :=
  gap_iff check_5be3f7717b57_66 e
example : tests check_5be3f7717b57_66 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖北省天然林保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040db841f5289
原文节选
第十五条（节选）　一级天然林和二级天然林的具体范围由省人民政府确定，
决定审批主体
-/
def check_a4ed74d30762_15 : Rule := ⟨"一级天然林和二级天然林的具体范围", "省人民政府", .decide, "确定", false, false⟩
theorem rule_a4ed74d30762_15 (e : Evidence) :
    review check_a4ed74d30762_15 e = .missing ↔ gap check_a4ed74d30762_15 e :=
  gap_iff check_a4ed74d30762_15 e
example : tests check_a4ed74d30762_15 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖北省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730efbbc0629f6
原文节选
第十四条（节选）　具体管理办法由省人民政府制定。
制定编制主体
-/
def check_baff3bd55a11_14 : Rule := ⟨"具体管理办法", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_baff3bd55a11_14 (e : Evidence) :
    review check_baff3bd55a11_14 e = .missing ↔ gap check_baff3bd55a11_14 e :=
  gap_iff check_baff3bd55a11_14 e
example : tests check_baff3bd55a11_14 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国会计法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e00bb363052b3
原文节选
第六条（节选）　会计委派的具体办法由省人民政府制定。
制定编制主体
-/
def check_b2205d435db5_6 : Rule := ⟨"会计委派的具体办法", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_b2205d435db5_6 (e : Evidence) :
    review check_b2205d435db5_6 e = .missing ↔ gap check_b2205d435db5_6 e :=
  gap_iff check_b2205d435db5_6 e
example : tests check_b2205d435db5_6 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128692a9927cc
原文节选
第四十二条（节选）　常务委员会会议在审议关于组织特定问题调查委员会的提议后，由主任会议提出关于组织特定问题调查委员会的决定草案以及调查委员会组成人员名单草案，
制定编制主体
-/
def check_7398f4c8ec8c_42 : Rule := ⟨"常务委员会会议在审议关于组织特定问题调查委员会的提议后，", "主任会议", .prepare, "提出关于组织特定问题调查委员会的决定草案以及调查委员会组成人员名单草案", false, false⟩
theorem rule_7398f4c8ec8c_42 (e : Evidence) :
    review check_7398f4c8ec8c_42 e = .missing ↔ gap check_7398f4c8ec8c_42 e :=
  gap_iff check_7398f4c8ec8c_42 e
example : tests check_7398f4c8ec8c_42 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802a96c4448
原文节选
第十五条（节选）　普通话水平测试等级证书由省语言文字工作办事机构颁发。
办理管理主体
-/
def check_bedfb3cb109e_15 : Rule := ⟨"普通话水平测试等级证书", "省语言文字工作办事机构", .administer, "颁发", false, false⟩
theorem rule_bedfb3cb109e_15 (e : Evidence) :
    review check_bedfb3cb109e_15 e = .missing ↔ gap check_bedfb3cb109e_15 e :=
  gap_iff check_bedfb3cb109e_15 e
example : tests check_bedfb3cb109e_15 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb251bc6c0924
原文节选
第十八条（节选）　居民委员会的办公用房，由当地人民政府统筹解决。
组织实施主体
-/
def check_8fce6ce59e44_18 : Rule := ⟨"居民委员会的办公用房，", "当地人民政府", .organize, "统筹解决", false, false⟩
theorem rule_8fce6ce59e44_18 (e : Evidence) :
    review check_8fce6ce59e44_18 e = .missing ↔ gap check_8fce6ce59e44_18 e :=
  gap_iff check_8fce6ce59e44_18 e
example : tests check_8fce6ce59e44_18 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb251bc6c0924
原文节选
第二十三条（节选）　具体办法由市、市辖区、县人民政府制定。
制定编制主体
-/
def check_8fce6ce59e44_23 : Rule := ⟨"具体办法", "市、市辖区、县人民政府", .prepare, "制定", false, false⟩
theorem rule_8fce6ce59e44_23 (e : Evidence) :
    review check_8fce6ce59e44_23 e = .missing ↔ gap check_8fce6ce59e44_23 e :=
  gap_iff check_8fce6ce59e44_23 e
example : tests check_8fce6ce59e44_23 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国城市房地产管理法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865e0d524b6
原文节选
第八条（节选）　对拟出让的土地，由市、县城市规划管理部门审查选址、布局及规划设计条件，
决定审批主体
-/
def check_fda55aeaff0f_8 : Rule := ⟨"对拟出让的土地，", "市、县城市规划管理部门", .decide, "审查选址、布局及规划设计条件", false, false⟩
theorem rule_fda55aeaff0f_8 (e : Evidence) :
    review check_fda55aeaff0f_8 e = .missing ↔ gap check_fda55aeaff0f_8 e :=
  gap_iff check_fda55aeaff0f_8 e
example : tests check_fda55aeaff0f_8 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864db7a23c6
原文节选
第十七条（节选）　具体批准权限、收取标准和管理办法由省教育行政部门另行规定。
制定编制主体
-/
def check_db3efb96d407_17 : Rule := ⟨"具体批准权限、收取标准和管理办法", "省教育行政部门", .prepare, "规定", false, true⟩
theorem rule_db3efb96d407_17 (e : Evidence) :
    review check_db3efb96d407_17 e = .missing ↔ gap check_db3efb96d407_17 e :=
  gap_iff check_db3efb96d407_17 e
example : tests check_db3efb96d407_17 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb133239e5c8f
原文节选
第六条（节选）　市、县级文物保护单位由本级人民政府核定公布，
决定审批主体
-/
def check_803b2cd5f430_6 : Rule := ⟨"市、县级文物保护单位", "本级人民政府", .decide, "核定公布", false, false⟩
theorem rule_803b2cd5f430_6 (e : Evidence) :
    review check_803b2cd5f430_6 e = .missing ↔ gap check_803b2cd5f430_6 e :=
  gap_iff check_803b2cd5f430_6 e
example : tests check_803b2cd5f430_6 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb133239e5c8f
原文节选
第十六条（节选）　因基本建设和生产建设需要而进行的考古调查、勘探、发掘，所需费用列入建设工程预算，由建设单位支付。
办理管理主体
-/
def check_803b2cd5f430_16 : Rule := ⟨"因基本建设和生产建设需要而进行的考古调查、勘探、发掘，所需费用列入建设工程预算，", "建设单位", .administer, "支付", false, false⟩
theorem rule_803b2cd5f430_16 (e : Evidence) :
    review check_803b2cd5f430_16 e = .missing ↔ gap check_803b2cd5f430_16 e :=
  gap_iff check_803b2cd5f430_16 e
example : tests check_803b2cd5f430_16 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb271854f0a56
原文节选
第三十二条（节选）　补贴的具体标准和办法，由县级人民政府制定。
制定编制主体
-/
def check_d83a689ed2cf_32 : Rule := ⟨"补贴的具体标准和办法，", "县级人民政府", .prepare, "制定", false, false⟩
theorem rule_d83a689ed2cf_32 (e : Evidence) :
    review check_d83a689ed2cf_32 e = .missing ↔ gap check_d83a689ed2cf_32 e :=
  gap_iff check_d83a689ed2cf_32 e
example : tests check_d83a689ed2cf_32 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040da15777e5e
原文节选
第九条（节选）　防洪、抗旱、治涝、灌溉、航运、供水、水力发电、竹木流放、渔业、水资源保护、水土保持、水环境、节约用水等专业规划，由县级以上人民政府有关部门依法编制，
制定编制主体
-/
def check_516d8b90dda1_9 : Rule := ⟨"防洪、抗旱、治涝、灌溉、航运、供水、水力发电、竹木流放、渔业、水资源保护、水土保持、水环境、节约用水等专业规划，", "县级以上人民政府有关部门", .prepare, "编制", true, false⟩
theorem rule_516d8b90dda1_9 (e : Evidence) :
    review check_516d8b90dda1_9 e = .missing ↔ gap check_516d8b90dda1_9 e :=
  gap_iff check_516d8b90dda1_9 e
example : tests check_516d8b90dda1_9 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .outside, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040da15777e5e
原文节选
第三十一条（节选）　实行计量收费和超定额累进加价制度，具体办法由省人民政府规定。
制定编制主体
-/
def check_516d8b90dda1_31 : Rule := ⟨"实行计量收费和超定额累进加价制度，具体办法", "省人民政府", .prepare, "规定", false, false⟩
theorem rule_516d8b90dda1_31 (e : Evidence) :
    review check_516d8b90dda1_31 e = .missing ↔ gap check_516d8b90dda1_31 e :=
  gap_iff check_516d8b90dda1_31 e
example : tests check_516d8b90dda1_31 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f68041e97
原文节选
第二十一条（节选）　矿山安全监察员由省安全生产监督管理部门考核任命，
办理管理主体
-/
def check_1b9e4bea41df_21 : Rule := ⟨"矿山安全监察员", "省安全生产监督管理部门", .administer, "考核任命", false, false⟩
theorem rule_1b9e4bea41df_21 (e : Evidence) :
    review check_1b9e4bea41df_21 e = .missing ↔ gap check_1b9e4bea41df_21 e :=
  gap_iff check_1b9e4bea41df_21 e
example : tests check_1b9e4bea41df_21 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f68041e97
原文节选
第二十五条（节选）　中央、省以及地、市、州属矿山企业由市、州人民政府有关部门组织调查；
组织实施主体
-/
def check_1b9e4bea41df_25 : Rule := ⟨"中央、省以及地、市、州属矿山企业", "市、州人民政府有关部门", .organize, "组织调查", false, false⟩
theorem rule_1b9e4bea41df_25 (e : Evidence) :
    review check_1b9e4bea41df_25 e = .missing ↔ gap check_1b9e4bea41df_25 e :=
  gap_iff check_1b9e4bea41df_25 e
example : tests check_1b9e4bea41df_25 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f68041e97
原文节选
第二十七条（节选）　触犯刑律应追究刑事责任的，由司法机关依法处理。
办理管理主体
-/
def check_1b9e4bea41df_27 : Rule := ⟨"触犯刑律应追究刑事责任的，", "司法机关", .administer, "处理", true, false⟩
theorem rule_1b9e4bea41df_27 (e : Evidence) :
    review check_1b9e4bea41df_27 e = .missing ↔ gap check_1b9e4bea41df_27 e :=
  gap_iff check_1b9e4bea41df_27 e
example : tests check_1b9e4bea41df_27 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .outside, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f68041e97
原文节选
第二十八条（节选）　矿山事故中因工伤残的人员，由安全生产监督管理部门办理伤残人员工伤证，
办理管理主体
-/
def check_1b9e4bea41df_28 : Rule := ⟨"矿山事故中因工伤残的人员，", "安全生产监督管理部门", .administer, "办理伤残人员工伤证", false, false⟩
theorem rule_1b9e4bea41df_28 (e : Evidence) :
    review check_1b9e4bea41df_28 e = .missing ↔ gap check_1b9e4bea41df_28 e :=
  gap_iff check_1b9e4bea41df_28 e
example : tests check_1b9e4bea41df_28 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286af44a2978
原文节选
第九条（节选）　设立高等职业学校由省人民政府审批，
决定审批主体
-/
def check_f1126cabf11c_9 : Rule := ⟨"设立高等职业学校", "省人民政府", .decide, "审批", false, false⟩
theorem rule_f1126cabf11c_9 (e : Evidence) :
    review check_f1126cabf11c_9 e = .missing ↔ gap check_f1126cabf11c_9 e :=
  gap_iff check_f1126cabf11c_9 e
example : tests check_f1126cabf11c_9 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e71832540d
原文节选
第三十九条（节选）　道路交通事故社会救助资金筹措、使用和管理的具体办法，由省人民政府规定。
制定编制主体
-/
def check_c95c89e21102_39 : Rule := ⟨"道路交通事故社会救助资金筹措、使用和管理的具体办法，", "省人民政府", .prepare, "规定", false, false⟩
theorem rule_c95c89e21102_39 (e : Evidence) :
    review check_c95c89e21102_39 e = .missing ↔ gap check_c95c89e21102_39 e :=
  gap_iff check_c95c89e21102_39 e
example : tests check_c95c89e21102_39 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb09471dc48c4
原文节选
第二十条（节选）　起捕标准由省野生动物行政主管部门制定。
制定编制主体
-/
def check_5354f9d80627_20 : Rule := ⟨"起捕标准", "省野生动物行政主管部门", .prepare, "制定", false, false⟩
theorem rule_5354f9d80627_20 (e : Evidence) :
    review check_5354f9d80627_20 e = .missing ↔ gap check_5354f9d80627_20 e :=
  gap_iff check_5354f9d80627_20 e
example : tests check_5354f9d80627_20 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9d00cc34a1b
原文节选
第十条（节选）　全省除涝治涝规划由省水行政主管部门制定。
制定编制主体
-/
def check_b04108c9d107_10 : Rule := ⟨"全省除涝治涝规划", "省水行政主管部门", .prepare, "制定", false, false⟩
theorem rule_b04108c9d107_10 (e : Evidence) :
    review check_b04108c9d107_10 e = .missing ↔ gap check_b04108c9d107_10 e :=
  gap_iff check_b04108c9d107_10 e
example : tests check_b04108c9d107_10 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9d00cc34a1b
原文节选
第十一条（节选）　其他中小河流的规划治导线由县级以上水行政主管部门拟定，
制定编制主体
-/
def check_b04108c9d107_11 : Rule := ⟨"其他中小河流的规划治导线", "县级以上水行政主管部门", .prepare, "拟定", false, false⟩
theorem rule_b04108c9d107_11 (e : Evidence) :
    review check_b04108c9d107_11 e = .missing ↔ gap check_b04108c9d107_11 e :=
  gap_iff check_b04108c9d107_11 e
example : tests check_b04108c9d107_11 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9d00cc34a1b
原文节选
第十七条（节选）　其具体办法由省人民政府制定。
制定编制主体
-/
def check_b04108c9d107_17 : Rule := ⟨"其具体办法", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_b04108c9d107_17 (e : Evidence) :
    review check_b04108c9d107_17 e = .missing ↔ gap check_b04108c9d107_17 e :=
  gap_iff check_b04108c9d107_17 e
example : tests check_b04108c9d107_17 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖北省居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03295694b1087
原文节选
第三十六条（节选）　新当选的居民委员会主任、副主任和委员由街道办事处颁发当选证书。
办理管理主体
-/
def check_a588f2b4c5d3_36 : Rule := ⟨"新当选的居民委员会主任、副主任和委员", "街道办事处", .administer, "颁发当选证书", false, false⟩
theorem rule_a588f2b4c5d3_36 (e : Evidence) :
    review check_a588f2b4c5d3_36 e = .missing ↔ gap check_a588f2b4c5d3_36 e :=
  gap_iff check_a588f2b4c5d3_36 e
example : tests check_a588f2b4c5d3_36 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖北省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601929eb253566568
原文节选
第十二条（节选）　工会劳动法律监督员由县级以上地方总工会负责培训，
办理管理主体
-/
def check_72726385ed4a_12 : Rule := ⟨"工会劳动法律监督员", "县级以上地方总工会", .administer, "负责培训", false, false⟩
theorem rule_72726385ed4a_12 (e : Evidence) :
    review check_72726385ed4a_12 e = .missing ↔ gap check_72726385ed4a_12 e :=
  gap_iff check_72726385ed4a_12 e
example : tests check_72726385ed4a_12 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖北省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d84b9c457106d
原文节选
第二十二条（节选）　征兵体格检查由征集地县级以上人民政府征兵办公室统一组织，
组织实施主体
-/
def check_968c326561c4_22 : Rule := ⟨"征兵体格检查", "征集地县级以上人民政府征兵办公室", .organize, "统一组织", false, false⟩
theorem rule_968c326561c4_22 (e : Evidence) :
    review check_968c326561c4_22 e = .missing ↔ gap check_968c326561c4_22 e :=
  gap_iff check_968c326561c4_22 e
example : tests check_968c326561c4_22 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖北省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d84b9c457106d
原文节选
第三十条（节选）　役前教育的时间、内容、方式以及相关保障措施等具体办法，由省人民政府征兵办公室制定。
制定编制主体
-/
def check_968c326561c4_30 : Rule := ⟨"役前教育的时间、内容、方式以及相关保障措施等具体办法，", "省人民政府征兵办公室", .prepare, "制定", false, false⟩
theorem rule_968c326561c4_30 (e : Evidence) :
    review check_968c326561c4_30 e = .missing ↔ gap check_968c326561c4_30 e :=
  gap_iff check_968c326561c4_30 e
example : tests check_968c326561c4_30 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖北省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804485145e5
原文节选
第四十条（节选）　志愿者参加志愿服务组织安排的志愿服务活动，对志愿服务对象造成损害的，由志愿服务组织依法承担民事责任；
办理管理主体
-/
def check_2ea001829bc1_40 : Rule := ⟨"志愿者参加志愿服务组织安排的志愿服务活动，对志愿服务对象造成损害的，", "志愿服务组织", .administer, "承担民事责任", true, false⟩
theorem rule_2ea001829bc1_40 (e : Evidence) :
    review check_2ea001829bc1_40 e = .missing ↔ gap check_2ea001829bc1_40 e :=
  gap_iff check_2ea001829bc1_40 e
example : tests check_2ea001829bc1_40 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .outside, .pending, .pending] := by rfl

/- 《湖北省抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d340da45b6
原文节选
第十五条（节选）　协商不成的，由上一级人民政府裁决。
决定审批主体
-/
def check_1adf542f1ca6_15 : Rule := ⟨"协商不成的，", "上一级人民政府", .decide, "裁决", false, false⟩
theorem rule_1adf542f1ca6_15 (e : Evidence) :
    review check_1adf542f1ca6_15 e = .missing ↔ gap check_1adf542f1ca6_15 e :=
  gap_iff check_1adf542f1ca6_15 e
example : tests check_1adf542f1ca6_15 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖北省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040daffd3463a
原文节选
第三十条（节选）　公路通车后，由县级以上人民政府交通运输主管部门负责路面（含路肩）以及公路附属设施的养护。
办理管理主体
-/
def check_8fea2cc63fca_30 : Rule := ⟨"公路通车后，", "县级以上人民政府交通运输主管部门", .administer, "负责路面（含路肩）以及公路附属设施的养护", false, false⟩
theorem rule_8fea2cc63fca_30 (e : Evidence) :
    review check_8fea2cc63fca_30 e = .missing ↔ gap check_8fea2cc63fca_30 e :=
  gap_iff check_8fea2cc63fca_30 e
example : tests check_8fea2cc63fca_30 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖北省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040db44ea7e7f
原文节选
第四十四条（节选）　具体考核和补偿办法由省人民政府制定。
制定编制主体
-/
def check_11584eabb1f8_44 : Rule := ⟨"具体考核和补偿办法", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_11584eabb1f8_44 (e : Evidence) :
    review check_11584eabb1f8_44 e = .missing ↔ gap check_11584eabb1f8_44 e :=
  gap_iff check_11584eabb1f8_44 e
example : tests check_11584eabb1f8_44 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖北省汉江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d18acc459d
原文节选
第八条（节选）　联席会议日常工作由省人民政府生态环境主管部门承担。
办理管理主体
-/
def check_c678db679fa1_8 : Rule := ⟨"联席会议日常工作", "省人民政府生态环境主管部门", .administer, "承担", false, false⟩
theorem rule_c678db679fa1_8 (e : Evidence) :
    review check_c678db679fa1_8 e = .missing ↔ gap check_c678db679fa1_8 e :=
  gap_iff check_c678db679fa1_8 e
example : tests check_c678db679fa1_8 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖北省汉江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d18acc459d
原文节选
第五十二条（节选）　汉江水域水电站、水库等水利工程坝址前的漂浮物和影响水环境的水生植物，由水利工程经营管理单位负责打捞。
办理管理主体
-/
def check_c678db679fa1_52 : Rule := ⟨"汉江水域水电站、水库等水利工程坝址前的漂浮物和影响水环境的水生植物，", "水利工程经营管理单位", .administer, "负责打捞", false, false⟩
theorem rule_c678db679fa1_52 (e : Evidence) :
    review check_c678db679fa1_52 e = .missing ↔ gap check_c678db679fa1_52 e :=
  gap_iff check_c678db679fa1_52 e
example : tests check_c678db679fa1_52 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖北省法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d33c01c6e
原文节选
第二十条（节选）　法制宣传教育实行考试、考核制度，其标准和具体实施办法由省人民政府另行规定。
制定编制主体
-/
def check_aee6523730c0_20 : Rule := ⟨"法制宣传教育实行考试、考核制度，其标准和具体实施办法", "省人民政府", .prepare, "规定", false, true⟩
theorem rule_aee6523730c0_20 (e : Evidence) :
    review check_aee6523730c0_20 e = .missing ↔ gap check_aee6523730c0_20 e :=
  gap_iff check_aee6523730c0_20 e
example : tests check_aee6523730c0_20 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《湖北省测绘管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c9f181bdd
原文节选
第十二条（节选）　县级以上人民政府测绘行政主管部门会同土地行政主管部门编制地籍测绘规划，由县级以上人民政府测绘行政主管部门组织管理规划的实施。
组织实施主体
-/
def check_ee0d4604dfa3_12 : Rule := ⟨"县级以上人民政府测绘行政主管部门会同土地行政主管部门编制地籍测绘规划，", "县级以上人民政府测绘行政主管部门", .organize, "组织管理规划的实施", false, false⟩
theorem rule_ee0d4604dfa3_12 (e : Evidence) :
    review check_ee0d4604dfa3_12 e = .missing ↔ gap check_ee0d4604dfa3_12 e :=
  gap_iff check_ee0d4604dfa3_12 e
example : tests check_ee0d4604dfa3_12 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖北省测绘管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c9f181bdd
原文节选
第二十一条（节选）　城镇及其他需建立相对独立的平面坐标系统的，由当地县级以上测绘行政主管部门审查，
决定审批主体
-/
def check_ee0d4604dfa3_21 : Rule := ⟨"城镇及其他需建立相对独立的平面坐标系统的，", "当地县级以上测绘行政主管部门", .decide, "审查", false, false⟩
theorem rule_ee0d4604dfa3_21 (e : Evidence) :
    review check_ee0d4604dfa3_21 e = .missing ↔ gap check_ee0d4604dfa3_21 e :=
  gap_iff check_ee0d4604dfa3_21 e
example : tests check_ee0d4604dfa3_21 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖北省测绘管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c9f181bdd
原文节选
第三十三条（节选）　永久性测量标志的保管、维护经费，按照不同等级实行分级负担，由各级人民政府财政部门审核列支。
决定审批主体
-/
def check_ee0d4604dfa3_33 : Rule := ⟨"永久性测量标志的保管、维护经费，按照不同等级实行分级负担，", "各级人民政府财政部门", .decide, "审核列支", false, false⟩
theorem rule_ee0d4604dfa3_33 (e : Evidence) :
    review check_ee0d4604dfa3_33 e = .missing ↔ gap check_ee0d4604dfa3_33 e :=
  gap_iff check_ee0d4604dfa3_33 e
example : tests check_ee0d4604dfa3_33 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖北省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86e7e6eb0d98
原文节选
第三十九条（节选）　所需经费，由组建单位承担。
办理管理主体
-/
def check_0292a1a33743_39 : Rule := ⟨"所需经费，", "组建单位", .administer, "承担", false, false⟩
theorem rule_0292a1a33743_39 (e : Evidence) :
    review check_0292a1a33743_39 e = .missing ↔ gap check_0292a1a33743_39 e :=
  gap_iff check_0292a1a33743_39 e
example : tests check_0292a1a33743_39 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖北省清江流域水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d4fe157e04
原文节选
第三十一条（节选）　清江水域综合枢纽坝址前的漂浮物和影响水生态环境的水生植物，由综合枢纽管理单位负责打捞。
办理管理主体
-/
def check_c29499afb362_31 : Rule := ⟨"清江水域综合枢纽坝址前的漂浮物和影响水生态环境的水生植物，", "综合枢纽管理单位", .administer, "负责打捞", false, false⟩
theorem rule_c29499afb362_31 (e : Evidence) :
    review check_c29499afb362_31 e = .missing ↔ gap check_c29499afb362_31 e :=
  gap_iff check_c29499afb362_31 e
example : tests check_c29499afb362_31 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖北省湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d218a045a2
原文节选
第六条（节选）　具体考核办法由省人民政府制定。
制定编制主体
-/
def check_a6386d3bf255_6 : Rule := ⟨"具体考核办法", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_a6386d3bf255_6 (e : Evidence) :
    review check_a6386d3bf255_6 e = .missing ↔ gap check_a6386d3bf255_6 e :=
  gap_iff check_a6386d3bf255_6 e
example : tests check_a6386d3bf255_6 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖北省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040cee3f04568
原文节选
第六条（节选）　爱卫会的日常工作由爱卫会办公室承担。
办理管理主体
-/
def check_9b9720f8ac2b_6 : Rule := ⟨"爱卫会的日常工作", "爱卫会办公室", .administer, "承担", false, false⟩
theorem rule_9b9720f8ac2b_6 (e : Evidence) :
    review check_9b9720f8ac2b_6 e = .missing ↔ gap check_9b9720f8ac2b_6 e :=
  gap_iff check_9b9720f8ac2b_6 e
example : tests check_9b9720f8ac2b_6 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖北省物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb2a4f2360dbd
原文节选
第二十条（节选）　首次业主大会会议的筹备经费根据物业区域规模、业主人数和建筑面积等因素确定，由建设单位承担；
办理管理主体
-/
def check_298c3d502484_20 : Rule := ⟨"首次业主大会会议的筹备经费根据物业区域规模、业主人数和建筑面积等因素确定，", "建设单位", .administer, "承担", false, false⟩
theorem rule_298c3d502484_20 (e : Evidence) :
    review check_298c3d502484_20 e = .missing ↔ gap check_298c3d502484_20 e :=
  gap_iff check_298c3d502484_20 e
example : tests check_298c3d502484_20 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖北省物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb2a4f2360dbd
原文节选
第四十二条（节选）　前期物业服务合同生效之日至物业交付之日的前期物业服务费用，由建设单位承担；
办理管理主体
-/
def check_298c3d502484_42 : Rule := ⟨"前期物业服务合同生效之日至物业交付之日的前期物业服务费用，", "建设单位", .administer, "承担", false, false⟩
theorem rule_298c3d502484_42 (e : Evidence) :
    review check_298c3d502484_42 e = .missing ↔ gap check_298c3d502484_42 e :=
  gap_iff check_298c3d502484_42 e
example : tests check_298c3d502484_42 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖北省电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ee52b4f3f
原文节选
第二十一条（节选）　城镇中心区电力设施建设所需电缆通道，由市政建设管理部门统筹建设。
组织实施主体
-/
def check_1bdfdbe77caf_21 : Rule := ⟨"城镇中心区电力设施建设所需电缆通道，", "市政建设管理部门", .organize, "统筹建设", false, false⟩
theorem rule_1bdfdbe77caf_21 (e : Evidence) :
    review check_1bdfdbe77caf_21 e = .missing ↔ gap check_1bdfdbe77caf_21 e :=
  gap_iff check_1bdfdbe77caf_21 e
example : tests check_1bdfdbe77caf_21 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖北省电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961492d5bd53fc
原文节选
第三十一条（节选）　具体层数等要求由县级以上人民政府规定。
制定编制主体
-/
def check_12ea15f0c5c4_31 : Rule := ⟨"具体层数等要求", "县级以上人民政府", .prepare, "规定", false, false⟩
theorem rule_12ea15f0c5c4_31 (e : Evidence) :
    review check_12ea15f0c5c4_31 e = .missing ↔ gap check_12ea15f0c5c4_31 e :=
  gap_iff check_12ea15f0c5c4_31 e
example : tests check_12ea15f0c5c4_31 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖北省畜牧条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040cfba074587
原文节选
第十七条（节选）　畜禽养殖场规模备案标准由省人民政府制定，
制定编制主体
-/
def check_84aaa05e14de_17 : Rule := ⟨"畜禽养殖场规模备案标准", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_84aaa05e14de_17 (e : Evidence) :
    review check_84aaa05e14de_17 e = .missing ↔ gap check_84aaa05e14de_17 e :=
  gap_iff check_84aaa05e14de_17 e
example : tests check_84aaa05e14de_17 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖北省畜牧条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040cfba074587
原文节选
第五十二条（节选）　畜禽屠宰管理办法由省人民政府制定。
制定编制主体
-/
def check_84aaa05e14de_52 : Rule := ⟨"畜禽屠宰管理办法", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_84aaa05e14de_52 (e : Evidence) :
    review check_84aaa05e14de_52 e = .missing ↔ gap check_84aaa05e14de_52 e :=
  gap_iff check_84aaa05e14de_52 e
example : tests check_84aaa05e14de_52 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖北省矿产资源开采管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a6aa619c9
原文节选
第二十三条（节选）　具体办法由省人民政府制定。
制定编制主体
-/
def check_5816917c217b_23 : Rule := ⟨"具体办法", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_5816917c217b_23 (e : Evidence) :
    review check_5816917c217b_23 e = .missing ↔ gap check_5816917c217b_23 e :=
  gap_iff check_5816917c217b_23 e
example : tests check_5816917c217b_23 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖北省矿产资源开采管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a6aa619c9
原文节选
第三十一条（节选）　采矿权权属纠纷，由有关地质矿产管理部门组织当事人协商解决；
组织实施主体
-/
def check_5816917c217b_31 : Rule := ⟨"采矿权权属纠纷，", "有关地质矿产管理部门", .organize, "组织当事人协商解决", false, false⟩
theorem rule_5816917c217b_31 (e : Evidence) :
    review check_5816917c217b_31 e = .missing ↔ gap check_5816917c217b_31 e :=
  gap_iff check_5816917c217b_31 e
example : tests check_5816917c217b_31 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖北省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128054bdd46e9
原文节选
第二十条（节选）　省人民政府设立科普奖励项目，并将其纳入省科学技术进步奖励范围，具体办法由省人民政府规定。
制定编制主体
-/
def check_b4ddbfb06af1_20 : Rule := ⟨"省人民政府设立科普奖励项目，并将其纳入省科学技术进步奖励范围，具体办法", "省人民政府", .prepare, "规定", false, false⟩
theorem rule_b4ddbfb06af1_20 (e : Evidence) :
    review check_b4ddbfb06af1_20 e = .missing ↔ gap check_b4ddbfb06af1_20 e :=
  gap_iff check_b4ddbfb06af1_20 e
example : tests check_b4ddbfb06af1_20 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖北省行政事业性国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee5dd7d5665e2
原文节选
第十五条（节选）　具体办法由省人民政府财政部门制定。
制定编制主体
-/
def check_c95021a4b8fc_15 : Rule := ⟨"具体办法", "省人民政府财政部门", .prepare, "制定", false, false⟩
theorem rule_c95021a4b8fc_15 (e : Evidence) :
    review check_c95021a4b8fc_15 e = .missing ↔ gap check_c95021a4b8fc_15 e :=
  gap_iff check_c95021a4b8fc_15 e
example : tests check_c95021a4b8fc_15 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖北省行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d2ec61c6a
原文节选
第十条（节选）　省垂直管理的行政执法机关的执法主体资格，由省人民政府登记，
办理管理主体
-/
def check_5c25e84629db_10 : Rule := ⟨"省垂直管理的行政执法机关的执法主体资格，", "省人民政府", .administer, "登记", false, false⟩
theorem rule_5c25e84629db_10 (e : Evidence) :
    review check_5c25e84629db_10 e = .missing ↔ gap check_5c25e84629db_10 e :=
  gap_iff check_5c25e84629db_10 e
example : tests check_5c25e84629db_10 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖北省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc29d57ea7
原文节选
第八条（节选）　具体办法由省人民政府制定。
制定编制主体
-/
def check_5dcb054b2bcb_8 : Rule := ⟨"具体办法", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_5dcb054b2bcb_8 (e : Evidence) :
    review check_5dcb054b2bcb_8 e = .missing ↔ gap check_5dcb054b2bcb_8 e :=
  gap_iff check_5dcb054b2bcb_8 e
example : tests check_5dcb054b2bcb_8 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖北省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811869951fe
原文节选
第二十六条（节选）　具体办法由省人民政府规定。
制定编制主体
-/
def check_2a344d7569b3_26 : Rule := ⟨"具体办法", "省人民政府", .prepare, "规定", false, false⟩
theorem rule_2a344d7569b3_26 (e : Evidence) :
    review check_2a344d7569b3_26 e = .missing ↔ gap check_2a344d7569b3_26 e :=
  gap_iff check_2a344d7569b3_26 e
example : tests check_2a344d7569b3_26 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖北省雷电灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb155d8aa63e8
原文节选
第二十四条（节选）　从事防雷装置检测的单位，出具虚假检测报告的，由县级以上气象主管机构责令改正，
责令改正主体
-/
def check_0be4e1b69f9a_24 : Rule := ⟨"从事防雷装置检测的单位，出具虚假检测报告的，", "县级以上气象主管机构", .orderCorrection, "责令改正", false, false⟩
theorem rule_0be4e1b69f9a_24 (e : Evidence) :
    review check_0be4e1b69f9a_24 e = .missing ↔ gap check_0be4e1b69f9a_24 e :=
  gap_iff check_0be4e1b69f9a_24 e
example : tests check_0be4e1b69f9a_24 =
    [.missing, .missing, .missing, .missing, .missing, .met, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖北省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811a4985220
原文节选
第四十六条（节选）　文化生态保护区跨两个以上县级行政区域的，由共同的上一级人民政府批准公布。
决定审批主体
-/
def check_2bdfbe7f95fd_46 : Rule := ⟨"文化生态保护区跨两个以上县级行政区域的，", "共同的上一级人民政府", .decide, "批准公布", false, false⟩
theorem rule_2bdfbe7f95fd_46 (e : Evidence) :
    review check_2bdfbe7f95fd_46 e = .missing ↔ gap check_2bdfbe7f95fd_46 e :=
  gap_iff check_2bdfbe7f95fd_46 e
example : tests check_2bdfbe7f95fd_46 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖北省预防和查处窃电行为条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280764974935
原文节选
第二十五条（节选）　制造窃电装置的，由质量技术监督部门责令停止违法行为，
责令改正主体
-/
def check_a86c08691218_25 : Rule := ⟨"制造窃电装置的，", "质量技术监督部门", .orderCorrection, "责令停止违法行为", false, false⟩
theorem rule_a86c08691218_25 (e : Evidence) :
    review check_a86c08691218_25 e = .missing ↔ gap check_a86c08691218_25 e :=
  gap_iff check_a86c08691218_25 e
example : tests check_a86c08691218_25 =
    [.missing, .missing, .missing, .missing, .missing, .met, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖北省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efc586a272fba
原文节选
第四条（节选）　省、市（州）、县（市、区）建立由平安建设主管机关负责，
办理管理主体
-/
def check_cfc90dae5a2f_4 : Rule := ⟨"省、市（州）、县（市、区）建立", "平安建设主管机关", .administer, "负责", false, false⟩
theorem rule_cfc90dae5a2f_4 (e : Evidence) :
    review check_cfc90dae5a2f_4 e = .missing ↔ gap check_cfc90dae5a2f_4 e :=
  gap_iff check_cfc90dae5a2f_4 e
example : tests check_cfc90dae5a2f_4 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湖北省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d117157dad
原文节选
第八条（节选）　设立省级风景名胜区，由县级以上人民政府提出申请，
制定编制主体
-/
def check_bb41621a16cb_8 : Rule := ⟨"设立省级风景名胜区，", "县级以上人民政府", .prepare, "提出申请", false, false⟩
theorem rule_bb41621a16cb_8 (e : Evidence) :
    review check_bb41621a16cb_8 e = .missing ↔ gap check_bb41621a16cb_8 e :=
  gap_iff check_bb41621a16cb_8 e
example : tests check_bb41621a16cb_8 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《神农架国家公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040dc70db52a1
原文节选
第八条（节选）　国家公园管理机构权力清单和责任清单由省人民政府制定。
制定编制主体
-/
def check_c51764d30e3d_8 : Rule := ⟨"国家公园管理机构权力清单和责任清单", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_c51764d30e3d_8 (e : Evidence) :
    review check_c51764d30e3d_8 e = .missing ↔ gap check_c51764d30e3d_8 e :=
  gap_iff check_c51764d30e3d_8 e
example : tests check_c51764d30e3d_8 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《神农架国家公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040dc70db52a1
原文节选
第四十一条（节选）　神农架国家公园门票由国家公园管理机构负责管理，
办理管理主体
-/
def check_c51764d30e3d_41 : Rule := ⟨"神农架国家公园门票", "国家公园管理机构", .administer, "负责管理", false, false⟩
theorem rule_c51764d30e3d_41 (e : Evidence) :
    review check_c51764d30e3d_41 e = .missing ↔ gap check_c51764d30e3d_41 e :=
  gap_iff check_c51764d30e3d_41 e
example : tests check_c51764d30e3d_41 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
