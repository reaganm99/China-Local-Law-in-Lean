import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《云南省丽江古城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c38e6a046f
原文节选
第八条（节选）　具体征收办法和标准由省物价和财政部门规定。
制定编制主体
-/
def check_94c6a4fb732b_8 : Rule := ⟨"具体征收办法和标准", "省物价和财政部门", .prepare, "规定", false, false⟩
theorem rule_94c6a4fb732b_8 (e : Evidence) :
    review check_94c6a4fb732b_8 e = .missing ↔ gap check_94c6a4fb732b_8 e :=
  gap_iff check_94c6a4fb732b_8 e
example : tests check_94c6a4fb732b_8 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《云南省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dd37223b7249b
原文节选
第五十二条（节选）　常务委员会对报请批准的设区的市、自治州的地方性法规和自治州、自治县的自治条例、单行条例，由主任会议决定列入常务委员会会议议程。
决定审批主体
-/
def check_97c3cc85b930_52 : Rule := ⟨"常务委员会对报请批准的设区的市、自治州的地方性法规和自治州、自治县的自治条例、单行条例，", "主任会议", .decide, "决定列入常务委员会会议议程", false, false⟩
theorem rule_97c3cc85b930_52 (e : Evidence) :
    review check_97c3cc85b930_52 e = .missing ↔ gap check_97c3cc85b930_52 e :=
  gap_iff check_97c3cc85b930_52 e
example : tests check_97c3cc85b930_52 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《云南省人民代表大会常务委员会联系省人民代表大会代表办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ed7cb7e51
原文节选
第十条（节选）　具体接待工作由省人大常委会代表工作机构负责安排。
办理管理主体
-/
def check_801d57c97d13_10 : Rule := ⟨"具体接待工作", "省人大常委会代表工作机构", .administer, "负责安排", false, false⟩
theorem rule_801d57c97d13_10 (e : Evidence) :
    review check_801d57c97d13_10 e = .missing ↔ gap check_801d57c97d13_10 e :=
  gap_iff check_801d57c97d13_10 e
example : tests check_801d57c97d13_10 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《云南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c908583c97ca8
原文节选
第九条（节选）　常务委员会举行会议的日期和会议日程由主任会议决定。
决定审批主体
-/
def check_3160e2171dd0_9 : Rule := ⟨"常务委员会举行会议的日期和会议日程", "主任会议", .decide, "决定", false, false⟩
theorem rule_3160e2171dd0_9 (e : Evidence) :
    review check_3160e2171dd0_9 e = .missing ↔ gap check_3160e2171dd0_9 e :=
  gap_iff check_3160e2171dd0_9 e
example : tests check_3160e2171dd0_9 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《云南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c908583c97ca8
原文节选
第四十六条（节选）　常务委员会通过的地方性法规、决议、决定，由常务委员会发布公告予以公布。
公告发布主体
-/
def check_3160e2171dd0_46 : Rule := ⟨"常务委员会通过的地方性法规、决议、决定，", "常务委员会", .publish, "发布公告予以公布", false, false⟩
theorem rule_3160e2171dd0_46 (e : Evidence) :
    review check_3160e2171dd0_46 e = .missing ↔ gap check_3160e2171dd0_46 e :=
  gap_iff check_3160e2171dd0_46 e
example : tests check_3160e2171dd0_46 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《云南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c908583c97ca8
原文节选
第四十七条（节选）　常务委员会通过的人事任免事项以及关于省人民代表大会代表选举、补选、辞职、罢免等事项，由常务委员会公布。
公告发布主体
-/
def check_3160e2171dd0_47 : Rule := ⟨"常务委员会通过的人事任免事项以及关于省人民代表大会代表选举、补选、辞职、罢免等事项，", "常务委员会", .publish, "公布", false, false⟩
theorem rule_3160e2171dd0_47 (e : Evidence) :
    review check_3160e2171dd0_47 e = .missing ↔ gap check_3160e2171dd0_47 e :=
  gap_iff check_3160e2171dd0_47 e
example : tests check_3160e2171dd0_47 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《云南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181889571e00188b8ea97290be1
原文节选
第七条（节选）　会议召开的日期由省人民代表大会常务委员会决定并予以公布。
决定审批主体
-/
def check_b8a7c30951b7_7 : Rule := ⟨"会议召开的日期", "省人民代表大会常务委员会", .decide, "决定并予以公布", false, false⟩
theorem rule_b8a7c30951b7_7 (e : Evidence) :
    review check_b8a7c30951b7_7 e = .missing ↔ gap check_b8a7c30951b7_7 e :=
  gap_iff check_b8a7c30951b7_7 e
example : tests check_b8a7c30951b7_7 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《云南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181889571e00188b8ea97290be1
原文节选
第二十七条（节选）　举行秘密会议，经主席团征求各代表团的意见后，由有各代表团团长参加的主席团会议决定。
决定审批主体
-/
def check_b8a7c30951b7_27 : Rule := ⟨"举行秘密会议，经主席团征求各代表团的意见后，", "有各代表团团长参加的主席团会议", .decide, "决定", false, false⟩
theorem rule_b8a7c30951b7_27 (e : Evidence) :
    review check_b8a7c30951b7_27 e = .missing ↔ gap check_b8a7c30951b7_27 e :=
  gap_iff check_b8a7c30951b7_27 e
example : tests check_b8a7c30951b7_27 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《云南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181889571e00188b8ea97290be1
原文节选
第四十六条（节选）　由财政经济委员会提出初步审查意见，
制定编制主体
-/
def check_b8a7c30951b7_46 : Rule := ⟨"", "财政经济委员会", .prepare, "提出初步审查意见", false, false⟩
theorem rule_b8a7c30951b7_46 (e : Evidence) :
    review check_b8a7c30951b7_46 e = .missing ↔ gap check_b8a7c30951b7_46 e :=
  gap_iff check_b8a7c30951b7_46 e
example : tests check_b8a7c30951b7_46 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《云南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181889571e00188b8ea97290be1
原文节选
第七十四条（节选）　省人民代表大会通过的地方性法规，由主席团发布省人民代表大会公告予以公布。
公告发布主体
-/
def check_b8a7c30951b7_74 : Rule := ⟨"省人民代表大会通过的地方性法规，", "主席团发布省人民代表大会", .publish, "公告予以公布", false, false⟩
theorem rule_b8a7c30951b7_74 (e : Evidence) :
    review check_b8a7c30951b7_74 e = .missing ↔ gap check_b8a7c30951b7_74 e :=
  gap_iff check_b8a7c30951b7_74 e
example : tests check_b8a7c30951b7_74 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《云南省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd403c1c06
原文节选
第三十一条（节选）　职工方协商代表由区域、行业工会组织确定，
组织实施主体
-/
def check_0cffaca70271_31 : Rule := ⟨"职工方协商代表", "区域、行业工会", .organize, "组织确定", false, false⟩
theorem rule_0cffaca70271_31 (e : Evidence) :
    review check_0cffaca70271_31 e = .missing ↔ gap check_0cffaca70271_31 e :=
  gap_iff check_0cffaca70271_31 e
example : tests check_0cffaca70271_31 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《云南省企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b882a384700a
原文节选
第十条（节选）　对确实无力缴纳基本养老保险费的特困企业和职工，其缴费办法，由省人民政府另行规定。
制定编制主体
-/
def check_b22d08aeb300_10 : Rule := ⟨"对确实无力缴纳基本养老保险费的特困企业和职工，其缴费办法，", "省人民政府", .prepare, "规定", false, true⟩
theorem rule_b22d08aeb300_10 (e : Evidence) :
    review check_b22d08aeb300_10 e = .missing ↔ gap check_b22d08aeb300_10 e :=
  gap_iff check_b22d08aeb300_10 e
example : tests check_b22d08aeb300_10 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《云南省企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b882a384700a
原文节选
第十四条（节选）　月基础养老金，月个人帐户养老金、月过渡性养老金和月过渡性调节金的计发，由省人民政府规定。
制定编制主体
-/
def check_b22d08aeb300_14 : Rule := ⟨"月基础养老金，月个人帐户养老金、月过渡性养老金和月过渡性调节金的计发，", "省人民政府", .prepare, "规定", false, false⟩
theorem rule_b22d08aeb300_14 (e : Evidence) :
    review check_b22d08aeb300_14 e = .missing ↔ gap check_b22d08aeb300_14 e :=
  gap_iff check_b22d08aeb300_14 e
