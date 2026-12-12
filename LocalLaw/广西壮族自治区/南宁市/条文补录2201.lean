import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《南宁市五象岭保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017baf022ca14fc0
原文节选
第十二条（节选）　五象岭保护范围内实行车辆进出管制，具体办法由五象岭保护管理机构制定并公告。
制定编制主体
-/
def check_ae646ead47a4_12 : Rule := ⟨"五象岭保护范围内实行车辆进出管制，具体办法", "五象岭保护管理机构", .prepare, "制定并公告", false, false⟩
theorem rule_ae646ead47a4_12 (e : Evidence) :
    review check_ae646ead47a4_12 e = .missing ↔ gap check_ae646ead47a4_12 e :=
  gap_iff check_ae646ead47a4_12 e
example : tests check_ae646ead47a4_12 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《南宁市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baee7c3310dcf
原文节选
第二条（节选）　公园名录的确定和调整，由市、县人民政府向社会公布。
公告发布主体
-/
def check_53f630ee850d_2 : Rule := ⟨"公园名录的确定和调整，", "市、县人民政府", .publish, "向社会公布", false, false⟩
theorem rule_53f630ee850d_2 (e : Evidence) :
    review check_53f630ee850d_2 e = .missing ↔ gap check_53f630ee850d_2 e :=
  gap_iff check_53f630ee850d_2 e
example : tests check_53f630ee850d_2 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《南宁市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baee7c3310dcf
原文节选
第五条（节选）　政府管理的公园由人民政府依法确定公园管理机构。
决定审批主体
-/
def check_53f630ee850d_5 : Rule := ⟨"政府管理的公园", "人民政府", .decide, "确定公园管理机构", true, false⟩
theorem rule_53f630ee850d_5 (e : Evidence) :
    review check_53f630ee850d_5 e = .missing ↔ gap check_53f630ee850d_5 e :=
  gap_iff check_53f630ee850d_5 e
example : tests check_53f630ee850d_5 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .pending, .met, .outside, .pending, .pending] := by rfl

/- 《南宁市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929e1b8cba57f6
原文节选
第八条（节选）　确需改变的，由土地权利人向原权属登记发证的人民政府自然资源部门提出申请，
制定编制主体
-/
def check_2a2244430007_8 : Rule := ⟨"确需改变的，", "土地权利人向原权属登记发证的人民政府自然资源部门", .prepare, "提出申请", false, false⟩
theorem rule_2a2244430007_8 (e : Evidence) :
    review check_2a2244430007_8 e = .missing ↔ gap check_2a2244430007_8 e :=
  gap_iff check_2a2244430007_8 e
example : tests check_2a2244430007_8 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《南宁市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbea683821485
原文节选
第二十六条（节选）　列入市人民代表大会会议议程的法规案，由有关的专门委员会审议，
决定审批主体
-/
def check_1cf7b48db569_26 : Rule := ⟨"列入市人民代表大会会议议程的法规案，", "有关的专门委员会", .decide, "审议", false, false⟩
theorem rule_1cf7b48db569_26 (e : Evidence) :
    review check_1cf7b48db569_26 e = .missing ↔ gap check_1cf7b48db569_26 e :=
  gap_iff check_1cf7b48db569_26 e
example : tests check_1cf7b48db569_26 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《南宁市城市供水节水条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b28f478d1f3b
原文节选
第十八条（节选）　贸易结算水表前的设施（含贸易结算水表）由城市供水企业负责，
办理管理主体
-/
def check_517714ca337b_18 : Rule := ⟨"贸易结算水表前的设施（含贸易结算水表）", "城市供水企业", .administer, "负责", false, false⟩
theorem rule_517714ca337b_18 (e : Evidence) :
    review check_517714ca337b_18 e = .missing ↔ gap check_517714ca337b_18 e :=
  gap_iff check_517714ca337b_18 e
example : tests check_517714ca337b_18 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《南宁市城市桥梁管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dba40189a98fc5ff4050
原文节选
第四条（节选）　政府、社会力量投资建设的公益性城市桥梁，由城市桥梁维护管理机构负责养护、维修和日常管理；
办理管理主体
-/
def check_3146eda80855_4 : Rule := ⟨"政府、社会力量投资建设的公益性城市桥梁，", "城市桥梁维护管理机构", .administer, "负责养护、维修和日常管理", false, false⟩
theorem rule_3146eda80855_4 (e : Evidence) :
    review check_3146eda80855_4 e = .missing ↔ gap check_3146eda80855_4 e :=
  gap_iff check_3146eda80855_4 e
