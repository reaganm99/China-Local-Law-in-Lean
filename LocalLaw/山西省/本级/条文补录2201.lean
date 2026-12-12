import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《山西省不设区的市和市辖区人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817b338069017b37d26446067b
原文节选
第十二条（节选）　人大街道工委的工作经费，列入不设区的市、市辖区的财政预算，由常务委员会统筹安排。
组织实施主体
-/
def check_0a8363e350aa_12 : Rule := ⟨"人大街道工委的工作经费，列入不设区的市、市辖区的财政预算，", "常务委员会", .organize, "统筹安排", false, false⟩
theorem rule_0a8363e350aa_12 (e : Evidence) :
    review check_0a8363e350aa_12 e = .missing ↔ gap check_0a8363e350aa_12 e :=
  gap_iff check_0a8363e350aa_12 e
example : tests check_0a8363e350aa_12 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山西省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a9e20c973ff
原文节选
第二十条（节选）　选举办法由乡镇人民代表大会决定。
决定审批主体
-/
def check_adb3eff7335a_20 : Rule := ⟨"选举办法", "乡镇人民代表大会", .decide, "决定", false, false⟩
theorem rule_adb3eff7335a_20 (e : Evidence) :
    review check_adb3eff7335a_20 e = .missing ↔ gap check_adb3eff7335a_20 e :=
  gap_iff check_adb3eff7335a_20 e
example : tests check_adb3eff7335a_20 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山西省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a9e20c973ff
原文节选
第四十五条（节选）　乡镇人民代表大会代表的具体名额，由县级人民代表大会常务委员会依法确定。
决定审批主体
-/
def check_adb3eff7335a_45 : Rule := ⟨"乡镇人民代表大会代表的具体名额，", "县级人民代表大会常务委员会", .decide, "确定", true, false⟩
theorem rule_adb3eff7335a_45 (e : Evidence) :
    review check_adb3eff7335a_45 e = .missing ↔ gap check_adb3eff7335a_45 e :=
  gap_iff check_adb3eff7335a_45 e
example : tests check_adb3eff7335a_45 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .pending, .met, .outside, .pending, .pending] := by rfl

/- 《山西省人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941a979b7465f5
原文节选
第十六条（节选）　实施人工影响天气作业，由县级以上气象主管机构向飞行管制部门提出空域和作业时限申请，
制定编制主体
-/
def check_996a88de39fe_16 : Rule := ⟨"实施人工影响天气作业，", "县级以上气象主管机构向飞行管制部门", .prepare, "提出空域和作业时限申请", false, false⟩
theorem rule_996a88de39fe_16 (e : Evidence) :
    review check_996a88de39fe_16 e = .missing ↔ gap check_996a88de39fe_16 e :=
  gap_iff check_996a88de39fe_16 e
example : tests check_996a88de39fe_16 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山西省人民代表大会代表建议、批评和意见的提出和处理办法》
https://flk.npc.gov.cn/detail?id=ff8081817b338e72017b37db7c1f083a
原文节选
第十八条（节选）　代表在省人民代表大会闭会期间提出的建议、批评和意见，由人事代表工作委员会受理，
办理管理主体
-/
def check_3cdd77cc9c63_18 : Rule := ⟨"代表在省人民代表大会闭会期间提出的建议、批评和意见，", "人事代表工作委员会", .administer, "受理", false, false⟩
theorem rule_3cdd77cc9c63_18 (e : Evidence) :
    review check_3cdd77cc9c63_18 e = .missing ↔ gap check_3cdd77cc9c63_18 e :=
  gap_iff check_3cdd77cc9c63_18 e
example : tests check_3cdd77cc9c63_18 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山西省人民代表大会及其常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892b2c0494f
原文节选
第十二条（节选）　常务委员会通过的重大事项的决议、决定，由常务委员会发布公告予以公布。
公告发布主体
-/
def check_d67a9f2765f5_12 : Rule := ⟨"常务委员会通过的重大事项的决议、决定，", "常务委员会", .publish, "发布公告予以公布", false, false⟩
theorem rule_d67a9f2765f5_12 (e : Evidence) :
    review check_d67a9f2765f5_12 e = .missing ↔ gap check_d67a9f2765f5_12 e :=
  gap_iff check_d67a9f2765f5_12 e
example : tests check_d67a9f2765f5_12 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山西省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff80818189611b810189967719ac6396
原文节选
第三条（节选）　常务委员会人事任免的具体工作，由人事代表工作委员会承担。
办理管理主体
-/
def check_8e9e37f1adf5_3 : Rule := ⟨"常务委员会人事任免的具体工作，", "人事代表工作委员会", .administer, "承担", false, false⟩
theorem rule_8e9e37f1adf5_3 (e : Evidence) :
    review check_8e9e37f1adf5_3 e = .missing ↔ gap check_8e9e37f1adf5_3 e :=
  gap_iff check_8e9e37f1adf5_3 e
example : tests check_8e9e37f1adf5_3 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山西省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff80818189611b810189967719ac6396
原文节选
第十三条（节选）　人事代表工作委员会对提请的人事任免案材料是否完整准确、是否符合规定要求等进行初步审查，并向主任会议报告审查情况，由主任会议决定提交常务委员会会议审议。
决定审批主体
-/
def check_8e9e37f1adf5_13 : Rule := ⟨"人事代表工作委员会对提请的人事任免案材料是否完整准确、是否符合规定要求等进行初步审查，并向主任会议报告审查情况，", "主任会议", .decide, "决定提交常务委员会会议审议", false, false⟩
theorem rule_8e9e37f1adf5_13 (e : Evidence) :
    review check_8e9e37f1adf5_13 e = .missing ↔ gap check_8e9e37f1adf5_13 e :=
  gap_iff check_8e9e37f1adf5_13 e
example : tests check_8e9e37f1adf5_13 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山西省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff80818189611b810189967719ac6396
原文节选
第二十一条（节选）　常务委员会决定任免、任免、批准任免的地方国家机关工作人员名单和撤职、接受辞职的决定，由常务委员会公布。
公告发布主体
-/
def check_8e9e37f1adf5_21 : Rule := ⟨"常务委员会决定任免、任免、批准任免的地方国家机关工作人员名单和撤职、接受辞职的决定，", "常务委员会", .publish, "公布", false, false⟩
theorem rule_8e9e37f1adf5_21 (e : Evidence) :
    review check_8e9e37f1adf5_21 e = .missing ↔ gap check_8e9e37f1adf5_21 e :=
  gap_iff check_8e9e37f1adf5_21 e
example : tests check_8e9e37f1adf5_21 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山西省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc99d9e3396d
原文节选
第八条（节选）　常务委员会会议的日程由主任会议决定。
决定审批主体
-/
def check_b7c33371cae0_8 : Rule := ⟨"常务委员会会议的日程", "主任会议", .decide, "决定", false, false⟩
theorem rule_b7c33371cae0_8 (e : Evidence) :
    review check_b7c33371cae0_8 e = .missing ↔ gap check_b7c33371cae0_8 e :=
  gap_iff check_b7c33371cae0_8 e
example : tests check_b7c33371cae0_8 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e2c7b60683e6b
原文节选
第二十条（节选）　全体会议设旁听席，旁听人员名单由常务委员会主任会议确定。
决定审批主体
-/
def check_0e2a86c0d302_20 : Rule := ⟨"全体会议设旁听席，旁听人员名单", "常务委员会主任会议", .decide, "确定", false, false⟩
theorem rule_0e2a86c0d302_20 (e : Evidence) :
    review check_0e2a86c0d302_20 e = .missing ↔ gap check_0e2a86c0d302_20 e :=
  gap_iff check_0e2a86c0d302_20 e