example : tests check_b22d08aeb300_14 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《云南省企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b882a384700a
原文节选
第十五条（节选）　退休人员的基本养老金，根据全省企业从业人员上一年度平均工资增长幅度适时进行调整，具体调整时间和比例由省人民政府决定并公布。
决定审批主体
-/
def check_b22d08aeb300_15 : Rule := ⟨"退休人员的基本养老金，根据全省企业从业人员上一年度平均工资增长幅度适时进行调整，具体调整时间和比例", "省人民政府", .decide, "决定并公布", false, false⟩
theorem rule_b22d08aeb300_15 (e : Evidence) :
    review check_b22d08aeb300_15 e = .missing ↔ gap check_b22d08aeb300_15 e :=
  gap_iff check_b22d08aeb300_15 e
example : tests check_b22d08aeb300_15 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《云南省供用电条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c5aee6f74
原文节选
第六条（节选）　协商意见不一致的，由电力行政主管部门负责协调处理。
办理管理主体
-/
def check_84dfb87b5f1a_6 : Rule := ⟨"协商意见不一致的，", "电力行政主管部门", .administer, "负责协调处理", false, false⟩
theorem rule_84dfb87b5f1a_6 (e : Evidence) :
    review check_84dfb87b5f1a_6 e = .missing ↔ gap check_84dfb87b5f1a_6 e :=
  gap_iff check_84dfb87b5f1a_6 e
example : tests check_84dfb87b5f1a_6 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《云南省促进民族自治地方科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192940c673a35bf
原文节选
第二十四条（节选）　民族自治地方各类科技培训中心，由当地人民政府统筹协调，
组织实施主体
-/
def check_7a5747c9611a_24 : Rule := ⟨"民族自治地方各类科技培训中心，", "当地人民政府", .organize, "统筹协调", false, false⟩
theorem rule_7a5747c9611a_24 (e : Evidence) :
    review check_7a5747c9611a_24 e = .missing ↔ gap check_7a5747c9611a_24 e :=
  gap_iff check_7a5747c9611a_24 e
example : tests check_7a5747c9611a_24 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《云南省促进民族自治地方科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192940c673a35bf
原文节选
第三十六条（节选）　民族科技发展基金管理办法由省人民政府另行制定。
制定编制主体
-/
def check_7a5747c9611a_36 : Rule := ⟨"民族科技发展基金管理办法", "省人民政府", .prepare, "制定", false, true⟩
theorem rule_7a5747c9611a_36 (e : Evidence) :
    review check_7a5747c9611a_36 e = .missing ↔ gap check_7a5747c9611a_36 e :=
  gap_iff check_7a5747c9611a_36 e
example : tests check_7a5747c9611a_36 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《云南省农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d90e7a17f2
原文节选
第二十六条（节选）　县道的小修工程和日常养护由县（市、区）人民政府交通运输主管部门负责；
办理管理主体
-/
def check_d68e3d3cfcfe_26 : Rule := ⟨"县道的小修工程和日常养护", "县（市、区）人民政府交通运输主管部门", .administer, "负责", false, false⟩
theorem rule_d68e3d3cfcfe_26 (e : Evidence) :
    review check_d68e3d3cfcfe_26 e = .missing ↔ gap check_d68e3d3cfcfe_26 e :=
  gap_iff check_d68e3d3cfcfe_26 e
example : tests check_d68e3d3cfcfe_26 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《云南省农村医疗卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842d15e024d
原文节选
第十一条（节选）　其人员、业务、经费等由县级卫生行政部门管理。
办理管理主体
-/
def check_60583ffdd8c4_11 : Rule := ⟨"其人员、业务、经费等", "县级卫生行政部门", .administer, "管理", false, false⟩
theorem rule_60583ffdd8c4_11 (e : Evidence) :
    review check_60583ffdd8c4_11 e = .missing ↔ gap check_60583ffdd8c4_11 e :=
  gap_iff check_60583ffdd8c4_11 e
example : tests check_60583ffdd8c4_11 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《云南省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612883f34b3c37
原文节选
第五条（节选）　农村扶贫开发具体范围的确定和调整，由省扶贫开发行政主管部门拟订，
制定编制主体
-/
def check_ec6f9c60497f_5 : Rule := ⟨"农村扶贫开发具体范围的确定和调整，", "省扶贫开发行政主管部门", .prepare, "拟订", false, false⟩
theorem rule_ec6f9c60497f_5 (e : Evidence) :
    review check_ec6f9c60497f_5 e = .missing ↔ gap check_ec6f9c60497f_5 e :=
  gap_iff check_ec6f9c60497f_5 e
example : tests check_ec6f9c60497f_5 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《云南省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612883f34b3c37
原文节选
第二十五条（节选）　定点扶贫、对口帮扶和社会扶贫资金按照精准扶贫的要求，由帮扶单位确定用途。
决定审批主体
-/
def check_ec6f9c60497f_25 : Rule := ⟨"定点扶贫、对口帮扶和社会扶贫资金按照精准扶贫的要求，", "帮扶单位", .decide, "确定用途", false, false⟩
theorem rule_ec6f9c60497f_25 (e : Evidence) :
    review check_ec6f9c60497f_25 e = .missing ↔ gap check_ec6f9c60497f_25 e :=
  gap_iff check_ec6f9c60497f_25 e
example : tests check_ec6f9c60497f_25 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《云南省县级以上地方各级人民代表大会代表建议、批评和意见处理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1c0e720b2
原文节选
第十二条（节选）　代表提出的建议、批评和意见由人大常委会交本级人民政府、人民法院、人民检察院和有关机关、组织办理。
办理管理主体
-/
def check_e934690c6559_12 : Rule := ⟨"代表提出的建议、批评和意见", "人大常委会交本级人民政府、人民法院、人民检察院和有关机关、组织", .administer, "办理", false, false⟩
theorem rule_e934690c6559_12 (e : Evidence) :
    review check_e934690c6559_12 e = .missing ↔ gap check_e934690c6559_12 e :=
  gap_iff check_e934690c6559_12 e
example : tests check_e934690c6559_12 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《云南省发展规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e78ef626bf
原文节选
第十五条（节选）　规划纲要草案由县级以上人民政府编制，
制定编制主体
-/
def check_d41f376829e3_15 : Rule := ⟨"规划纲要草案", "县级以上人民政府", .prepare, "编制", false, false⟩
theorem rule_d41f376829e3_15 (e : Evidence) :
    review check_d41f376829e3_15 e = .missing ↔ gap check_d41f376829e3_15 e :=
  gap_iff check_d41f376829e3_15 e
example : tests check_d41f376829e3_15 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《云南省发展规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e78ef626bf
原文节选
第十六条（节选）　主体功能区规划由省人民政府批准，
决定审批主体
-/
def check_d41f376829e3_16 : Rule := ⟨"主体功能区规划", "省人民政府", .decide, "批准", false, false⟩
theorem rule_d41f376829e3_16 (e : Evidence) :
    review check_d41f376829e3_16 e = .missing ↔ gap check_d41f376829e3_16 e :=
  gap_iff check_d41f376829e3_16 e
example : tests check_d41f376829e3_16 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《云南省发展规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e78ef626bf
原文节选
第十七条（节选）　跨州（市）行政区域的省级区域发展规划，由省发展改革部门组织编制，
组织实施主体
-/
def check_d41f376829e3_17 : Rule := ⟨"跨州（市）行政区域的省级区域发展规划，", "省发展改革部门", .organize, "组织编制", false, false⟩
theorem rule_d41f376829e3_17 (e : Evidence) :
    review check_d41f376829e3_17 e = .missing ↔ gap check_d41f376829e3_17 e :=
  gap_iff check_d41f376829e3_17 e