example : tests check_3146eda80855_4 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《南宁市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017bab4dc4563be1
原文节选
第七条（节选）　城市轨道交通运营单位由市人民政府依法确定，
决定审批主体
-/
def check_809b243de5be_7 : Rule := ⟨"城市轨道交通运营单位", "市人民政府", .decide, "确定", true, false⟩
theorem rule_809b243de5be_7 (e : Evidence) :
    review check_809b243de5be_7 e = .missing ↔ gap check_809b243de5be_7 e :=
  gap_iff check_809b243de5be_7 e
example : tests check_809b243de5be_7 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .pending, .met, .outside, .pending, .pending] := by rfl

/- 《南宁市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017bab4dc4563be1
原文节选
第十一条（节选）　具体办法由市人民政府另行制定。
制定编制主体
-/
def check_809b243de5be_11 : Rule := ⟨"具体办法", "市人民政府", .prepare, "制定", false, true⟩
theorem rule_809b243de5be_11 (e : Evidence) :
    review check_809b243de5be_11 e = .missing ↔ gap check_809b243de5be_11 e :=
  gap_iff check_809b243de5be_11 e
example : tests check_809b243de5be_11 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《南宁市大王滩国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172cc53962f0c01
原文节选
第三十条（节选）　湿地公园实行船舶总量控制和通航管制，具体办法由市人民政府制定。
制定编制主体
-/
def check_73f5c7c48a90_30 : Rule := ⟨"湿地公园实行船舶总量控制和通航管制，具体办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_73f5c7c48a90_30 (e : Evidence) :
    review check_73f5c7c48a90_30 e = .missing ↔ gap check_73f5c7c48a90_30 e :=
  gap_iff check_73f5c7c48a90_30 e
example : tests check_73f5c7c48a90_30 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《南宁市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818996d8fa01899a4aadbd15bf
原文节选
第二十七条（节选）　对于超过国家规定水质标准排放污水损害排水设施的单位和个人，由市政主管部门收取损害排水设施补偿费。
办理管理主体
-/
def check_8307063fe04e_27 : Rule := ⟨"对于超过国家规定水质标准排放污水损害排水设施的单位和个人，", "市政主管部门", .administer, "收取损害排水设施补偿费", false, false⟩
theorem rule_8307063fe04e_27 (e : Evidence) :
    review check_8307063fe04e_27 e = .missing ↔ gap check_8307063fe04e_27 e :=
  gap_iff check_8307063fe04e_27 e
example : tests check_8307063fe04e_27 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《南宁市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016ade6ac5f50edb
原文节选
第十五条（节选）　备案的具体办法由市人民政府制定。
制定编制主体
-/
def check_3e0acf13b01c_15 : Rule := ⟨"备案的具体办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_3e0acf13b01c_15 (e : Evidence) :
    review check_3e0acf13b01c_15 e = .missing ↔ gap check_3e0acf13b01c_15 e :=
  gap_iff check_3e0acf13b01c_15 e
example : tests check_3e0acf13b01c_15 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《南宁市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbdd3a4390c7e
原文节选
第十五条（节选）　期满后墓主仍不认领的，由殡葬服务单位处理；
办理管理主体
-/
def check_cb2c1575f409_15 : Rule := ⟨"期满后墓主仍不认领的，", "殡葬服务单位", .administer, "处理", false, false⟩
theorem rule_cb2c1575f409_15 (e : Evidence) :
    review check_cb2c1575f409_15 e = .missing ↔ gap check_cb2c1575f409_15 e :=
  gap_iff check_cb2c1575f409_15 e
example : tests check_cb2c1575f409_15 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《南宁市民族教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845942604d2
原文节选
第二十二条（节选）　学生在校期间适当补贴和生活补贴标准由市、县人民政府规定。
制定编制主体
-/
def check_e5cc2164df2d_22 : Rule := ⟨"学生在校期间适当补贴和生活补贴标准", "市、县人民政府", .prepare, "规定", false, false⟩
theorem rule_e5cc2164df2d_22 (e : Evidence) :
    review check_e5cc2164df2d_22 e = .missing ↔ gap check_e5cc2164df2d_22 e :=
  gap_iff check_e5cc2164df2d_22 e
example : tests check_e5cc2164df2d_22 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《南宁市民族教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845942604d2
原文节选
第二十七条（节选）　具体奖励办法由市人民政府规定。
制定编制主体
-/
def check_e5cc2164df2d_27 : Rule := ⟨"具体奖励办法", "市人民政府", .prepare, "规定", false, false⟩
theorem rule_e5cc2164df2d_27 (e : Evidence) :
    review check_e5cc2164df2d_27 e = .missing ↔ gap check_e5cc2164df2d_27 e :=
  gap_iff check_e5cc2164df2d_27 e