example : tests check_0e2a86c0d302_20 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山西省人民防空工程建设条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb015382f408e
原文节选
第八条（节选）　用于医疗救护、物资储备等的专用工程，由有关部门和单位负责投资建设；
办理管理主体
-/
def check_ca579b765dad_8 : Rule := ⟨"用于医疗救护、物资储备等的专用工程，", "有关部门和单位", .administer, "负责投资建设", false, false⟩
theorem rule_ca579b765dad_8 (e : Evidence) :
    review check_ca579b765dad_8 e = .missing ↔ gap check_ca579b765dad_8 e :=
  gap_iff check_ca579b765dad_8 e
example : tests check_ca579b765dad_8 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山西省人民防空工程建设条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb015382f408e
原文节选
第十五条（节选）　易地建设费的收缴和管理办法由省人民政府制定。
制定编制主体
-/
def check_ca579b765dad_15 : Rule := ⟨"易地建设费的收缴和管理办法", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_ca579b765dad_15 (e : Evidence) :
    review check_ca579b765dad_15 e = .missing ↔ gap check_ca579b765dad_15 e :=
  gap_iff check_ca579b765dad_15 e
example : tests check_ca579b765dad_15 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山西省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802a194443f
原文节选
第九条（节选）　区域、行业集体协商的企业方协商代表，由区域、行业企业代表组织确定；
决定审批主体
-/
def check_fa111cf5f5b2_9 : Rule := ⟨"区域、行业集体协商的企业方协商代表，", "区域、行业企业代表组织", .decide, "确定", false, false⟩
theorem rule_fa111cf5f5b2_9 (e : Evidence) :
    review check_fa111cf5f5b2_9 e = .missing ↔ gap check_fa111cf5f5b2_9 e :=
  gap_iff check_fa111cf5f5b2_9 e
example : tests check_fa111cf5f5b2_9 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山西省企业投资项目承诺制规定》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b6f2f8bb011f
原文节选
第十四条（节选）　具体办法由省人民政府制定。
制定编制主体
-/
def check_b55ef44ffe1b_14 : Rule := ⟨"具体办法", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_b55ef44ffe1b_14 (e : Evidence) :
    review check_b55ef44ffe1b_14 e = .missing ↔ gap check_b55ef44ffe1b_14 e :=
  gap_iff check_b55ef44ffe1b_14 e
example : tests check_b55ef44ffe1b_14 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山西省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128150b7455b8
原文节选
第三十八条（节选）　集体合同双方在集体合同签订、履行和变更时，损害国家利益的，由劳动行政部门责令改正，
责令改正主体
-/
def check_ba35a0ef2261_38 : Rule := ⟨"集体合同双方在集体合同签订、履行和变更时，损害国家利益的，", "劳动行政部门", .orderCorrection, "责令改正", false, false⟩
theorem rule_ba35a0ef2261_38 (e : Evidence) :
    review check_ba35a0ef2261_38 e = .missing ↔ gap check_ba35a0ef2261_38 e :=
  gap_iff check_ba35a0ef2261_38 e