example : tests check_d41f376829e3_17 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《云南省发展规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e78ef626bf
原文节选
第十八条（节选）　专项发展规划的编制由有关部门提出立项建议，
制定编制主体
-/
def check_d41f376829e3_18 : Rule := ⟨"专项发展规划的编制", "有关部门", .prepare, "提出立项建议", false, false⟩
theorem rule_d41f376829e3_18 (e : Evidence) :
    review check_d41f376829e3_18 e = .missing ↔ gap check_d41f376829e3_18 e :=
  gap_iff check_d41f376829e3_18 e
example : tests check_d41f376829e3_18 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《云南省发展规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e78ef626bf
原文节选
第十九条（节选）　一般专项发展规划由有关部门依据职责组织编制，
制定编制主体
-/
def check_d41f376829e3_19 : Rule := ⟨"一般专项发展规划", "有关部门依据职责组织", .prepare, "编制", false, false⟩
theorem rule_d41f376829e3_19 (e : Evidence) :
    review check_d41f376829e3_19 e = .missing ↔ gap check_d41f376829e3_19 e :=
  gap_iff check_d41f376829e3_19 e
example : tests check_d41f376829e3_19 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《云南省各级人民代表大会代表资格审查办法》
https://flk.npc.gov.cn/detail?id=ff808181983199e801984055af225cc2
原文节选
第十一条（节选）　代表资格审查委员会的日常工作，由本级人民代表大会常务委员会的代表工作机构、乡级人民代表大会主席团负责办理。
办理管理主体
-/
def check_123ccfc81673_11 : Rule := ⟨"代表资格审查委员会的日常工作，", "本级人民代表大会常务委员会的代表工作机构、乡级人民代表大会主席团", .administer, "负责办理", false, false⟩
theorem rule_123ccfc81673_11 (e : Evidence) :
    review check_123ccfc81673_11 e = .missing ↔ gap check_123ccfc81673_11 e :=
  gap_iff check_123ccfc81673_11 e
example : tests check_123ccfc81673_11 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《云南省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601927000f9555e45
原文节选
第十四条（节选）　两个以上的制定机关联合制定的规范性文件，由牵头制定机关负责报送备案。
办理管理主体
-/
def check_82e591382a37_14 : Rule := ⟨"两个以上的制定机关联合制定的规范性文件，", "牵头制定机关", .administer, "负责报送备案", false, false⟩
theorem rule_82e591382a37_14 (e : Evidence) :
    review check_82e591382a37_14 e = .missing ↔ gap check_82e591382a37_14 e :=
  gap_iff check_82e591382a37_14 e
example : tests check_82e591382a37_14 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《云南省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601927000f9555e45
原文节选
第三十三条（节选）　经沟通研究不能形成一致意见的，向人民代表大会常务委员会主任会议报告，由主任会议决定。
决定审批主体
-/
def check_82e591382a37_33 : Rule := ⟨"经沟通研究不能形成一致意见的，向人民代表大会常务委员会主任会议报告，", "主任会议", .decide, "决定", false, false⟩
theorem rule_82e591382a37_33 (e : Evidence) :
    review check_82e591382a37_33 e = .missing ↔ gap check_82e591382a37_33 e :=
  gap_iff check_82e591382a37_33 e
example : tests check_82e591382a37_33 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《云南省园艺植物新品种注册保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f8baa4b144dc9
原文节选
第二十四条（节选）　园艺植物新品种注册登记的申请费、注册登记费和年费标准，由省人民政府制定。
制定编制主体
-/
def check_d5fb545428a6_24 : Rule := ⟨"园艺植物新品种注册登记的申请费、注册登记费和年费标准，", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_d5fb545428a6_24 (e : Evidence) :
    review check_d5fb545428a6_24 e = .missing ↔ gap check_d5fb545428a6_24 e :=
  gap_iff check_d5fb545428a6_24 e
example : tests check_d5fb545428a6_24 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《云南省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601939b2d93da2ce5
原文节选
第二十八条（节选）　一次性开发60公顷以上的，由州（市）人民政府批准。
决定审批主体
-/
def check_05f6355fd45e_28 : Rule := ⟨"一次性开发60公顷以上的，", "州（市）人民政府", .decide, "批准", false, false⟩
theorem rule_05f6355fd45e_28 (e : Evidence) :
    review check_05f6355fd45e_28 e = .missing ↔ gap check_05f6355fd45e_28 e :=
  gap_iff check_05f6355fd45e_28 e
example : tests check_05f6355fd45e_28 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《云南省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc23d50c72
原文节选
第九条（节选）　县（市、区）域村镇体系规划由县级人民政府组织编制，
组织实施主体
-/
def check_bba0e05a6b9b_9 : Rule := ⟨"县（市、区）域村镇体系规划", "县级人民政府", .organize, "组织编制", false, false⟩
theorem rule_bba0e05a6b9b_9 (e : Evidence) :
    review check_bba0e05a6b9b_9 e = .missing ↔ gap check_bba0e05a6b9b_9 e :=
  gap_iff check_bba0e05a6b9b_9 e
example : tests check_bba0e05a6b9b_9 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《云南省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc23d50c72
原文节选
第十三条（节选）　县（市）人民政府所在地的镇总体规划由县（市）人民政府组织编制，
组织实施主体
-/
def check_bba0e05a6b9b_13 : Rule := ⟨"县（市）人民政府所在地的镇总体规划", "县（市）人民政府", .organize, "组织编制", false, false⟩
theorem rule_bba0e05a6b9b_13 (e : Evidence) :
    review check_bba0e05a6b9b_13 e = .missing ↔ gap check_bba0e05a6b9b_13 e :=
  gap_iff check_bba0e05a6b9b_13 e
example : tests check_bba0e05a6b9b_13 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《云南省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc23d50c72
原文节选
第十六条（节选）　重要地块的修建性详细规划，由市、县人民政府审批。
决定审批主体
-/
def check_bba0e05a6b9b_16 : Rule := ⟨"重要地块的修建性详细规划，", "市、县人民政府", .decide, "审批", false, false⟩
theorem rule_bba0e05a6b9b_16 (e : Evidence) :
    review check_bba0e05a6b9b_16 e = .missing ↔ gap check_bba0e05a6b9b_16 e :=
  gap_iff check_bba0e05a6b9b_16 e
example : tests check_bba0e05a6b9b_16 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《云南省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc23d50c72
原文节选
第二十二条（节选）　跨行政区域的城镇体系规划（包括城市群规划）的实施由有关人民政府负责，
办理管理主体
-/
def check_bba0e05a6b9b_22 : Rule := ⟨"跨行政区域的城镇体系规划（包括城市群规划）的实施", "有关人民政府", .administer, "负责", false, false⟩
theorem rule_bba0e05a6b9b_22 (e : Evidence) :
    review check_bba0e05a6b9b_22 e = .missing ↔ gap check_bba0e05a6b9b_22 e :=
  gap_iff check_bba0e05a6b9b_22 e
example : tests check_bba0e05a6b9b_22 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《云南省城市房地产开发交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d46afeb2777fd
原文节选
第六条（节选）　房地产价格评估机构的备案，由省住房城乡建设行政主管部门负责。
办理管理主体
-/
def check_0b2ce50a859b_6 : Rule := ⟨"房地产价格评估机构的备案，", "省住房城乡建设行政主管部门", .administer, "负责", false, false⟩
theorem rule_0b2ce50a859b_6 (e : Evidence) :
    review check_0b2ce50a859b_6 e = .missing ↔ gap check_0b2ce50a859b_6 e :=
  gap_iff check_0b2ce50a859b_6 e
example : tests check_0b2ce50a859b_6 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《云南省城市房地产开发交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d46afeb2777fd
原文节选
第十一条（节选）　土地使用权由土地行政主管部门认定。
决定审批主体
-/
def check_0b2ce50a859b_11 : Rule := ⟨"土地使用权", "土地行政主管部门", .decide, "认定", false, false⟩
theorem rule_0b2ce50a859b_11 (e : Evidence) :
    review check_0b2ce50a859b_11 e = .missing ↔ gap check_0b2ce50a859b_11 e :=
  gap_iff check_0b2ce50a859b_11 e