example : tests check_e5cc2164df2d_27 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《南宁市民族教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845942604d2
原文节选
第三十一条（节选）　民族地区实施义务教育所需事业费和基本建设投资由市、县（区）人民政府负责筹措，
办理管理主体
-/
def check_e5cc2164df2d_31 : Rule := ⟨"民族地区实施义务教育所需事业费和基本建设投资", "市、县（区）人民政府", .administer, "负责筹措", false, false⟩
theorem rule_e5cc2164df2d_31 (e : Evidence) :
    review check_e5cc2164df2d_31 e = .missing ↔ gap check_e5cc2164df2d_31 e :=
  gap_iff check_e5cc2164df2d_31 e
example : tests check_e5cc2164df2d_31 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《南宁市民族教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845942604d2
原文节选
第三十三条（节选）　民族教育专项资金的使用由市、县（区）教育行政部门提出年度安排计划，
制定编制主体
-/
def check_e5cc2164df2d_33 : Rule := ⟨"民族教育专项资金的使用", "市、县（区）教育行政部门", .prepare, "提出年度安排计划", false, false⟩
theorem rule_e5cc2164df2d_33 (e : Evidence) :
    review check_e5cc2164df2d_33 e = .missing ↔ gap check_e5cc2164df2d_33 e :=
  gap_iff check_e5cc2164df2d_33 e
example : tests check_e5cc2164df2d_33 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《南宁市民族教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845942604d2
原文节选
第四十一条（节选）　贫困、边远的民族地区的划分由县（区）人民政府报市人民政府批准。
决定审批主体
-/
def check_e5cc2164df2d_41 : Rule := ⟨"贫困、边远的民族地区的划分", "县（区）人民政府报市人民政府", .decide, "批准", false, false⟩
theorem rule_e5cc2164df2d_41 (e : Evidence) :
    review check_e5cc2164df2d_41 e = .missing ↔ gap check_e5cc2164df2d_41 e :=
  gap_iff check_e5cc2164df2d_41 e
example : tests check_e5cc2164df2d_41 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《南宁市水库管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017baeffbcc32ca4
原文节选
第十五条（节选）　农民集体所有的水库的安全管理应急预案由乡（镇）人民政府、街道办事处制定。
制定编制主体
-/
def check_1577178cee66_15 : Rule := ⟨"农民集体所有的水库的安全管理应急预案", "乡（镇）人民政府、街道办事处", .prepare, "制定", false, false⟩
theorem rule_1577178cee66_15 (e : Evidence) :
    review check_1577178cee66_15 e = .missing ↔ gap check_1577178cee66_15 e :=
  gap_iff check_1577178cee66_15 e
example : tests check_1577178cee66_15 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《南宁市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbea31c61144d
原文节选
第八条（节选）　乡镇公共消防供水设施由乡镇人民政府负责管理维护；
办理管理主体
-/
def check_4ce3e9d15f02_8 : Rule := ⟨"乡镇公共消防供水设施", "乡镇人民政府", .administer, "负责管理维护", false, false⟩
theorem rule_4ce3e9d15f02_8 (e : Evidence) :
    review check_4ce3e9d15f02_8 e = .missing ↔ gap check_4ce3e9d15f02_8 e :=
  gap_iff check_4ce3e9d15f02_8 e
example : tests check_4ce3e9d15f02_8 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《南宁市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe9aa876132b
原文节选
第十二条（节选）　管道燃气设施的维护与更新由管道燃气经营企业依法组织实施。
组织实施主体
-/
def check_03e98c852a3e_12 : Rule := ⟨"管道燃气设施的维护与更新", "管道燃气经营企业", .organize, "组织实施", true, false⟩
theorem rule_03e98c852a3e_12 (e : Evidence) :
    review check_03e98c852a3e_12 e = .missing ↔ gap check_03e98c852a3e_12 e :=
  gap_iff check_03e98c852a3e_12 e
example : tests check_03e98c852a3e_12 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .pending, .met, .outside, .pending, .pending] := by rfl

/- 《南宁市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe9aa876132b
原文节选
第十六条（节选）　建设工程需要迁移燃气设施的，迁移费用由建设单位承担。
办理管理主体
-/
def check_03e98c852a3e_16 : Rule := ⟨"建设工程需要迁移燃气设施的，迁移费用", "建设单位", .administer, "承担", false, false⟩
theorem rule_03e98c852a3e_16 (e : Evidence) :
    review check_03e98c852a3e_16 e = .missing ↔ gap check_03e98c852a3e_16 e :=
  gap_iff check_03e98c852a3e_16 e