example : tests check_ba35a0ef2261_38 =
    [.missing, .missing, .missing, .missing, .missing, .met, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山西省传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4d978cad2f0f
原文节选
第九条（节选）　山西省传统村落申报认定办法，由省人民政府制定。
制定编制主体
-/
def check_21c924dc56f4_9 : Rule := ⟨"山西省传统村落申报认定办法，", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_21c924dc56f4_9 (e : Evidence) :
    review check_21c924dc56f4_9 e = .missing ↔ gap check_21c924dc56f4_9 e :=
  gap_iff check_21c924dc56f4_9 e
example : tests check_21c924dc56f4_9 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山西省传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4d978cad2f0f
原文节选
第十条（节选）　山西省传统村落保护发展规划编制的具体要求，由省人民政府制定。
制定编制主体
-/
def check_21c924dc56f4_10 : Rule := ⟨"山西省传统村落保护发展规划编制的具体要求，", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_21c924dc56f4_10 (e : Evidence) :
    review check_21c924dc56f4_10 e = .missing ↔ gap check_21c924dc56f4_10 e :=
  gap_iff check_21c924dc56f4_10 e
example : tests check_21c924dc56f4_10 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山西省传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4d978cad2f0f
原文节选
第十七条（节选）　传统建筑由县级以上人民政府住房和城乡建设主管部门认定，
决定审批主体
-/
def check_21c924dc56f4_17 : Rule := ⟨"传统建筑", "县级以上人民政府住房和城乡建设主管部门", .decide, "认定", false, false⟩
theorem rule_21c924dc56f4_17 (e : Evidence) :
    review check_21c924dc56f4_17 e = .missing ↔ gap check_21c924dc56f4_17 e :=
  gap_iff check_21c924dc56f4_17 e
example : tests check_21c924dc56f4_17 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山西省体育发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192e1c5839b0bbf
原文节选
第四十七条（节选）　捐赠的全民健身场地设施，由受捐赠单位负责管理和维护。
办理管理主体
-/
def check_87760d182a8a_47 : Rule := ⟨"捐赠的全民健身场地设施，", "受捐赠单位", .administer, "负责管理和维护", false, false⟩
theorem rule_87760d182a8a_47 (e : Evidence) :
    review check_87760d182a8a_47 e = .missing ↔ gap check_87760d182a8a_47 e :=
  gap_iff check_87760d182a8a_47 e
example : tests check_87760d182a8a_47 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山西省供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e814e6586141e
原文节选
第十八条（节选）　新建房屋未交付的，热费由建设单位承担；
办理管理主体
-/
def check_e238e6cd1021_18 : Rule := ⟨"新建房屋未交付的，热费", "建设单位", .administer, "承担", false, false⟩
theorem rule_e238e6cd1021_18 (e : Evidence) :
    review check_e238e6cd1021_18 e = .missing ↔ gap check_e238e6cd1021_18 e :=
  gap_iff check_e238e6cd1021_18 e
example : tests check_e238e6cd1021_18 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山西省供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e814e6586141e
原文节选
第十九条（节选）　对城镇低收入困难家庭和其他需要特殊照顾的家庭，政府给予采暖热费补贴，具体补贴办法由设区的市、县级人民政府制定。
制定编制主体
-/
def check_e238e6cd1021_19 : Rule := ⟨"对城镇低收入困难家庭和其他需要特殊照顾的家庭，政府给予采暖热费补贴，具体补贴办法", "设区的市、县级人民政府", .prepare, "制定", false, false⟩
theorem rule_e238e6cd1021_19 (e : Evidence) :
    review check_e238e6cd1021_19 e = .missing ↔ gap check_e238e6cd1021_19 e :=
  gap_iff check_e238e6cd1021_19 e
example : tests check_e238e6cd1021_19 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山西省促进雁门关农牧交错带发展条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172df1a77a7141f
原文节选
第十六条（节选）　禁牧、轮牧、休牧的范围和期限，由县（市、区）人民政府确定并公告。
决定审批主体
-/
def check_a060a236c9e1_16 : Rule := ⟨"禁牧、轮牧、休牧的范围和期限，", "县（市、区）人民政府", .decide, "确定并公告", false, false⟩
theorem rule_a060a236c9e1_16 (e : Evidence) :
    review check_a060a236c9e1_16 e = .missing ↔ gap check_a060a236c9e1_16 e :=
  gap_iff check_a060a236c9e1_16 e
example : tests check_a060a236c9e1_16 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山西省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a32e18cc244da
原文节选
第二十二条（节选）　具体办法由省人民政府制定。
制定编制主体
-/
def check_9b896986ddf7_22 : Rule := ⟨"具体办法", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_9b896986ddf7_22 (e : Evidence) :
    review check_9b896986ddf7_22 e = .missing ↔ gap check_9b896986ddf7_22 e :=
  gap_iff check_9b896986ddf7_22 e
example : tests check_9b896986ddf7_22 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山西省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a32e18cc244da
原文节选
第二十三条（节选）　从事主要农作物杂交种子及其亲本种子的生产经营的，以及符合国务院农业农村主管部门规定条件的实行选育生产经营相结合的农作物种子企业的农作物种子生产经营许可证，由省人民政府农业农村主管部门核发。
办理管理主体
-/
def check_9b896986ddf7_23 : Rule := ⟨"从事主要农作物杂交种子及其亲本种子的生产经营的，以及符合国务院农业农村主管部门规定条件的实行选育生产经营相结合的农作物种子企业的农作物种子生产经营许可证，", "省人民政府农业农村主管部门", .administer, "核发", false, false⟩
theorem rule_9b896986ddf7_23 (e : Evidence) :
    review check_9b896986ddf7_23 e = .missing ↔ gap check_9b896986ddf7_23 e :=
  gap_iff check_9b896986ddf7_23 e
example : tests check_9b896986ddf7_23 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山西省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ddf437130
原文节选
第十七条（节选）　历史文化保护区由县级以上人民政府确定并公布。
决定审批主体
-/
def check_19d203796cb7_17 : Rule := ⟨"历史文化保护区", "县级以上人民政府", .decide, "确定并公布", false, false⟩
theorem rule_19d203796cb7_17 (e : Evidence) :
    review check_19d203796cb7_17 e = .missing ↔ gap check_19d203796cb7_17 e :=
  gap_iff check_19d203796cb7_17 e
example : tests check_19d203796cb7_17 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山西省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818197ef4d950197f843f3292346
原文节选
第六条（节选）　在县、不设区的市、市辖区、乡、镇进行直接选举期间，省、设区的市的人民代表大会常务委员会设立选举工作机构，其组成人员由本级人民代表大会常务委员会决定。
决定审批主体
-/
def check_4d4f4eb0ccae_6 : Rule := ⟨"在县、不设区的市、市辖区、乡、镇进行直接选举期间，省、设区的市的人民代表大会常务委员会设立选举工作机构，其组成人员", "本级人民代表大会常务委员会", .decide, "决定", false, false⟩
theorem rule_4d4f4eb0ccae_6 (e : Evidence) :
    review check_4d4f4eb0ccae_6 e = .missing ↔ gap check_4d4f4eb0ccae_6 e :=
  gap_iff check_4d4f4eb0ccae_6 e
example : tests check_4d4f4eb0ccae_6 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山西省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818197ef4d950197f843f3292346
原文节选
第六十一条（节选）　补选的时间、方式等，由常务委员会和乡、镇人民代表大会主席团决定。
决定审批主体
-/
def check_4d4f4eb0ccae_61 : Rule := ⟨"补选的时间、方式等，", "常务委员会和乡、镇人民代表大会主席团", .decide, "决定", false, false⟩
theorem rule_4d4f4eb0ccae_61 (e : Evidence) :
    review check_4d4f4eb0ccae_61 e = .missing ↔ gap check_4d4f4eb0ccae_61 e :=
  gap_iff check_4d4f4eb0ccae_61 e
example : tests check_4d4f4eb0ccae_61 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山西省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2a1392193
原文节选
第二十四条（节选）　具体办法由设区的市、县（市、区）人民政府规定。
制定编制主体
-/
def check_26b4a3b2de48_24 : Rule := ⟨"具体办法", "设区的市、县（市、区）人民政府", .prepare, "规定", false, false⟩
theorem rule_26b4a3b2de48_24 (e : Evidence) :
    review check_26b4a3b2de48_24 e = .missing ↔ gap check_26b4a3b2de48_24 e :=
  gap_iff check_26b4a3b2de48_24 e
example : tests check_26b4a3b2de48_24 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山西省土地整治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff393c4076
原文节选
第八条（节选）　开发未确定土地使用权的国有未利用土地的，依法由县级以上人民政府批准。
决定审批主体
-/
def check_eda67111f45a_8 : Rule := ⟨"开发未确定土地使用权的国有未利用土地的，依法", "县级以上人民政府", .decide, "批准", false, false⟩
theorem rule_eda67111f45a_8 (e : Evidence) :
    review check_eda67111f45a_8 e = .missing ↔ gap check_eda67111f45a_8 e :=
  gap_iff check_eda67111f45a_8 e
example : tests check_eda67111f45a_8 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山西省土地整治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff393c4076
原文节选
第十一条（节选）　使用自筹资金和其他民间资本进行土地整治的规模，由县（市、区）人民政府确定标准。
决定审批主体
-/
def check_eda67111f45a_11 : Rule := ⟨"使用自筹资金和其他民间资本进行土地整治的规模，", "县（市、区）人民政府", .decide, "确定标准", false, false⟩
theorem rule_eda67111f45a_11 (e : Evidence) :
    review check_eda67111f45a_11 e = .missing ↔ gap check_eda67111f45a_11 e :=
  gap_iff check_eda67111f45a_11 e
example : tests check_eda67111f45a_11 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山西省土地整治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff393c4076
原文节选
第二十三条（节选）　协商不成的，由县（市、区）人民政府依法处理。
办理管理主体
-/
def check_eda67111f45a_23 : Rule := ⟨"协商不成的，", "县（市、区）人民政府", .administer, "处理", true, false⟩
theorem rule_eda67111f45a_23 (e : Evidence) :
    review check_eda67111f45a_23 e = .missing ↔ gap check_eda67111f45a_23 e :=
  gap_iff check_eda67111f45a_23 e
example : tests check_eda67111f45a_23 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .outside, .pending, .pending] := by rfl

/- 《山西省土地整治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff393c4076
原文节选
第三十二条（节选）　使用自筹资金整治土地形成的新增耕地指标，由县（市、区）人民政府管理。
办理管理主体
-/
def check_eda67111f45a_32 : Rule := ⟨"使用自筹资金整治土地形成的新增耕地指标，", "县（市、区）人民政府", .administer, "管理", false, false⟩
theorem rule_eda67111f45a_32 (e : Evidence) :
    review check_eda67111f45a_32 e = .missing ↔ gap check_eda67111f45a_32 e :=
  gap_iff check_eda67111f45a_32 e
example : tests check_eda67111f45a_32 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189611b8101898c0d2c7813c4
原文节选
第三十四条（节选）　省人民代表大会制定的法规，由大会主席团发布公告予以公布。
公告发布主体
-/
def check_5801dd930fe3_34 : Rule := ⟨"省人民代表大会制定的法规，", "大会主席团", .publish, "发布公告予以公布", false, false⟩
theorem rule_5801dd930fe3_34 (e : Evidence) :
    review check_5801dd930fe3_34 e = .missing ↔ gap check_5801dd930fe3_34 e :=
  gap_iff check_5801dd930fe3_34 e
example : tests check_5801dd930fe3_34 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189611b8101898c0d2c7813c4
原文节选
第六十二条（节选）　省人民代表大会常务委员会制定的法规和对法规作出的立法解释，由常务委员会发布公告予以公布。
公告发布主体
-/
def check_5801dd930fe3_62 : Rule := ⟨"省人民代表大会常务委员会制定的法规和对法规作出的立法解释，", "常务委员会", .publish, "发布公告予以公布", false, false⟩
theorem rule_5801dd930fe3_62 (e : Evidence) :
    review check_5801dd930fe3_62 e = .missing ↔ gap check_5801dd930fe3_62 e :=
  gap_iff check_5801dd930fe3_62 e
example : tests check_5801dd930fe3_62 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189611b8101898c0d2c7813c4
原文节选
第六十七条（节选）　报请批准的法规，由省人民代表大会常务委员会主任会议决定列入常务委员会会议议程。
决定审批主体
-/
def check_5801dd930fe3_67 : Rule := ⟨"报请批准的法规，", "省人民代表大会常务委员会主任会议", .decide, "决定列入常务委员会会议议程", false, false⟩
theorem rule_5801dd930fe3_67 (e : Evidence) :
    review check_5801dd930fe3_67 e = .missing ↔ gap check_5801dd930fe3_67 e :=
  gap_iff check_5801dd930fe3_67 e