example : tests check_0b2ce50a859b_11 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《云南省外来投资促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb60472afc
原文节选
第四十五条（节选）　对外来投资企业乱收费、乱罚款、乱摊派、乱检查的，由有关行政主管部门依法处理。
办理管理主体
-/
def check_29ddc9b31494_45 : Rule := ⟨"对外来投资企业乱收费、乱罚款、乱摊派、乱检查的，", "有关行政主管部门", .administer, "处理", true, false⟩
theorem rule_29ddc9b31494_45 (e : Evidence) :
    review check_29ddc9b31494_45 e = .missing ↔ gap check_29ddc9b31494_45 e :=
  gap_iff check_29ddc9b31494_45 e
example : tests check_29ddc9b31494_45 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .outside, .pending, .pending] := by rfl

/- 《云南省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b15150292eab
原文节选
第十一条（节选）　省级失业保险调剂金的筹集和管理使用办法，由省人民政府制定。
制定编制主体
-/
def check_5613db692789_11 : Rule := ⟨"省级失业保险调剂金的筹集和管理使用办法，", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_5613db692789_11 (e : Evidence) :
    review check_5613db692789_11 e = .missing ↔ gap check_5613db692789_11 e :=
  gap_iff check_5613db692789_11 e
example : tests check_5613db692789_11 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《云南省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b15150292eab
原文节选
第十四条（节选）　失业保险基金收支的预算、决算草案，由统筹地失业保险机构组织编制，
组织实施主体
-/
def check_5613db692789_14 : Rule := ⟨"失业保险基金收支的预算、决算草案，", "统筹地失业保险机构", .organize, "组织编制", false, false⟩
theorem rule_5613db692789_14 (e : Evidence) :
    review check_5613db692789_14 e = .missing ↔ gap check_5613db692789_14 e :=
  gap_iff check_5613db692789_14 e
example : tests check_5613db692789_14 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《云南省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b15150292eab
原文节选
第二十三条（节选）　前两款规定的医疗补助标准由省人民政府制定。
制定编制主体
-/
def check_5613db692789_23 : Rule := ⟨"前两款规定的医疗补助标准", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_5613db692789_23 (e : Evidence) :
    review check_5613db692789_23 e = .missing ↔ gap check_5613db692789_23 e :=
  gap_iff check_5613db692789_23 e
example : tests check_5613db692789_23 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《云南省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b15150292eab
原文节选
第三十六条（节选）　逾期仍不缴纳的，由省监察部门责令改正，
责令改正主体
-/
def check_5613db692789_36 : Rule := ⟨"逾期仍不缴纳的，", "省监察部门", .orderCorrection, "责令改正", false, false⟩
theorem rule_5613db692789_36 (e : Evidence) :
    review check_5613db692789_36 e = .missing ↔ gap check_5613db692789_36 e :=
  gap_iff check_5613db692789_36 e