example : tests check_03e98c852a3e_16 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《南宁市献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cde2463b80e5f
原文节选
第十条（节选）　具体办法由市人民政府制定。
制定编制主体
-/
def check_5e714a29ce6d_10 : Rule := ⟨"具体办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_5e714a29ce6d_10 (e : Evidence) :
    review check_5e714a29ce6d_10 e = .missing ↔ gap check_5e714a29ce6d_10 e :=
  gap_iff check_5e714a29ce6d_10 e
example : tests check_5e714a29ce6d_10 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《南宁市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081749157b2017499abbff30357
原文节选
第十四条（节选）　无法确定配置（建）单位的，由市、县（区）环境卫生主管部门确定。
决定审批主体
-/
def check_6a263c1c4962_14 : Rule := ⟨"无法确定配置（建）单位的，", "市、县（区）环境卫生主管部门", .decide, "确定", false, false⟩
theorem rule_6a263c1c4962_14 (e : Evidence) :
    review check_6a263c1c4962_14 e = .missing ↔ gap check_6a263c1c4962_14 e :=
  gap_iff check_6a263c1c4962_14 e
example : tests check_6a263c1c4962_14 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《南宁市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081749157b2017499abbff30357
原文节选
第二十条（节选）　城市生活垃圾由环境卫生主管部门组织相关单位分类收集、运输。
组织实施主体
-/
def check_6a263c1c4962_20 : Rule := ⟨"城市生活垃圾", "环境卫生主管部门", .organize, "组织相关单位分类收集、运输", false, false⟩
theorem rule_6a263c1c4962_20 (e : Evidence) :
    review check_6a263c1c4962_20 e = .missing ↔ gap check_6a263c1c4962_20 e :=
  gap_iff check_6a263c1c4962_20 e
example : tests check_6a263c1c4962_20 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《南宁市西津国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017baf04d26032cf
原文节选
第六条（节选）　外围保护地带由莲塘镇、平马镇、陶圩镇人民政府负责管理。
办理管理主体
-/
def check_c5f3aacb4d97_6 : Rule := ⟨"外围保护地带", "莲塘镇、平马镇、陶圩镇人民政府", .administer, "负责管理", false, false⟩
theorem rule_c5f3aacb4d97_6 (e : Evidence) :
    review check_c5f3aacb4d97_6 e = .missing ↔ gap check_c5f3aacb4d97_6 e :=
  gap_iff check_c5f3aacb4d97_6 e
example : tests check_c5f3aacb4d97_6 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《南宁市西津国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017baf04d26032cf
原文节选
第八条（节选）　湿地公园的控制性详细规划，由横县人民政府组织编制，
组织实施主体
-/
def check_c5f3aacb4d97_8 : Rule := ⟨"湿地公园的控制性详细规划，", "横县人民政府", .organize, "组织编制", false, false⟩
theorem rule_c5f3aacb4d97_8 (e : Evidence) :
    review check_c5f3aacb4d97_8 e = .missing ↔ gap check_c5f3aacb4d97_8 e :=
  gap_iff check_c5f3aacb4d97_8 e
example : tests check_c5f3aacb4d97_8 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《南宁市西津国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017baf04d26032cf
原文节选
第二十条（节选）　具体办法由横县人民政府制定并向社会公告。
制定编制主体
-/
def check_c5f3aacb4d97_20 : Rule := ⟨"具体办法", "横县人民政府", .prepare, "制定并向社会公告", false, false⟩
theorem rule_c5f3aacb4d97_20 (e : Evidence) :
    review check_c5f3aacb4d97_20 e = .missing ↔ gap check_c5f3aacb4d97_20 e :=
  gap_iff check_c5f3aacb4d97_20 e
example : tests check_c5f3aacb4d97_20 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《南宁市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128431eb00297
原文节选
第三十条（节选）　饮用水水源的年度取水计划由水行政主管部门制定并下达。
制定编制主体
-/
def check_0c6ee43ad832_30 : Rule := ⟨"饮用水水源的年度取水计划", "水行政主管部门", .prepare, "制定并下达", false, false⟩
theorem rule_0c6ee43ad832_30 (e : Evidence) :
    review check_0c6ee43ad832_30 e = .missing ↔ gap check_0c6ee43ad832_30 e :=
  gap_iff check_0c6ee43ad832_30 e
example : tests check_0c6ee43ad832_30 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