example : tests check_5801dd930fe3_67 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189611b8101898c0d2c7813c4
原文节选
第一百零一条（节选）　设区的市的法规案的提出、审议和表决程序，由本级人民代表大会规定。
制定编制主体
-/
def check_5801dd930fe3_101 : Rule := ⟨"设区的市的法规案的提出、审议和表决程序，", "本级人民代表大会", .prepare, "规定", false, false⟩
theorem rule_5801dd930fe3_101 (e : Evidence) :
    review check_5801dd930fe3_101 e = .missing ↔ gap check_5801dd930fe3_101 e :=
  gap_iff check_5801dd930fe3_101 e
example : tests check_5801dd930fe3_101 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山西省城乡垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ccd42158b0587
原文节选
第十七条（节选）　本省推行生活垃圾分类制度，具体办法由省人民政府制定。
制定编制主体
-/
def check_87fdbc05e6f0_17 : Rule := ⟨"本省推行生活垃圾分类制度，具体办法", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_87fdbc05e6f0_17 (e : Evidence) :
    review check_87fdbc05e6f0_17 e = .missing ↔ gap check_87fdbc05e6f0_17 e :=
  gap_iff check_87fdbc05e6f0_17 e
example : tests check_87fdbc05e6f0_17 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山西省城乡居民补充养老保险条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177cdb8638d4ff6
原文节选
第四条（节选）　缴费档次标准由省人民政府规定。
制定编制主体
-/
def check_215eb8c8f34a_4 : Rule := ⟨"缴费档次标准", "省人民政府", .prepare, "规定", false, false⟩
theorem rule_215eb8c8f34a_4 (e : Evidence) :
    review check_215eb8c8f34a_4 e = .missing ↔ gap check_215eb8c8f34a_4 e :=
  gap_iff check_215eb8c8f34a_4 e
example : tests check_215eb8c8f34a_4 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f01d85a83e67
原文节选
第六条（节选）　大气污染防治实行目标责任制和考核评价制度，由省人民政府制定考核办法。
制定编制主体
-/
def check_224eedd27f0b_6 : Rule := ⟨"大气污染防治实行目标责任制和考核评价制度，", "省人民政府", .prepare, "制定考核办法", false, false⟩
theorem rule_224eedd27f0b_6 (e : Evidence) :
    review check_224eedd27f0b_6 e = .missing ↔ gap check_224eedd27f0b_6 e :=
  gap_iff check_224eedd27f0b_6 e
example : tests check_224eedd27f0b_6 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山西省女职工劳动保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff47034084
原文节选
第二十条（节选）　未参加生育保险或欠缴生育保险费的女职工，按照女职工产假前工资标准由用人单位支付。
办理管理主体
-/
def check_3dd6d638f74d_20 : Rule := ⟨"未参加生育保险或欠缴生育保险费的女职工，按照女职工产假前工资标准", "用人单位", .administer, "支付", false, false⟩
theorem rule_3dd6d638f74d_20 (e : Evidence) :
    review check_3dd6d638f74d_20 e = .missing ↔ gap check_3dd6d638f74d_20 e :=
  gap_iff check_3dd6d638f74d_20 e
example : tests check_3dd6d638f74d_20 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860fc1742e412c
原文节选
第三十条（节选）　具体办法由省人民政府制定。
制定编制主体
-/
def check_d5ea0dcba52e_30 : Rule := ⟨"具体办法", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_d5ea0dcba52e_30 (e : Evidence) :
    review check_d5ea0dcba52e_30 e = .missing ↔ gap check_d5ea0dcba52e_30 e :=
  gap_iff check_d5ea0dcba52e_30 e
example : tests check_d5ea0dcba52e_30 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860fc1742e412c
原文节选
第六十九条（节选）　事故应急救援、调查处理和伤亡赔偿的费用，由发生生产安全事故的生产经营单位承担，
办理管理主体
-/
def check_d5ea0dcba52e_69 : Rule := ⟨"事故应急救援、调查处理和伤亡赔偿的费用，", "发生生产安全事故的生产经营单位", .administer, "承担", false, false⟩
theorem rule_d5ea0dcba52e_69 (e : Evidence) :
    review check_d5ea0dcba52e_69 e = .missing ↔ gap check_d5ea0dcba52e_69 e :=
  gap_iff check_d5ea0dcba52e_69 e
example : tests check_d5ea0dcba52e_69 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山西省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b4710e83f09
原文节选
第二十三条（节选）　教师的补充实行公开招聘，由县级以上人民政府教育行政部门组织实施，
组织实施主体
-/
def check_2a9cad52974b_23 : Rule := ⟨"教师的补充实行公开招聘，", "县级以上人民政府教育行政部门", .organize, "组织实施", false, false⟩
theorem rule_2a9cad52974b_23 (e : Evidence) :
    review check_2a9cad52974b_23 e = .missing ↔ gap check_2a9cad52974b_23 e :=
  gap_iff check_2a9cad52974b_23 e
example : tests check_2a9cad52974b_23 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山西省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281507ff55b4
原文节选
第四十四条（节选）　本办法具体应用中的问题，由省人民政府负责解释。
办理管理主体
-/
def check_eee1ab8ac9ee_44 : Rule := ⟨"本办法具体应用中的问题，", "省人民政府", .administer, "负责解释", false, false⟩
theorem rule_eee1ab8ac9ee_44 (e : Evidence) :
    review check_eee1ab8ac9ee_44 e = .missing ↔ gap check_eee1ab8ac9ee_44 e :=
  gap_iff check_eee1ab8ac9ee_44 e
example : tests check_eee1ab8ac9ee_44 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山西省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f49fec1867a76
原文节选
第二十五条（节选）　具体办法由省人民政府制定。
制定编制主体
-/
def check_fee73ff7866d_25 : Rule := ⟨"具体办法", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_fee73ff7866d_25 (e : Evidence) :
    review check_fee73ff7866d_25 e = .missing ↔ gap check_fee73ff7866d_25 e :=
  gap_iff check_fee73ff7866d_25 e
example : tests check_fee73ff7866d_25 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f847252957562
原文节选
第十三条（节选）　具体办法由省人民政府制定。
制定编制主体
-/
def check_d2a70db78af1_13 : Rule := ⟨"具体办法", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_d2a70db78af1_13 (e : Evidence) :
    review check_d2a70db78af1_13 e = .missing ↔ gap check_d2a70db78af1_13 e :=
  gap_iff check_d2a70db78af1_13 e
example : tests check_d2a70db78af1_13 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f847252957562
原文节选
第二十一条（节选）　国有建设用地使用权出让、国有土地租赁等，由设区的市、县（市）人民政府依法组织实施，
组织实施主体
-/
def check_d2a70db78af1_21 : Rule := ⟨"国有建设用地使用权出让、国有土地租赁等，", "设区的市、县（市）人民政府", .organize, "组织实施", true, false⟩
theorem rule_d2a70db78af1_21 (e : Evidence) :
    review check_d2a70db78af1_21 e = .missing ↔ gap check_d2a70db78af1_21 e :=
  gap_iff check_d2a70db78af1_21 e
example : tests check_d2a70db78af1_21 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .pending, .met, .outside, .pending, .pending] := by rfl

/- 《山西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f847252957562
原文节选
第三十六条（节选）　农村宅基地面积具体标准由省人民政府制定。
制定编制主体
-/
def check_d2a70db78af1_36 : Rule := ⟨"农村宅基地面积具体标准", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_d2a70db78af1_36 (e : Evidence) :
    review check_d2a70db78af1_36 e = .missing ↔ gap check_d2a70db78af1_36 e :=
  gap_iff check_d2a70db78af1_36 e