example : tests check_5613db692789_36 =
    [.missing, .missing, .missing, .missing, .missing, .met, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《云南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a12ded273151b4
原文节选
第五十二条（节选）　应急救援队伍根据救援命令参加生产安全事故应急救援所耗费用，由事故责任单位承担；
办理管理主体
-/
def check_2f23ad7f1a9c_52 : Rule := ⟨"应急救援队伍根据救援命令参加生产安全事故应急救援所耗费用，", "事故责任单位", .administer, "承担", false, false⟩
theorem rule_2f23ad7f1a9c_52 (e : Evidence) :
    review check_2f23ad7f1a9c_52 e = .missing ↔ gap check_2f23ad7f1a9c_52 e :=
  gap_iff check_2f23ad7f1a9c_52 e
example : tests check_2f23ad7f1a9c_52 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《云南省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128500adc0fd8
原文节选
第二十五条（节选）　义务教育证书的格式由省教育行政部门确定。
决定审批主体
-/
def check_e8176409a317_25 : Rule := ⟨"义务教育证书的格式", "省教育行政部门", .decide, "确定", false, false⟩
theorem rule_e8176409a317_25 (e : Evidence) :
    review check_e8176409a317_25 e = .missing ↔ gap check_e8176409a317_25 e :=
  gap_iff check_e8176409a317_25 e
example : tests check_e8176409a317_25 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《云南省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019292fb45a030d0
原文节选
第二十条（节选）　对从事农业技术推广工作二十五年以上的农业技术推广人员，由县级以上人民政府颁发荣誉证书，
办理管理主体
-/
def check_793b1d32662b_20 : Rule := ⟨"对从事农业技术推广工作二十五年以上的农业技术推广人员，", "县级以上人民政府", .administer, "颁发荣誉证书", false, false⟩
theorem rule_793b1d32662b_20 (e : Evidence) :
    review check_793b1d32662b_20 e = .missing ↔ gap check_793b1d32662b_20 e :=
  gap_iff check_793b1d32662b_20 e
example : tests check_793b1d32662b_20 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《云南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019adcd1f15a1845
原文节选
第三十一条（节选）　专题调查研究，由有关委员会具体实施。
组织实施主体
-/
def check_3bc990566fe4_31 : Rule := ⟨"专题调查研究，", "有关委员会", .organize, "具体实施", false, false⟩
theorem rule_3bc990566fe4_31 (e : Evidence) :
    review check_3bc990566fe4_31 e = .missing ↔ gap check_3bc990566fe4_31 e :=
  gap_iff check_3bc990566fe4_31 e
example : tests check_3bc990566fe4_31 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《云南省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b2d285094159
原文节选
第二十五条（节选）　本办法的具体应用问题由省人民政府民政主管部门负责解释。
办理管理主体
-/
def check_ec663dc1983d_25 : Rule := ⟨"本办法的具体应用问题", "省人民政府民政主管部门", .administer, "负责解释", false, false⟩
theorem rule_ec663dc1983d_25 (e : Evidence) :
    review check_ec663dc1983d_25 e = .missing ↔ gap check_ec663dc1983d_25 e :=
  gap_iff check_ec663dc1983d_25 e
example : tests check_ec663dc1983d_25 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《云南省实施《中华人民共和国教师法》的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283fa1717f1e
原文节选
第二十七条（节选）　本规定具体应用的问题由省教育行政部门负责解释。
办理管理主体
-/
def check_de55a09ceed6_27 : Rule := ⟨"本规定具体应用的问题", "省教育行政部门", .administer, "负责解释", false, false⟩
theorem rule_de55a09ceed6_27 (e : Evidence) :
    review check_de55a09ceed6_27 e = .missing ↔ gap check_de55a09ceed6_27 e :=
  gap_iff check_de55a09ceed6_27 e
example : tests check_de55a09ceed6_27 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《云南省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018262cd31143366
原文节选
第五条（节选）　未成年人保护工作协调机制的具体工作由县级以上人民政府民政部门承担。
办理管理主体
-/
def check_56303d26da9f_5 : Rule := ⟨"未成年人保护工作协调机制的具体工作", "县级以上人民政府民政部门", .administer, "承担", false, false⟩
theorem rule_56303d26da9f_5 (e : Evidence) :
    review check_56303d26da9f_5 e = .missing ↔ gap check_56303d26da9f_5 e :=
  gap_iff check_56303d26da9f_5 e
example : tests check_56303d26da9f_5 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《云南省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b1a335183129
原文节选
第三十八条（节选）　《中华人民共和国村民委员会组织法》和本办法，由各级人民政府组织实施，
组织实施主体
-/
def check_338b9f9fd12f_38 : Rule := ⟨"《中华人民共和国村民委员会组织法》和本办法，", "各级人民政府", .organize, "组织实施", false, false⟩
theorem rule_338b9f9fd12f_38 (e : Evidence) :
    review check_338b9f9fd12f_38 e = .missing ↔ gap check_338b9f9fd12f_38 e :=
  gap_iff check_338b9f9fd12f_38 e
example : tests check_338b9f9fd12f_38 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《云南省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101938f5804524625
原文节选
第六条（节选）　乡（镇）的水土保持工作，由乡（镇）人民政府负责。
办理管理主体
-/
def check_0ce113956418_6 : Rule := ⟨"乡（镇）的水土保持工作，", "乡（镇）人民政府", .administer, "负责", false, false⟩
theorem rule_0ce113956418_6 (e : Evidence) :
    review check_0ce113956418_6 e = .missing ↔ gap check_0ce113956418_6 e :=
  gap_iff check_0ce113956418_6 e
example : tests check_0ce113956418_6 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《云南省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101938f5804524625
原文节选
第三十一条（节选）　本办法具体应用的问题，由省人民政府水行政主管部门负责解释。
办理管理主体
-/
def check_0ce113956418_31 : Rule := ⟨"本办法具体应用的问题，", "省人民政府水行政主管部门", .administer, "负责解释", false, false⟩
theorem rule_0ce113956418_31 (e : Evidence) :
    review check_0ce113956418_31 e = .missing ↔ gap check_0ce113956418_31 e :=
  gap_iff check_0ce113956418_31 e
example : tests check_0ce113956418_31 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《云南省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380051f5264a
原文节选
第四十一条（节选）　地下水具体管理办法由省人民政府制定。
制定编制主体
-/
def check_69744c08ff10_41 : Rule := ⟨"地下水具体管理办法", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_69744c08ff10_41 (e : Evidence) :
    review check_69744c08ff10_41 e = .missing ↔ gap check_69744c08ff10_41 e :=
  gap_iff check_69744c08ff10_41 e
example : tests check_69744c08ff10_41 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《云南省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b144b3753bf3
原文节选
第六条（节选）　经批准设立的广播电视站由当地广播电视行政主管部门统一管理。
办理管理主体
-/
def check_729dd2e81900_6 : Rule := ⟨"经批准设立的广播电视站", "当地广播电视行政主管部门", .administer, "统一管理", false, false⟩
theorem rule_729dd2e81900_6 (e : Evidence) :
    review check_729dd2e81900_6 e = .missing ↔ gap check_729dd2e81900_6 e :=
  gap_iff check_729dd2e81900_6 e
example : tests check_729dd2e81900_6 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《云南省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b88631f54656
原文节选
第三十二条（节选）　建设工程施工图设计文件技术性审查实行有偿服务，费用列入基本建设投资，由建设单位支付。
办理管理主体
-/
def check_15849bb47fa9_32 : Rule := ⟨"建设工程施工图设计文件技术性审查实行有偿服务，费用列入基本建设投资，", "建设单位", .administer, "支付", false, false⟩
theorem rule_15849bb47fa9_32 (e : Evidence) :
    review check_15849bb47fa9_32 e = .missing ↔ gap check_15849bb47fa9_32 e :=
  gap_iff check_15849bb47fa9_32 e
example : tests check_15849bb47fa9_32 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《云南省建设工程招标投标管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b884453973bd
原文节选
第十条（节选）　即由招标单位发布招标公告的招标；
公告发布主体
-/
def check_573adf6dec53_10 : Rule := ⟨"即", "招标单位", .publish, "发布招标公告的招标", false, false⟩
theorem rule_573adf6dec53_10 (e : Evidence) :
    review check_573adf6dec53_10 e = .missing ↔ gap check_573adf6dec53_10 e :=
  gap_iff check_573adf6dec53_10 e
example : tests check_573adf6dec53_10 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《云南省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128460f9e0542
原文节选
第三十四条（节选）　建设工程在规定的保修期限内因勘察、设计、施工、监理、检测等原因造成质量问题的，由施工单位负责返修，
办理管理主体
-/
def check_4b13c7f8c6f2_34 : Rule := ⟨"建设工程在规定的保修期限内因勘察、设计、施工、监理、检测等原因造成质量问题的，", "施工单位", .administer, "负责返修", false, false⟩
theorem rule_4b13c7f8c6f2_34 (e : Evidence) :
    review check_4b13c7f8c6f2_34 e = .missing ↔ gap check_4b13c7f8c6f2_34 e :=
  gap_iff check_4b13c7f8c6f2_34 e
example : tests check_4b13c7f8c6f2_34 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《云南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844562b03c5
原文节选
第三十三条（节选）　新兵交接工作，由县级人民政府征兵办公室与接兵部队共同组织实施。
组织实施主体
-/
def check_4cf538d97d2c_33 : Rule := ⟨"新兵交接工作，", "县级人民政府征兵办公室与接兵部队共同组织", .organize, "实施", false, false⟩
theorem rule_4cf538d97d2c_33 (e : Evidence) :
    review check_4cf538d97d2c_33 e = .missing ↔ gap check_4cf538d97d2c_33 e :=
  gap_iff check_4cf538d97d2c_33 e
example : tests check_4cf538d97d2c_33 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《云南省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019294044d8b3567
原文节选
第四十五条（节选）　具体办法由省人民政府旅游行政主管部门制定。
制定编制主体
-/
def check_2b4b74dd4243_45 : Rule := ⟨"具体办法", "省人民政府旅游行政主管部门", .prepare, "制定", false, false⟩
theorem rule_2b4b74dd4243_45 (e : Evidence) :
    review check_2b4b74dd4243_45 e = .missing ↔ gap check_2b4b74dd4243_45 e :=
  gap_iff check_2b4b74dd4243_45 e
example : tests check_2b4b74dd4243_45 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《云南省无线电管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612849a1ec0894
原文节选
第二十一条（节选）　招标、拍卖无线电频率的使用期限，由组织招标、拍卖的无线电管理机构确定。
决定审批主体
-/
def check_aeea00442006_21 : Rule := ⟨"招标、拍卖无线电频率的使用期限，", "组织招标、拍卖的无线电管理机构", .decide, "确定", false, false⟩
theorem rule_aeea00442006_21 (e : Evidence) :
    review check_aeea00442006_21 e = .missing ↔ gap check_aeea00442006_21 e :=
  gap_iff check_aeea00442006_21 e
example : tests check_aeea00442006_21 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《云南省昭通渔洞水库保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13454a8ba7f22
原文节选
第十一条（节选）　昭阳区、鲁甸县、永善县人民政府负责对辖区内二级保护区的管理，由水行政主管部门负责日常管理工作。
办理管理主体
-/
def check_bd7f344690f6_11 : Rule := ⟨"昭阳区、鲁甸县、永善县人民政府负责对辖区内二级保护区的管理，", "水行政主管部门", .administer, "负责日常管理工作", false, false⟩
theorem rule_bd7f344690f6_11 (e : Evidence) :
    review check_bd7f344690f6_11 e = .missing ↔ gap check_bd7f344690f6_11 e :=
  gap_iff check_bd7f344690f6_11 e
example : tests check_bd7f344690f6_11 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《云南省普洱城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d314ea1250
原文节选
第二十四条（节选）　市容和环境卫生责任人不明确的，由区住房和城乡建设行政主管部门确定。
决定审批主体
-/
def check_9374027db797_24 : Rule := ⟨"市容和环境卫生责任人不明确的，", "区住房和城乡建设行政主管部门", .decide, "确定", false, false⟩
theorem rule_9374027db797_24 (e : Evidence) :
    review check_9374027db797_24 e = .missing ↔ gap check_9374027db797_24 e :=
  gap_iff check_9374027db797_24 e
example : tests check_9374027db797_24 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《云南省机构编制管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dccdfe1b95
原文节选
第二十三条（节选）　事业单位的机构规格、职责任务、业务范围、人员编制等由机构编制管理机关确定。
决定审批主体
-/
def check_9e3bf129cc3b_23 : Rule := ⟨"事业单位的机构规格、职责任务、业务范围、人员编制等", "机构编制管理机关", .decide, "确定", false, false⟩
theorem rule_9e3bf129cc3b_23 (e : Evidence) :
    review check_9e3bf129cc3b_23 e = .missing ↔ gap check_9e3bf129cc3b_23 e :=
  gap_iff check_9e3bf129cc3b_23 e
example : tests check_9e3bf129cc3b_23 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《云南省机构编制管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dccdfe1b95
原文节选
第三十四条（节选）　省以下垂直管理机构的职能配置、内设机构、人员编制的确定和调整，由省机构编制管理机关审批。
制定编制主体
-/
def check_9e3bf129cc3b_34 : Rule := ⟨"省以下垂直管理机构的职能配置、内设机构、人员编制的确定和调整，", "省机构", .prepare, "编制管理机关审批", false, false⟩
theorem rule_9e3bf129cc3b_34 (e : Evidence) :
    review check_9e3bf129cc3b_34 e = .missing ↔ gap check_9e3bf129cc3b_34 e :=
  gap_iff check_9e3bf129cc3b_34 e
example : tests check_9e3bf129cc3b_34 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《云南省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b12c889e2d8e
原文节选
第二十条（节选）　具体投票方式由村民选举委员会确定，
决定审批主体
-/
def check_b17795a7fa49_20 : Rule := ⟨"具体投票方式", "村民选举委员会", .decide, "确定", false, false⟩
theorem rule_b17795a7fa49_20 (e : Evidence) :
    review check_b17795a7fa49_20 e = .missing ↔ gap check_b17795a7fa49_20 e :=
  gap_iff check_b17795a7fa49_20 e
example : tests check_b17795a7fa49_20 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《云南省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b12c889e2d8e
原文节选
第三十八条（节选）　村民委员会成员的罢免、辞职、职务终止和补选结果，由村民委员会报乡级人民政府备案。
办理管理主体
-/
def check_b17795a7fa49_38 : Rule := ⟨"村民委员会成员的罢免、辞职、职务终止和补选结果，", "村民委员会报乡级人民政府", .administer, "备案", false, false⟩
theorem rule_b17795a7fa49_38 (e : Evidence) :
    review check_b17795a7fa49_38 e = .missing ↔ gap check_b17795a7fa49_38 e :=
  gap_iff check_b17795a7fa49_38 e
example : tests check_b17795a7fa49_38 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《云南省杞麓湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13457a065787d
原文节选
第四十四条（节选）　因特殊情况确需在最低运行水位以下取用杞麓湖水的，由玉溪市人民政府批准。
决定审批主体
-/
def check_3987c82b6028_44 : Rule := ⟨"因特殊情况确需在最低运行水位以下取用杞麓湖水的，", "玉溪市人民政府", .decide, "批准", false, false⟩
theorem rule_3987c82b6028_44 (e : Evidence) :
    review check_3987c82b6028_44 e = .missing ↔ gap check_3987c82b6028_44 e :=
  gap_iff check_3987c82b6028_44 e
example : tests check_3987c82b6028_44 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《云南省林地管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c610a506df
原文节选
第十条（节选）　未确定使用权的国家所有的林地，由县级以上人民政府登记造册，
办理管理主体
-/
def check_728fa0ad8392_10 : Rule := ⟨"未确定使用权的国家所有的林地，", "县级以上人民政府", .administer, "登记造册", false, false⟩
theorem rule_728fa0ad8392_10 (e : Evidence) :
    review check_728fa0ad8392_10 e = .missing ↔ gap check_728fa0ad8392_10 e :=
  gap_iff check_728fa0ad8392_10 e
example : tests check_728fa0ad8392_10 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《云南省森林条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b346f93e0c19
原文节选
第二十一条（节选）　二公顷以上不满十公顷的，由地州市林业行政主管部门审批；
决定审批主体
-/
def check_92400f06f3dc_21 : Rule := ⟨"二公顷以上不满十公顷的，", "地州市林业行政主管部门", .decide, "审批", false, false⟩
theorem rule_92400f06f3dc_21 (e : Evidence) :
    review check_92400f06f3dc_21 e = .missing ↔ gap check_92400f06f3dc_21 e :=
  gap_iff check_92400f06f3dc_21 e
example : tests check_92400f06f3dc_21 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《云南省森林条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b346f93e0c19
原文节选
第二十六条（节选）　地州市属国有林业企业事业单位的林木采伐，由地州市林业行政主管部门核发；
办理管理主体
-/
def check_92400f06f3dc_26 : Rule := ⟨"地州市属国有林业企业事业单位的林木采伐，", "地州市林业行政主管部门", .administer, "核发", false, false⟩
theorem rule_92400f06f3dc_26 (e : Evidence) :
    review check_92400f06f3dc_26 e = .missing ↔ gap check_92400f06f3dc_26 e :=
  gap_iff check_92400f06f3dc_26 e
example : tests check_92400f06f3dc_26 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《云南省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cadc3f0b44
原文节选
第四十三条（节选）　起火原因不清的，由起火单位支付；
办理管理主体
-/
def check_329dec0875f5_43 : Rule := ⟨"起火原因不清的，", "起火单位", .administer, "支付", false, false⟩
theorem rule_329dec0875f5_43 (e : Evidence) :
    review check_329dec0875f5_43 e = .missing ↔ gap check_329dec0875f5_43 e :=
  gap_iff check_329dec0875f5_43 e
example : tests check_329dec0875f5_43 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《云南省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cadc3f0b44
原文节选
第四十四条（节选）　重大森林火灾信息由省森林防火指挥机构发布。
公告发布主体
-/
def check_329dec0875f5_44 : Rule := ⟨"重大森林火灾信息", "省森林防火指挥机构", .publish, "发布", false, false⟩
theorem rule_329dec0875f5_44 (e : Evidence) :
    review check_329dec0875f5_44 e = .missing ↔ gap check_329dec0875f5_44 e :=
  gap_iff check_329dec0875f5_44 e
example : tests check_329dec0875f5_44 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《云南省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288efaca4547
原文节选
第八条（节选）　火化区的划定和调整，由县级人民政府提出方案，
制定编制主体
-/
def check_4491ad461c80_8 : Rule := ⟨"火化区的划定和调整，", "县级人民政府", .prepare, "提出方案", false, false⟩
theorem rule_4491ad461c80_8 (e : Evidence) :
    review check_4491ad461c80_8 e = .missing ↔ gap check_4491ad461c80_8 e :=
  gap_iff check_4491ad461c80_8 e
example : tests check_4491ad461c80_8 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《云南省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288efaca4547
原文节选
第二十一条（节选）　具体期限由当地县级人民政府规定。
制定编制主体
-/
def check_4491ad461c80_21 : Rule := ⟨"具体期限", "当地县级人民政府", .prepare, "规定", false, false⟩
theorem rule_4491ad461c80_21 (e : Evidence) :
    review check_4491ad461c80_21 e = .missing ↔ gap check_4491ad461c80_21 e :=
  gap_iff check_4491ad461c80_21 e
example : tests check_4491ad461c80_21 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《云南省民办教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbfedf1ac8
原文节选
第八条（节选）　实施以职业技能为主的职业资格（技能）培训的，由县级以上人力资源社会保障行政部门审批，
决定审批主体
-/
def check_3235798723b2_8 : Rule := ⟨"实施以职业技能为主的职业资格（技能）培训的，", "县级以上人力资源社会保障行政部门", .decide, "审批", false, false⟩
theorem rule_3235798723b2_8 (e : Evidence) :
    review check_3235798723b2_8 e = .missing ↔ gap check_3235798723b2_8 e :=
  gap_iff check_3235798723b2_8 e
example : tests check_3235798723b2_8 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《云南省气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019292fdd2193491
原文节选
第十条（节选）　国家规定的气象探测环境保护范围，由当地气象主管部门向城市建设规划部门备案，
办理管理主体
-/
def check_c062fce615cc_10 : Rule := ⟨"国家规定的气象探测环境保护范围，", "当地气象主管部门向城市建设规划部门", .administer, "备案", false, false⟩
theorem rule_c062fce615cc_10 (e : Evidence) :
    review check_c062fce615cc_10 e = .missing ↔ gap check_c062fce615cc_10 e :=
  gap_iff check_c062fce615cc_10 e
example : tests check_c062fce615cc_10 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《云南省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192942e46173782
原文节选
第二十四条（节选）　集体所有的土地由集体经济组织负责治理，
办理管理主体
-/
def check_abd02babb14d_24 : Rule := ⟨"集体所有的土地", "集体经济组织", .administer, "负责治理", false, false⟩
theorem rule_abd02babb14d_24 (e : Evidence) :
    review check_abd02babb14d_24 e = .missing ↔ gap check_abd02babb14d_24 e :=
  gap_iff check_abd02babb14d_24 e
example : tests check_abd02babb14d_24 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《云南省法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da00a118e7
原文节选
第二十四条（节选）　担任领导职务的国家工作人员经法律培训和考试合格者，由同级人民政府法制宣传教育主管机关颁发法律培训考试合格证书。
办理管理主体
-/
def check_1b19e59470e3_24 : Rule := ⟨"担任领导职务的国家工作人员经法律培训和考试合格者，", "同级人民政府法制宣传教育主管机关", .administer, "颁发法律培训考试合格证书", false, false⟩
theorem rule_1b19e59470e3_24 (e : Evidence) :
    review check_1b19e59470e3_24 e = .missing ↔ gap check_1b19e59470e3_24 e :=
  gap_iff check_1b19e59470e3_24 e
example : tests check_1b19e59470e3_24 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《云南省测绘条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017162e1c68231d0
原文节选
第十七条（节选）　测绘单位的测绘资质，由省人民政府测绘地理信息主管部门向社会公布。
公告发布主体
-/
def check_b472300564e1_17 : Rule := ⟨"测绘单位的测绘资质，", "省人民政府测绘地理信息主管部门", .publish, "向社会公布", false, false⟩
theorem rule_b472300564e1_17 (e : Evidence) :
    review check_b472300564e1_17 e = .missing ↔ gap check_b472300564e1_17 e :=
  gap_iff check_b472300564e1_17 e
example : tests check_b472300564e1_17 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《云南省消防条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b132c70c2db8
原文节选
第三十七条（节选）　单位组建的专职消防队、志愿消防队所需业务经费由本单位负责；
办理管理主体
-/
def check_0495550ab552_37 : Rule := ⟨"单位组建的专职消防队、志愿消防队所需业务经费", "本单位", .administer, "负责", false, false⟩
theorem rule_0495550ab552_37 (e : Evidence) :
    review check_0495550ab552_37 e = .missing ↔ gap check_0495550ab552_37 e :=
  gap_iff check_0495550ab552_37 e
example : tests check_0495550ab552_37 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《云南省渔业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284750d10666
原文节选
第十二条（节选）　具体补偿办法由省渔业行政主管部门制定，
制定编制主体
-/
def check_2d2efe5c1d31_12 : Rule := ⟨"具体补偿办法", "省渔业行政主管部门", .prepare, "制定", false, false⟩
theorem rule_2d2efe5c1d31_12 (e : Evidence) :
    review check_2d2efe5c1d31_12 e = .missing ↔ gap check_2d2efe5c1d31_12 e :=
  gap_iff check_2d2efe5c1d31_12 e
example : tests check_2d2efe5c1d31_12 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《云南省渔业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284750d10666
原文节选
第三十八条（节选）　涉及水产食品质量安全相关标准的，由省卫生行政主管部门依法制定地方标准。
制定编制主体
-/
def check_2d2efe5c1d31_38 : Rule := ⟨"涉及水产食品质量安全相关标准的，", "省卫生行政主管部门", .prepare, "制定地方标准", true, false⟩
theorem rule_2d2efe5c1d31_38 (e : Evidence) :
    review check_2d2efe5c1d31_38 e = .missing ↔ gap check_2d2efe5c1d31_38 e :=
  gap_iff check_2d2efe5c1d31_38 e
example : tests check_2d2efe5c1d31_38 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .outside, .pending, .pending] := by rfl

/- 《云南省滇池保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380a82fd2702
原文节选
第五十九条（节选）　生态保护缓冲区的湿地建设项目由昆明市滇池管理部门负责审查，
办理管理主体
-/
def check_d6c95ee6fdca_59 : Rule := ⟨"生态保护缓冲区的湿地建设项目", "昆明市滇池管理部门", .administer, "负责审查", false, false⟩
theorem rule_d6c95ee6fdca_59 (e : Evidence) :
    review check_d6c95ee6fdca_59 e = .missing ↔ gap check_d6c95ee6fdca_59 e :=
  gap_iff check_d6c95ee6fdca_59 e
example : tests check_d6c95ee6fdca_59 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《云南省澄江化石地世界自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282be3a76eec
原文节选
第八条（节选）　澄江化石地保护规划由玉溪市人民政府依法组织编制，
组织实施主体
-/
def check_f3783eef4937_8 : Rule := ⟨"澄江化石地保护规划", "玉溪市人民政府", .organize, "组织编制", true, false⟩
theorem rule_f3783eef4937_8 (e : Evidence) :
    review check_f3783eef4937_8 e = .missing ↔ gap check_f3783eef4937_8 e :=
  gap_iff check_f3783eef4937_8 e
example : tests check_f3783eef4937_8 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .pending, .met, .outside, .pending, .pending] := by rfl