example : tests check_d2a70db78af1_36 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山西省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4e0fd3504
原文节选
第六条（节选）　居民会议通过的居民公约和作出的决议，由居民委员会监督执行。
办理管理主体
-/
def check_01a905e14c02_6 : Rule := ⟨"居民会议通过的居民公约和作出的决议，", "居民委员会", .administer, "监督执行", false, false⟩
theorem rule_01a905e14c02_6 (e : Evidence) :
    review check_01a905e14c02_6 e = .missing ↔ gap check_01a905e14c02_6 e :=
  gap_iff check_01a905e14c02_6 e
example : tests check_01a905e14c02_6 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山西省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4e0fd3504
原文节选
第九条（节选）　具体选举方法，由当地人民政府及其街道办事处决定。
决定审批主体
-/
def check_01a905e14c02_9 : Rule := ⟨"具体选举方法，", "当地人民政府及其街道办事处", .decide, "决定", false, false⟩
theorem rule_01a905e14c02_9 (e : Evidence) :
    review check_01a905e14c02_9 e = .missing ↔ gap check_01a905e14c02_9 e :=
  gap_iff check_01a905e14c02_9 e
example : tests check_01a905e14c02_9 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山西省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4e0fd3504
原文节选
第十五条（节选）　补选和撤换居民委员会主任、副主任，由当地人民政府及其街道办事处组织进行。
组织实施主体
-/
def check_01a905e14c02_15 : Rule := ⟨"补选和撤换居民委员会主任、副主任，", "当地人民政府及其街道办事处", .organize, "组织进行", false, false⟩
theorem rule_01a905e14c02_15 (e : Evidence) :
    review check_01a905e14c02_15 e = .missing ↔ gap check_01a905e14c02_15 e :=
  gap_iff check_01a905e14c02_15 e
example : tests check_01a905e14c02_15 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山西省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4e0fd3504
原文节选
第二十六条（节选）　本办法具体应用中的问题，由省人民政府民政主管部门负责解释。
办理管理主体
-/
def check_01a905e14c02_26 : Rule := ⟨"本办法具体应用中的问题，", "省人民政府民政主管部门", .administer, "负责解释", false, false⟩
theorem rule_01a905e14c02_26 (e : Evidence) :
    review check_01a905e14c02_26 e = .missing ↔ gap check_01a905e14c02_26 e :=
  gap_iff check_01a905e14c02_26 e
example : tests check_01a905e14c02_26 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山西省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5889c35bf
原文节选
第三十二条（节选）　山区学校的划定由县级人民政府提出意见，
制定编制主体
-/
def check_5f6d882f3b18_32 : Rule := ⟨"山区学校的划定", "县级人民政府", .prepare, "提出意见", false, false⟩
theorem rule_5f6d882f3b18_32 (e : Evidence) :
    review check_5f6d882f3b18_32 e = .missing ↔ gap check_5f6d882f3b18_32 e :=
  gap_iff check_5f6d882f3b18_32 e
example : tests check_5f6d882f3b18_32 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山西省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5889c35bf
原文节选
第三十三条（节选）　本办法具体应用中的问题由省教育行政部门负责解释。
办理管理主体
-/
def check_5f6d882f3b18_33 : Rule := ⟨"本办法具体应用中的问题", "省教育行政部门", .administer, "负责解释", false, false⟩
theorem rule_5f6d882f3b18_33 (e : Evidence) :
    review check_5f6d882f3b18_33 e = .missing ↔ gap check_5f6d882f3b18_33 e :=
  gap_iff check_5f6d882f3b18_33 e
example : tests check_5f6d882f3b18_33 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山西省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f046fc253f4b
原文节选
第三十六条（节选）　乡（镇）人民政府及其工作人员干预依法属于村民自治范围内的事项的，由县（市、区）人民政府责令改正。
责令改正主体
-/
def check_496b186005d9_36 : Rule := ⟨"乡（镇）人民政府及其工作人员干预依法属于村民自治范围内的事项的，", "县（市、区）人民政府", .orderCorrection, "责令改正", false, false⟩
theorem rule_496b186005d9_36 (e : Evidence) :
    review check_496b186005d9_36 e = .missing ↔ gap check_496b186005d9_36 e :=
  gap_iff check_496b186005d9_36 e