/- 《云南省玉溪城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8ecf3283d
原文节选
第三十九条（节选）　城市出租汽车经营许可，由市人民政府另行规定。
制定编制主体
-/
def check_b9e686adc1df_39 : Rule := ⟨"城市出租汽车经营许可，", "市人民政府", .prepare, "规定", false, true⟩
theorem rule_b9e686adc1df_39 (e : Evidence) :
    review check_b9e686adc1df_39 e = .missing ↔ gap check_b9e686adc1df_39 e :=
  gap_iff check_b9e686adc1df_39 e
example : tests check_b9e686adc1df_39 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《云南省珍贵树种保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847d95506e9
原文节选
第二条（节选）　本省珍贵树种名录，由省林业行政主管部门组织拟定，
组织实施主体
-/
def check_6f346e22ed29_2 : Rule := ⟨"本省珍贵树种名录，", "省林业行政主管部门", .organize, "组织拟定", false, false⟩
theorem rule_6f346e22ed29_2 (e : Evidence) :
    review check_6f346e22ed29_2 e = .missing ↔ gap check_6f346e22ed29_2 e :=
  gap_iff check_6f346e22ed29_2 e
example : tests check_6f346e22ed29_2 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《云南省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1bc2d20ae
原文节选
第二十四条（节选）　一级、二级预警由省人民政府发布；
公告发布主体
-/
def check_52075afc5d6d_24 : Rule := ⟨"一级、二级预警", "省人民政府", .publish, "发布", false, false⟩
theorem rule_52075afc5d6d_24 (e : Evidence) :
    review check_52075afc5d6d_24 e = .missing ↔ gap check_52075afc5d6d_24 e :=
  gap_iff check_52075afc5d6d_24 e
example : tests check_52075afc5d6d_24 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《云南省绿化造林条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192d6f799e9148e
原文节选
第二十三条（节选）　义务植树的苗木费、管护费由林权所有单位承担。
办理管理主体
-/
def check_7b28f62dd237_23 : Rule := ⟨"义务植树的苗木费、管护费", "林权所有单位", .administer, "承担", false, false⟩
theorem rule_7b28f62dd237_23 (e : Evidence) :
    review check_7b28f62dd237_23 e = .missing ↔ gap check_7b28f62dd237_23 e :=
  gap_iff check_7b28f62dd237_23 e
example : tests check_7b28f62dd237_23 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《云南省职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e9dfe7e18
原文节选
第十四条（节选）　技术性专业（工种）的学生，经劳动行政部门的职业技能鉴定（考核）机构鉴定（考核）合格的，由劳动行政部门核发职业资格证书（技术等级证书）。
办理管理主体
-/
def check_89cfef37425b_14 : Rule := ⟨"技术性专业（工种）的学生，经劳动行政部门的职业技能鉴定（考核）机构鉴定（考核）合格的，", "劳动行政部门", .administer, "核发职业资格证书（技术等级证书）", false, false⟩
theorem rule_89cfef37425b_14 (e : Evidence) :
    review check_89cfef37425b_14 e = .missing ↔ gap check_89cfef37425b_14 e :=
  gap_iff check_89cfef37425b_14 e