example : tests check_496b186005d9_36 =
    [.missing, .missing, .missing, .missing, .missing, .met, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山西省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d028f97d7543d
原文节选
第四十七条（节选）　本办法具体应用中的问题，由省人民政府负责解释。
办理管理主体
-/
def check_06e6f8ea9e51_47 : Rule := ⟨"本办法具体应用中的问题，", "省人民政府", .administer, "负责解释", false, false⟩
theorem rule_06e6f8ea9e51_47 (e : Evidence) :
    review check_06e6f8ea9e51_47 e = .missing ↔ gap check_06e6f8ea9e51_47 e :=
  gap_iff check_06e6f8ea9e51_47 e
example : tests check_06e6f8ea9e51_47 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山西省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01927552761f4504
原文节选
第五条（节选）　本省行政区域内水域的渔业，按照行政区划由县级以上人民政府渔业行政主管部门监督管理；
办理管理主体
-/
def check_5926530a6f55_5 : Rule := ⟨"本省行政区域内水域的渔业，按照行政区划", "县级以上人民政府渔业行政主管部门", .administer, "监督管理", false, false⟩
theorem rule_5926530a6f55_5 (e : Evidence) :
    review check_5926530a6f55_5 e = .missing ↔ gap check_5926530a6f55_5 e :=
  gap_iff check_5926530a6f55_5 e
example : tests check_5926530a6f55_5 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山西省实施《中华人民共和国高等教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ae841245304
原文节选
第三十四条（节选）　具体办法由省人民政府制定。
制定编制主体
-/
def check_ebe976809862_34 : Rule := ⟨"具体办法", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_ebe976809862_34 (e : Evidence) :
    review check_ebe976809862_34 e = .missing ↔ gap check_ebe976809862_34 e :=
  gap_iff check_ebe976809862_34 e
example : tests check_ebe976809862_34 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山西省开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1c3768eec3f40
原文节选
第九条（节选）　设立省级开发区，由设区的市人民政府向省人民政府提出申请，
制定编制主体
-/
def check_ce976d69f611_9 : Rule := ⟨"设立省级开发区，", "设区的市人民政府向省人民政府", .prepare, "提出申请", false, false⟩
theorem rule_ce976d69f611_9 (e : Evidence) :
    review check_ce976d69f611_9 e = .missing ↔ gap check_ce976d69f611_9 e :=
  gap_iff check_ce976d69f611_9 e
example : tests check_ce976d69f611_9 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山西省开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1c3768eec3f40
原文节选
第十条（节选）　省级开发区拟升级为国家级开发区的，由设区的市人民政府向省人民政府提出申请，
制定编制主体
-/
def check_ce976d69f611_10 : Rule := ⟨"省级开发区拟升级为国家级开发区的，", "设区的市人民政府向省人民政府", .prepare, "提出申请", false, false⟩
theorem rule_ce976d69f611_10 (e : Evidence) :
    review check_ce976d69f611_10 e = .missing ↔ gap check_ce976d69f611_10 e :=
  gap_iff check_ce976d69f611_10 e
example : tests check_ce976d69f611_10 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山西省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0f1f28dc462e
原文节选
第十七条（节选）　征兵体格检查由征集地县级以上人民政府征兵办公室统一组织，
组织实施主体
-/
def check_a825328a09d5_17 : Rule := ⟨"征兵体格检查", "征集地县级以上人民政府征兵办公室", .organize, "统一组织", false, false⟩
theorem rule_a825328a09d5_17 (e : Evidence) :
    review check_a825328a09d5_17 e = .missing ↔ gap check_a825328a09d5_17 e :=
  gap_iff check_a825328a09d5_17 e
example : tests check_a825328a09d5_17 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山西省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f0197f890bb952553
原文节选
第十六条（节选）　省级、设区的市级和县级文物保护单位的保护规划由本级人民政府批准并公布实施。
决定审批主体
-/
def check_b8ccdbd0218a_16 : Rule := ⟨"省级、设区的市级和县级文物保护单位的保护规划", "本级人民政府", .decide, "批准并公布实施", false, false⟩
theorem rule_b8ccdbd0218a_16 (e : Evidence) :
    review check_b8ccdbd0218a_16 e = .missing ↔ gap check_b8ccdbd0218a_16 e :=
  gap_iff check_b8ccdbd0218a_16 e
example : tests check_b8ccdbd0218a_16 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山西省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f0197f890bb952553
原文节选
第二十一条（节选）　非国有不可移动文物修缮、保养的具体办法，由省人民政府制定。
制定编制主体
-/
def check_b8ccdbd0218a_21 : Rule := ⟨"非国有不可移动文物修缮、保养的具体办法，", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_b8ccdbd0218a_21 (e : Evidence) :
    review check_b8ccdbd0218a_21 e = .missing ↔ gap check_b8ccdbd0218a_21 e :=
  gap_iff check_b8ccdbd0218a_21 e
example : tests check_b8ccdbd0218a_21 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山西省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f0190391b03a52919
原文节选
第五十一条（节选）　义务教育的教学工作由教育行政部门负责组织实施，
办理管理主体
-/
def check_cb49d8ffcad8_51 : Rule := ⟨"义务教育的教学工作", "教育行政部门", .administer, "负责组织实施", false, false⟩
theorem rule_cb49d8ffcad8_51 (e : Evidence) :
    review check_cb49d8ffcad8_51 e = .missing ↔ gap check_cb49d8ffcad8_51 e :=
  gap_iff check_cb49d8ffcad8_51 e
example : tests check_cb49d8ffcad8_51 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山西省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287c99543828
原文节选
第五十三条（节选）　村民委员会成员的罢免、辞职、职务终止和补选结果，由村民委员会报乡（镇）人民政府和县（市、区）人民政府民政部门备案。
办理管理主体
-/
def check_f0dd1ae32a6b_53 : Rule := ⟨"村民委员会成员的罢免、辞职、职务终止和补选结果，", "村民委员会报乡（镇）人民政府和县（市、区）人民政府民政部门", .administer, "备案", false, false⟩
theorem rule_f0dd1ae32a6b_53 (e : Evidence) :
    review check_f0dd1ae32a6b_53 e = .missing ↔ gap check_f0dd1ae32a6b_53 e :=
  gap_iff check_f0dd1ae32a6b_53 e
example : tests check_f0dd1ae32a6b_53 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山西省林木种子条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a14272f4b6784
原文节选
第十四条（节选）　省直国有林管理局的林木种子生产经营许可证由省林业和草原主管部门核发。
办理管理主体
-/
def check_a376b6d26471_14 : Rule := ⟨"省直国有林管理局的林木种子生产经营许可证", "省林业和草原主管部门", .administer, "核发", false, false⟩
theorem rule_a376b6d26471_14 (e : Evidence) :
    review check_a376b6d26471_14 e = .missing ↔ gap check_a376b6d26471_14 e :=
  gap_iff check_a376b6d26471_14 e
example : tests check_a376b6d26471_14 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山西省标准化条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a70084bf2402
原文节选
第三十八条（节选）　县级以上人民政府有关行政主管部门在标准制定、实施过程中发生争议的，由同级标准化行政主管部门组织协商；
组织实施主体
-/
def check_53ed42c2849c_38 : Rule := ⟨"县级以上人民政府有关行政主管部门在标准制定、实施过程中发生争议的，", "同级标准化行政主管部门", .organize, "组织协商", false, false⟩
theorem rule_53ed42c2849c_38 (e : Evidence) :
    review check_53ed42c2849c_38 e = .missing ↔ gap check_53ed42c2849c_38 e :=
  gap_iff check_53ed42c2849c_38 e
example : tests check_53ed42c2849c_38 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山西省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810ca175132
原文节选
第二十二条（节选）　具体办法由省人民政府制定。
制定编制主体
-/
def check_1f7b732711b3_22 : Rule := ⟨"具体办法", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_1f7b732711b3_22 (e : Evidence) :
    review check_1f7b732711b3_22 e = .missing ↔ gap check_1f7b732711b3_22 e :=
  gap_iff check_1f7b732711b3_22 e
example : tests check_1f7b732711b3_22 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山西省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d11055e4a
原文节选
第三十条（节选）　具体办法由省人民政府制定。
制定编制主体
-/
def check_fe8bf1208709_30 : Rule := ⟨"具体办法", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_fe8bf1208709_30 (e : Evidence) :
    review check_fe8bf1208709_30 e = .missing ↔ gap check_fe8bf1208709_30 e :=
  gap_iff check_fe8bf1208709_30 e
example : tests check_fe8bf1208709_30 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山西省水工程管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280726de48ec
原文节选
第九条（节选）　村属水工程管理人员，由村民委员会确定，
决定审批主体
-/
def check_3de1d05ccfc0_9 : Rule := ⟨"村属水工程管理人员，", "村民委员会", .decide, "确定", false, false⟩
theorem rule_3de1d05ccfc0_9 (e : Evidence) :
    review check_3de1d05ccfc0_9 e = .missing ↔ gap check_3de1d05ccfc0_9 e :=
  gap_iff check_3de1d05ccfc0_9 e
example : tests check_3de1d05ccfc0_9 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山西省水工程管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280726de48ec
原文节选
第二十条（节选）　水工程管理范围和保护范围的标准，由省人民政府规定。
制定编制主体
-/
def check_3de1d05ccfc0_20 : Rule := ⟨"水工程管理范围和保护范围的标准，", "省人民政府", .prepare, "规定", false, false⟩
theorem rule_3de1d05ccfc0_20 (e : Evidence) :
    review check_3de1d05ccfc0_20 e = .missing ↔ gap check_3de1d05ccfc0_20 e :=
  gap_iff check_3de1d05ccfc0_20 e
example : tests check_3de1d05ccfc0_20 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山西省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f88a10281cd9
原文节选
第四十二条（节选）　设区的市、县（市、区）饮用水水源保护区的划定，由有关设区的市、县（市、区）人民政府提出划定方案，
制定编制主体
-/
def check_13905b1b4cad_42 : Rule := ⟨"设区的市、县（市、区）饮用水水源保护区的划定，", "有关设区的市、县（市、区）人民政府", .prepare, "提出划定方案", false, false⟩
theorem rule_13905b1b4cad_42 (e : Evidence) :
    review check_13905b1b4cad_42 e = .missing ↔ gap check_13905b1b4cad_42 e :=
  gap_iff check_13905b1b4cad_42 e
example : tests check_13905b1b4cad_42 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山西省水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192754e351244ae
原文节选
第七条（节选）　专业规划由县级以上人民政府有关部门依法编制，
制定编制主体
-/
def check_1afa8a0a96d5_7 : Rule := ⟨"专业规划", "县级以上人民政府有关部门", .prepare, "编制", true, false⟩
theorem rule_1afa8a0a96d5_7 (e : Evidence) :
    review check_1afa8a0a96d5_7 e = .missing ↔ gap check_1afa8a0a96d5_7 e :=
  gap_iff check_1afa8a0a96d5_7 e
example : tests check_1afa8a0a96d5_7 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .outside, .pending, .pending] := by rfl

/- 《山西省水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192754e351244ae
原文节选
第八条（节选）　专业规划由省人民政府有关部门编制，
制定编制主体
-/
def check_1afa8a0a96d5_8 : Rule := ⟨"专业规划", "省人民政府有关部门", .prepare, "编制", false, false⟩
theorem rule_1afa8a0a96d5_8 (e : Evidence) :
    review check_1afa8a0a96d5_8 e = .missing ↔ gap check_1afa8a0a96d5_8 e :=
  gap_iff check_1afa8a0a96d5_8 e