example : tests check_89cfef37425b_14 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《云南省职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e9dfe7e18
原文节选
第二十三条（节选）　具体标准由同级人民政府确定。
决定审批主体
-/
def check_89cfef37425b_23 : Rule := ⟨"具体标准", "同级人民政府", .decide, "确定", false, false⟩
theorem rule_89cfef37425b_23 (e : Evidence) :
    review check_89cfef37425b_23 e = .missing ↔ gap check_89cfef37425b_23 e :=
  gap_iff check_89cfef37425b_23 e
example : tests check_89cfef37425b_23 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《云南省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c80e8208ee
原文节选
第二十八条（节选）　职工代表大会会议期间必需的经费，由企业、事业单位承担。
办理管理主体
-/
def check_70e25de10976_28 : Rule := ⟨"职工代表大会会议期间必需的经费，", "企业、事业单位", .administer, "承担", false, false⟩
theorem rule_70e25de10976_28 (e : Evidence) :
    review check_70e25de10976_28 e = .missing ↔ gap check_70e25de10976_28 e :=
  gap_iff check_70e25de10976_28 e
example : tests check_70e25de10976_28 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《云南省自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d46b83efc695d
原文节选
第四条（节选）　对保护、建设和管理自然保护区以及在有关的科学研究中做出显著成绩的单位和个人，由县级以上人民政府给予奖励。
办理管理主体
-/
def check_8c9a3280ebba_4 : Rule := ⟨"对保护、建设和管理自然保护区以及在有关的科学研究中做出显著成绩的单位和个人，", "县级以上人民政府", .administer, "给予奖励", false, false⟩
theorem rule_8c9a3280ebba_4 (e : Evidence) :
    review check_8c9a3280ebba_4 e = .missing ↔ gap check_8c9a3280ebba_4 e :=
  gap_iff check_8c9a3280ebba_4 e
example : tests check_8c9a3280ebba_4 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《云南省自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d46b83efc695d
原文节选
第十条（节选）　县（市、区）级自然保护区由同级林业草原行政主管部门管理。
办理管理主体
-/
def check_8c9a3280ebba_10 : Rule := ⟨"县（市、区）级自然保护区", "同级林业草原行政主管部门", .administer, "管理", false, false⟩
theorem rule_8c9a3280ebba_10 (e : Evidence) :
    review check_8c9a3280ebba_10 e = .missing ↔ gap check_8c9a3280ebba_10 e :=
  gap_iff check_8c9a3280ebba_10 e
example : tests check_8c9a3280ebba_10 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《云南省自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d46b83efc695d
原文节选
第十一条（节选）　省级自然保护区的建立，由自然保护区所在地的州（市）人民政府向省人民政府提出申请，
制定编制主体
-/
def check_8c9a3280ebba_11 : Rule := ⟨"省级自然保护区的建立，", "自然保护区所在地的州（市）人民政府向省人民政府", .prepare, "提出申请", false, false⟩
theorem rule_8c9a3280ebba_11 (e : Evidence) :
    review check_8c9a3280ebba_11 e = .missing ↔ gap check_8c9a3280ebba_11 e :=
  gap_iff check_8c9a3280ebba_11 e
example : tests check_8c9a3280ebba_11 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《云南省行业协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7a06526cf
原文节选
第十九条（节选）　行业协会的成立、变更、注销登记，由登记管理机关向社会公告。
公告发布主体
-/
def check_a92ef30ec1ab_19 : Rule := ⟨"行业协会的成立、变更、注销登记，", "登记管理机关", .publish, "向社会公告", false, false⟩
theorem rule_a92ef30ec1ab_19 (e : Evidence) :
    review check_a92ef30ec1ab_19 e = .missing ↔ gap check_a92ef30ec1ab_19 e :=
  gap_iff check_a92ef30ec1ab_19 e
example : tests check_a92ef30ec1ab_19 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《云南省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d46a2164c6df7
原文节选
第十九条（节选）　车身颜色由各州（市）人民政府交通运输行政主管部门确定，
决定审批主体
-/
def check_6110da471c08_19 : Rule := ⟨"车身颜色", "各州（市）人民政府交通运输行政主管部门", .decide, "确定", false, false⟩
theorem rule_6110da471c08_19 (e : Evidence) :
    review check_6110da471c08_19 e = .missing ↔ gap check_6110da471c08_19 e :=
  gap_iff check_6110da471c08_19 e
example : tests check_6110da471c08_19 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《云南省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d46a2164c6df7
原文节选
第五十三条（节选）　道路运输管理人员和道路运输协管员经费以及其他道路运输管理工作所需经费，由省人民政府规定。
制定编制主体
-/
def check_6110da471c08_53 : Rule := ⟨"道路运输管理人员和道路运输协管员经费以及其他道路运输管理工作所需经费，", "省人民政府", .prepare, "规定", false, false⟩
theorem rule_6110da471c08_53 (e : Evidence) :
    review check_6110da471c08_53 e = .missing ↔ gap check_6110da471c08_53 e :=
  gap_iff check_6110da471c08_53 e
example : tests check_6110da471c08_53 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《云南省野生植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fb5eaa36f2e53
原文节选
第十七条（节选）　具体办法由省人民政府野生植物保护主管部门制定。
制定编制主体
-/
def check_e51433ff7a1e_17 : Rule := ⟨"具体办法", "省人民政府野生植物保护主管部门", .prepare, "制定", false, false⟩
theorem rule_e51433ff7a1e_17 (e : Evidence) :
    review check_e51433ff7a1e_17 e = .missing ↔ gap check_e51433ff7a1e_17 e :=
  gap_iff check_e51433ff7a1e_17 e
example : tests check_e51433ff7a1e_17 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《云南省防洪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df8e0c1e70
原文节选
第九条（节选）　省重要江河，国、省边界江河、河段，地（州、市）边界重要的江河、河段的规划治导线由省人民政府水行政主管部门拟定，
制定编制主体
-/
def check_2ad8874db37a_9 : Rule := ⟨"省重要江河，国、省边界江河、河段，地（州、市）边界重要的江河、河段的规划治导线", "省人民政府水行政主管部门", .prepare, "拟定", false, false⟩
theorem rule_2ad8874db37a_9 (e : Evidence) :
    review check_2ad8874db37a_9 e = .missing ↔ gap check_2ad8874db37a_9 e :=
  gap_iff check_2ad8874db37a_9 e
example : tests check_2ad8874db37a_9 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《云南省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601929407d9783a5d
原文节选
第五条（节选）　县级以上人民政府抗震救灾指挥机构负责统一领导、指挥和协调本行政区域的抗震救灾工作，日常工作由同级地震工作主管部门承担。
办理管理主体
-/
def check_d4cbab675a47_5 : Rule := ⟨"县级以上人民政府抗震救灾指挥机构负责统一领导、指挥和协调本行政区域的抗震救灾工作，日常工作", "同级地震工作主管部门", .administer, "承担", false, false⟩
theorem rule_d4cbab675a47_5 (e : Evidence) :
    review check_d4cbab675a47_5 e = .missing ↔ gap check_d4cbab675a47_5 e :=
  gap_iff check_d4cbab675a47_5 e
example : tests check_d4cbab675a47_5 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《云南省陆生野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e9582061e2d62
原文节选
第八条（节选）　省重点保护陆生野生动物名录，由省人民政府组织科学论证评估，
组织实施主体
-/
def check_70c04c95a4c5_8 : Rule := ⟨"省重点保护陆生野生动物名录，", "省人民政府", .organize, "组织科学论证评估", false, false⟩
theorem rule_70c04c95a4c5_8 (e : Evidence) :
    review check_70c04c95a4c5_8 e = .missing ↔ gap check_70c04c95a4c5_8 e :=
  gap_iff check_70c04c95a4c5_8 e
example : tests check_70c04c95a4c5_8 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《云南省陆生野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e9582061e2d62
原文节选
第十六条（节选）　具体补偿办法由省人民政府制定。
制定编制主体
-/
def check_70c04c95a4c5_16 : Rule := ⟨"具体补偿办法", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_70c04c95a4c5_16 (e : Evidence) :
    review check_70c04c95a4c5_16 e = .missing ↔ gap check_70c04c95a4c5_16 e :=
  gap_iff check_70c04c95a4c5_16 e
example : tests check_70c04c95a4c5_16 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