example : tests check_1afa8a0a96d5_8 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山西省永久性生态公益林保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017d0295123957e9
原文节选
第二十五条（节选）　永久性生态公益林保护资金主要用于经济补偿、管护劳务、小型设施设备、监督检查和评价监测等方面的支出，具体办法由省人民政府制定。
制定编制主体
-/
def check_52ff6c746df4_25 : Rule := ⟨"永久性生态公益林保护资金主要用于经济补偿、管护劳务、小型设施设备、监督检查和评价监测等方面的支出，具体办法", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_52ff6c746df4_25 (e : Evidence) :
    review check_52ff6c746df4_25 e = .missing ↔ gap check_52ff6c746df4_25 e :=
  gap_iff check_52ff6c746df4_25 e
example : tests check_52ff6c746df4_25 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山西省汾河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eafe17c793b99
原文节选
第十六条（节选）　具体办法由省人民政府制定。
制定编制主体
-/
def check_65a5093646bd_16 : Rule := ⟨"具体办法", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_65a5093646bd_16 (e : Evidence) :
    review check_65a5093646bd_16 e = .missing ↔ gap check_65a5093646bd_16 e :=
  gap_iff check_65a5093646bd_16 e
example : tests check_65a5093646bd_16 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山西省汾河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829a7096c83
原文节选
第四十条（节选）　具体办法由省人民政府制定。
制定编制主体
-/
def check_900383ee45fc_40 : Rule := ⟨"具体办法", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_900383ee45fc_40 (e : Evidence) :
    review check_900383ee45fc_40 e = .missing ↔ gap check_900383ee45fc_40 e :=
  gap_iff check_900383ee45fc_40 e
example : tests check_900383ee45fc_40 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山西省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a630a77e4529e
原文节选
第六条（节选）　汾河、桑干河、滹沱河、漳河、沁河，以及其他跨设区的市河流的重要河段，由省人民政府水行政主管部门实施管理；
组织实施主体
-/
def check_5fd285067b00_6 : Rule := ⟨"汾河、桑干河、滹沱河、漳河、沁河，以及其他跨设区的市河流的重要河段，", "省人民政府水行政主管部门", .organize, "实施管理", false, false⟩
theorem rule_5fd285067b00_6 (e : Evidence) :
    review check_5fd285067b00_6 e = .missing ↔ gap check_5fd285067b00_6 e :=
  gap_iff check_5fd285067b00_6 e
example : tests check_5fd285067b00_6 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山西省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a91794273a6
原文节选
第二十三条（节选）　法律援助机构组织办理法律援助案件确有困难的，经主管机关报请上一级司法行政部门批准，由上一级司法行政部门协调相关法律援助机构办理。
组织实施主体
-/
def check_5b0efa5aada2_23 : Rule := ⟨"法律援助机构组织办理法律援助案件确有困难的，经主管机关报请上一级司法行政部门批准，", "上一级司法行政部门", .organize, "协调相关法律援助机构办理", false, false⟩
theorem rule_5b0efa5aada2_23 (e : Evidence) :
    review check_5b0efa5aada2_23 e = .missing ↔ gap check_5b0efa5aada2_23 e :=
  gap_iff check_5b0efa5aada2_23 e
example : tests check_5b0efa5aada2_23 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山西省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196adf5aba039f1
原文节选
第十七条（节选）　城市消防车通道的建设和维护由市政工程主管部门组织实施。
组织实施主体
-/
def check_926a84e4ae54_17 : Rule := ⟨"城市消防车通道的建设和维护", "市政工程主管部门", .organize, "组织实施", false, false⟩
theorem rule_926a84e4ae54_17 (e : Evidence) :
    review check_926a84e4ae54_17 e = .missing ↔ gap check_926a84e4ae54_17 e :=
  gap_iff check_926a84e4ae54_17 e
example : tests check_926a84e4ae54_17 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山西省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196adf5aba039f1
原文节选
第二十条（节选）　建设工程施工现场的消防安全由施工单位负责。
办理管理主体
-/
def check_926a84e4ae54_20 : Rule := ⟨"建设工程施工现场的消防安全", "施工单位", .administer, "负责", false, false⟩
theorem rule_926a84e4ae54_20 (e : Evidence) :
    review check_926a84e4ae54_20 e = .missing ↔ gap check_926a84e4ae54_20 e :=
  gap_iff check_926a84e4ae54_20 e
example : tests check_926a84e4ae54_20 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山西省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196adf5aba039f1
原文节选
第四十六条（节选）　单位专职消防队的经费由组建单位保障。
办理管理主体
-/
def check_926a84e4ae54_46 : Rule := ⟨"单位专职消防队的经费", "组建单位", .administer, "保障", false, false⟩
theorem rule_926a84e4ae54_46 (e : Evidence) :
    review check_926a84e4ae54_46 e = .missing ↔ gap check_926a84e4ae54_46 e :=
  gap_iff check_926a84e4ae54_46 e
example : tests check_926a84e4ae54_46 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山西省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831c9c47224d8
原文节选
第十条（节选）　县级湿地面积总量管控目标由设区的市人民政府确定。
决定审批主体
-/
def check_fc7b5e9e58a3_10 : Rule := ⟨"县级湿地面积总量管控目标", "设区的市人民政府", .decide, "确定", false, false⟩
theorem rule_fc7b5e9e58a3_10 (e : Evidence) :
    review check_fc7b5e9e58a3_10 e = .missing ↔ gap check_fc7b5e9e58a3_10 e :=
  gap_iff check_fc7b5e9e58a3_10 e
example : tests check_fc7b5e9e58a3_10 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山西省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831c9c47224d8
原文节选
第十四条（节选）　列入省级重要湿地建议名录的湿地信息，由县级人民政府确认；
决定审批主体
-/
def check_fc7b5e9e58a3_14 : Rule := ⟨"列入省级重要湿地建议名录的湿地信息，", "县级人民政府", .decide, "确认", false, false⟩
theorem rule_fc7b5e9e58a3_14 (e : Evidence) :
    review check_fc7b5e9e58a3_14 e = .missing ↔ gap check_fc7b5e9e58a3_14 e :=
  gap_iff check_fc7b5e9e58a3_14 e
example : tests check_fc7b5e9e58a3_14 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山西省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831c9c47224d8
原文节选
第二十四条（节选）　申报省级湿地公园，由设区的市人民政府向省人民政府林业草原主管部门提出申请。
制定编制主体
-/
def check_fc7b5e9e58a3_24 : Rule := ⟨"申报省级湿地公园，", "设区的市人民政府向省人民政府林业草原主管部门", .prepare, "提出申请", false, false⟩
theorem rule_fc7b5e9e58a3_24 (e : Evidence) :
    review check_fc7b5e9e58a3_24 e = .missing ↔ gap check_fc7b5e9e58a3_24 e :=
  gap_iff check_fc7b5e9e58a3_24 e
example : tests check_fc7b5e9e58a3_24 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山西省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180df819f3770d0
原文节选
第五十七条（节选）　农村燃气管理的具体办法由省人民政府制定。
制定编制主体
-/
def check_4af4c06e380b_57 : Rule := ⟨"农村燃气管理的具体办法", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_4af4c06e380b_57 (e : Evidence) :
    review check_4af4c06e380b_57 e = .missing ↔ gap check_4af4c06e380b_57 e :=
  gap_iff check_4af4c06e380b_57 e
example : tests check_4af4c06e380b_57 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山西省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb1b1dd3e5694
原文节选
第三十条（节选）　物业承接查验费用由建设单位承担。
办理管理主体
-/
def check_17b1f4937134_30 : Rule := ⟨"物业承接查验费用", "建设单位", .administer, "承担", false, false⟩
theorem rule_17b1f4937134_30 (e : Evidence) :
    review check_17b1f4937134_30 e = .missing ↔ gap check_17b1f4937134_30 e :=
  gap_iff check_17b1f4937134_30 e
example : tests check_17b1f4937134_30 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山西省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb1b1dd3e5694
原文节选
第七十六条（节选）　物业管理委员会组建运行、公共收益管理的具体办法由省人民政府另行制定。
制定编制主体
-/
def check_17b1f4937134_76 : Rule := ⟨"物业管理委员会组建运行、公共收益管理的具体办法", "省人民政府", .prepare, "制定", false, true⟩
theorem rule_17b1f4937134_76 (e : Evidence) :
    review check_17b1f4937134_76 e = .missing ↔ gap check_17b1f4937134_76 e :=
  gap_iff check_17b1f4937134_76 e
example : tests check_17b1f4937134_76 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《山西省科技创新促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d6f9470b0
原文节选
第十六条（节选）　委托管理的具体规定由省人民政府制定。
制定编制主体
-/
def check_e0be0ffad8fe_16 : Rule := ⟨"委托管理的具体规定", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_e0be0ffad8fe_16 (e : Evidence) :
    review check_e0be0ffad8fe_16 e = .missing ↔ gap check_e0be0ffad8fe_16 e :=
  gap_iff check_e0be0ffad8fe_16 e
example : tests check_e0be0ffad8fe_16 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山西省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a01997aae628445b5
原文节选
第十八条（节选）　政府粮食储备所需费用按照粮权属性由同级人民政府承担，
办理管理主体
-/
def check_1921ee1cca1e_18 : Rule := ⟨"政府粮食储备所需费用按照粮权属性", "同级人民政府", .administer, "承担", false, false⟩
theorem rule_1921ee1cca1e_18 (e : Evidence) :
    review check_1921ee1cca1e_18 e = .missing ↔ gap check_1921ee1cca1e_18 e :=
  gap_iff check_1921ee1cca1e_18 e
example : tests check_1921ee1cca1e_18 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山西省红色文化遗址保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172ca31d36c094c
原文节选
第十二条（节选）　具体办法由省人民政府制定。
制定编制主体
-/
def check_22c37e5f6dd7_12 : Rule := ⟨"具体办法", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_22c37e5f6dd7_12 (e : Evidence) :
    review check_22c37e5f6dd7_12 e = .missing ↔ gap check_22c37e5f6dd7_12 e :=
  gap_iff check_22c37e5f6dd7_12 e
example : tests check_22c37e5f6dd7_12 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山西省组织实施宪法宣誓办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281263a552f4
原文节选
第四条（节选）　宣誓仪式由省人民代表大会会议主席团组织。
组织实施主体
-/
def check_547eb08acc24_4 : Rule := ⟨"宣誓仪式", "省人民代表大会会议主席团", .organize, "组织", false, false⟩
theorem rule_547eb08acc24_4 (e : Evidence) :
    review check_547eb08acc24_4 e = .missing ↔ gap check_547eb08acc24_4 e :=
  gap_iff check_547eb08acc24_4 e
example : tests check_547eb08acc24_4 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山西省组织实施宪法宣誓办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281263a552f4
原文节选
第五条（节选）　宣誓仪式由省人民代表大会常务委员会主任会议组织。
组织实施主体
-/
def check_547eb08acc24_5 : Rule := ⟨"宣誓仪式", "省人民代表大会常务委员会主任会议", .organize, "组织", false, false⟩
theorem rule_547eb08acc24_5 (e : Evidence) :
    review check_547eb08acc24_5 e = .missing ↔ gap check_547eb08acc24_5 e :=
  gap_iff check_547eb08acc24_5 e
example : tests check_547eb08acc24_5 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山西省行政执法条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172f8854c251b39
原文节选
第八条（节选）　行政执法机关的行政执法主体资格由本级人民政府依法确认，
决定审批主体
-/
def check_c7eb78371378_8 : Rule := ⟨"行政执法机关的行政执法主体资格", "本级人民政府", .decide, "确认", true, false⟩
theorem rule_c7eb78371378_8 (e : Evidence) :
    review check_c7eb78371378_8 e = .missing ↔ gap check_c7eb78371378_8 e :=
  gap_iff check_c7eb78371378_8 e
example : tests check_c7eb78371378_8 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .pending, .met, .outside, .pending, .pending] := by rfl

/- 《山西省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a1be45b11
原文节选
第二十二条（节选）　计量器具售前报检的目录及计量监督检查分级管理的办法，由省技术监督行政部门制定，
制定编制主体
-/
def check_e2127be64680_22 : Rule := ⟨"计量器具售前报检的目录及计量监督检查分级管理的办法，", "省技术监督行政部门", .prepare, "制定", false, false⟩
theorem rule_e2127be64680_22 (e : Evidence) :
    review check_e2127be64680_22 e = .missing ↔ gap check_e2127be64680_22 e :=
  gap_iff check_e2127be64680_22 e
example : tests check_e2127be64680_22 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bfe752ef0587
原文节选
第十五条（节选）　地震监测台网的建设和运行经费由同级财政承担。
办理管理主体
-/
def check_b45f786b6136_15 : Rule := ⟨"地震监测台网的建设和运行经费", "同级财政", .administer, "承担", false, false⟩
theorem rule_b45f786b6136_15 (e : Evidence) :
    review check_b45f786b6136_15 e = .missing ↔ gap check_b45f786b6136_15 e :=
  gap_iff check_b45f786b6136_15 e
example : tests check_b45f786b6136_15 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山西省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dc7675f5b04ab
原文节选
第三十四条（节选）　未设立专门委员会的，由常务委员会有关工作机构向常务委员会提出关于本级预算调整方案的研究意见报告。
制定编制主体
-/
def check_b4b156ea0d40_34 : Rule := ⟨"未设立专门委员会的，", "常务委员会有关工作机构向常务委员会", .prepare, "提出关于本级预算调整方案的研究意见报告", false, false⟩
theorem rule_b4b156ea0d40_34 (e : Evidence) :
    review check_b4b156ea0d40_34 e = .missing ↔ gap check_b4b156ea0d40_34 e :=
  gap_iff check_b4b156ea0d40_34 e
example : tests check_b4b156ea0d40_34 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山西省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dc7675f5b04ab
原文节选
第四十一条（节选）　未设立专门委员会的，由常务委员会有关工作机构向常务委员会提出关于本级决算草案的研究意见报告。
制定编制主体
-/
def check_b4b156ea0d40_41 : Rule := ⟨"未设立专门委员会的，", "常务委员会有关工作机构向常务委员会", .prepare, "提出关于本级决算草案的研究意见报告", false, false⟩
theorem rule_b4b156ea0d40_41 (e : Evidence) :
    review check_b4b156ea0d40_41 e = .missing ↔ gap check_b4b156ea0d40_41 e :=
  gap_iff check_b4b156ea0d40_41 e
example : tests check_b4b156ea0d40_41 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山西省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa41363b07
原文节选
第二十七条（节选）　具体办法由省人民政府依法规定。
制定编制主体
-/
def check_3b799e172a21_27 : Rule := ⟨"具体办法", "省人民政府", .prepare, "规定", true, false⟩
theorem rule_3b799e172a21_27 (e : Evidence) :
    review check_3b799e172a21_27 e = .missing ↔ gap check_3b799e172a21_27 e :=
  gap_iff check_3b799e172a21_27 e
example : tests check_3b799e172a21_27 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .outside, .pending, .pending] := by rfl

/- 《山西省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa41363b07
原文节选
第四十条（节选）　风景名胜区门票价格，由省人民政府价格主管部门制定。
制定编制主体
-/
def check_3b799e172a21_40 : Rule := ⟨"风景名胜区门票价格，", "省人民政府价格主管部门", .prepare, "制定", false, false⟩
theorem rule_3b799e172a21_40 (e : Evidence) :
    review check_3b799e172a21_40 e = .missing ↔ gap check_3b799e172a21_40 e :=
  gap_iff check_3b799e172a21_40 e
example : tests check_3b799e172a21_40 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
