import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《福州市专利保护与促进若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612812a1115328
原文节选
第七条（节选）　市人民政府对被授予发明专利权的专利发明人予以奖励，发明专利的奖金数额和奖励方法由市人民政府规定。
制定编制主体
-/
def check_d30c9db2523d_7 : Rule := ⟨"市人民政府对被授予发明专利权的专利发明人予以奖励，发明专利的奖金数额和奖励方法", "市人民政府", .prepare, "规定", false, false⟩
theorem rule_d30c9db2523d_7 (e : Evidence) :
    review check_d30c9db2523d_7 e = .missing ↔ gap check_d30c9db2523d_7 e :=
  gap_iff check_d30c9db2523d_7 e
example : tests check_d30c9db2523d_7 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《福州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666ba2eb74c11
原文节选
第六十五条（节选）　常务委员会对备案规章作出的撤销决定，由常务委员会发布公告予以公布。
公告发布主体
-/
def check_9a18f0e06cd7_65 : Rule := ⟨"常务委员会对备案规章作出的撤销决定，", "常务委员会", .publish, "发布公告予以公布", false, false⟩
theorem rule_9a18f0e06cd7_65 (e : Evidence) :
    review check_9a18f0e06cd7_65 e = .missing ↔ gap check_9a18f0e06cd7_65 e :=
  gap_iff check_9a18f0e06cd7_65 e
example : tests check_9a18f0e06cd7_65 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《福州市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175725471de42e9
原文节选
第五条（节选）　市人大常委会任免事项的具体工作，由市人大常委会人事代表工作机构负责。
办理管理主体
-/
def check_06b594e3f5ab_5 : Rule := ⟨"市人大常委会任免事项的具体工作，", "市人大常委会人事代表工作机构", .administer, "负责", false, false⟩
theorem rule_06b594e3f5ab_5 (e : Evidence) :
    review check_06b594e3f5ab_5 e = .missing ↔ gap check_06b594e3f5ab_5 e :=
  gap_iff check_06b594e3f5ab_5 e
example : tests check_06b594e3f5ab_5 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《福州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bca3d44752c4
原文节选
第六十四条（节选）　市人民代表大会通过的报告、决议、决定，由市人民代表大会公布。
公告发布主体
-/
def check_89354d4785b3_64 : Rule := ⟨"市人民代表大会通过的报告、决议、决定，", "市人民代表大会", .publish, "公布", false, false⟩
theorem rule_89354d4785b3_64 (e : Evidence) :
    review check_89354d4785b3_64 e = .missing ↔ gap check_89354d4785b3_64 e :=
  gap_iff check_89354d4785b3_64 e
example : tests check_89354d4785b3_64 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《福州市保障台湾同胞投资权益若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804c3b34663
原文节选
第二十一条（节选）　本规定由福州市人民政府负责应用解释。
办理管理主体
-/
def check_5c8eb3e0c3f6_21 : Rule := ⟨"本规定", "福州市人民政府", .administer, "负责应用解释", false, false⟩
theorem rule_5c8eb3e0c3f6_21 (e : Evidence) :
    review check_5c8eb3e0c3f6_21 e = .missing ↔ gap check_5c8eb3e0c3f6_21 e :=
  gap_iff check_5c8eb3e0c3f6_21 e
example : tests check_5c8eb3e0c3f6_21 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《福州市农业技术推广若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128007e7041d4
原文节选
第二十一条（节选）　本规定由福州市人民政府负责解释。
办理管理主体
-/
def check_10ebe3a58610_21 : Rule := ⟨"本规定", "福州市人民政府", .administer, "负责解释", false, false⟩
theorem rule_10ebe3a58610_21 (e : Evidence) :
    review check_10ebe3a58610_21 e = .missing ↔ gap check_10ebe3a58610_21 e :=
  gap_iff check_10ebe3a58610_21 e
example : tests check_10ebe3a58610_21 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《福州市地下热水(温泉)管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecef872ca7
原文节选
第二十二条（节选）　温泉水井(含一级温泉保护区内冷水机井)需要报废时，由市温泉主管部门核定，
决定审批主体
-/
def check_dd06532b5e90_22 : Rule := ⟨"温泉水井(含一级温泉保护区内冷水机井)需要报废时，", "市温泉主管部门", .decide, "核定", false, false⟩
theorem rule_dd06532b5e90_22 (e : Evidence) :
    review check_dd06532b5e90_22 e = .missing ↔ gap check_dd06532b5e90_22 e :=
  gap_iff check_dd06532b5e90_22 e
example : tests check_dd06532b5e90_22 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《福州市地下热水(温泉)管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecef872ca7
原文节选
第二十四条（节选）　科研部门在人工回灌试验成功后，由市温泉主管部门负责回灌管理工作。
办理管理主体
-/
def check_dd06532b5e90_24 : Rule := ⟨"科研部门在人工回灌试验成功后，", "市温泉主管部门", .administer, "负责回灌管理工作", false, false⟩
theorem rule_dd06532b5e90_24 (e : Evidence) :
    review check_dd06532b5e90_24 e = .missing ↔ gap check_dd06532b5e90_24 e :=
  gap_iff check_dd06532b5e90_24 e
example : tests check_dd06532b5e90_24 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《福州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802d94b4479
原文节选
第十二条（节选）　乡规划、村庄规划由镇、乡人民政府组织编制，
组织实施主体
-/
def check_563a7d952d40_12 : Rule := ⟨"乡规划、村庄规划", "镇、乡人民政府", .organize, "组织编制", false, false⟩
theorem rule_563a7d952d40_12 (e : Evidence) :
    review check_563a7d952d40_12 e = .missing ↔ gap check_563a7d952d40_12 e :=
  gap_iff check_563a7d952d40_12 e
example : tests check_563a7d952d40_12 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《福州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802d94b4479
原文节选
第十五条（节选）　重点区域及范围由市人民政府审定公布。
决定审批主体
-/
def check_563a7d952d40_15 : Rule := ⟨"重点区域及范围", "市人民政府", .decide, "审定公布", false, false⟩
theorem rule_563a7d952d40_15 (e : Evidence) :
    review check_563a7d952d40_15 e = .missing ↔ gap check_563a7d952d40_15 e :=
  gap_iff check_563a7d952d40_15 e
example : tests check_563a7d952d40_15 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《福州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802d94b4479
原文节选
第十六条（节选）　法律、法规未规定的，由同级人民政府审批。
决定审批主体
-/
def check_563a7d952d40_16 : Rule := ⟨"法律、法规未规定的，", "同级人民政府", .decide, "审批", false, false⟩
theorem rule_563a7d952d40_16 (e : Evidence) :
    review check_563a7d952d40_16 e = .missing ↔ gap check_563a7d952d40_16 e :=
  gap_iff check_563a7d952d40_16 e
example : tests check_563a7d952d40_16 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《福州市城市供水管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128004f9b419c
原文节选
第三十五条（节选）　公共消火栓由供水企业负责维修，
办理管理主体
-/
def check_d57f67a8d2c5_35 : Rule := ⟨"公共消火栓", "供水企业", .administer, "负责维修", false, false⟩
theorem rule_d57f67a8d2c5_35 (e : Evidence) :
    review check_d57f67a8d2c5_35 e = .missing ↔ gap check_d57f67a8d2c5_35 e :=
  gap_iff check_d57f67a8d2c5_35 e
example : tests check_d57f67a8d2c5_35 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《福州市城市公园管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864a98b239a
原文节选
第二条（节选）　公园的具体名录由市人民政府公布。
公告发布主体
-/
def check_db2744900f6b_2 : Rule := ⟨"公园的具体名录", "市人民政府", .publish, "公布", false, false⟩
theorem rule_db2744900f6b_2 (e : Evidence) :
    review check_db2744900f6b_2 e = .missing ↔ gap check_db2744900f6b_2 e :=
  gap_iff check_db2744900f6b_2 e
example : tests check_db2744900f6b_2 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《福州市城市公园管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864a98b239a
原文节选
第二十三条（节选）　特殊情况经市人民政府批准收费的公园，收费标准由价格主管部门确定。
决定审批主体
-/
def check_db2744900f6b_23 : Rule := ⟨"特殊情况经市人民政府批准收费的公园，收费标准", "价格主管部门", .decide, "确定", false, false⟩
theorem rule_db2744900f6b_23 (e : Evidence) :
    review check_db2744900f6b_23 e = .missing ↔ gap check_db2744900f6b_23 e :=
  gap_iff check_db2744900f6b_23 e
example : tests check_db2744900f6b_23 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《福州市城市排水设施建设与管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18002f3430f6b
原文节选
第三十二条（节选）　本办法的具体应用解释，由福州市人民政府负责。
办理管理主体
-/
def check_148c18c0bd02_32 : Rule := ⟨"本办法的具体应用解释，", "福州市人民政府", .administer, "负责", false, false⟩
theorem rule_148c18c0bd02_32 (e : Evidence) :
    review check_148c18c0bd02_32 e = .missing ↔ gap check_148c18c0bd02_32 e :=
  gap_iff check_148c18c0bd02_32 e
example : tests check_148c18c0bd02_32 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《福州市城市部分社会事业设施建设和保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128637403227d
原文节选
第十条（节选）　由社会事业设施使用单位持其主管部门审核意见和房地产权属证书或直管公房租赁合同，
决定审批主体
-/
def check_e974e3eb899a_10 : Rule := ⟨"", "社会事业设施使用单位持其主管部门", .decide, "审核意见和房地产权属证书或直管公房租赁合同", false, false⟩
theorem rule_e974e3eb899a_10 (e : Evidence) :
    review check_e974e3eb899a_10 e = .missing ↔ gap check_e974e3eb899a_10 e :=
  gap_iff check_e974e3eb899a_10 e
example : tests check_e974e3eb899a_10 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《福州市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a17fffefbb0e24
原文节选
第二十条（节选）　道路两侧和居民区的公共厕所、倒桶点由环境卫生管理部门组织管理、保洁，
组织实施主体
-/
def check_37220ab34002_20 : Rule := ⟨"道路两侧和居民区的公共厕所、倒桶点", "环境卫生管理部门", .organize, "组织管理、保洁", false, false⟩
theorem rule_37220ab34002_20 (e : Evidence) :
    review check_37220ab34002_20 e = .missing ↔ gap check_37220ab34002_20 e :=
  gap_iff check_37220ab34002_20 e
example : tests check_37220ab34002_20 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《福州市广播电视设施建设与管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286370282279
原文节选
第八条（节选）　其他广播电视发射、接收、传输等设施由广播电视设施管理单位负责建设。
办理管理主体
-/
def check_30e244866e2f_8 : Rule := ⟨"其他广播电视发射、接收、传输等设施", "广播电视设施管理单位", .administer, "负责建设", false, false⟩
theorem rule_30e244866e2f_8 (e : Evidence) :
    review check_30e244866e2f_8 e = .missing ↔ gap check_30e244866e2f_8 e :=
  gap_iff check_30e244866e2f_8 e
example : tests check_30e244866e2f_8 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《福州市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280105d64276
原文节选
第三十一条（节选）　星级评定和激励制度由市人民政府制定。
制定编制主体
-/
def check_7493a0f21be0_31 : Rule := ⟨"星级评定和激励制度", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_7493a0f21be0_31 (e : Evidence) :
    review check_7493a0f21be0_31 e = .missing ↔ gap check_7493a0f21be0_31 e :=
  gap_iff check_7493a0f21be0_31 e
example : tests check_7493a0f21be0_31 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《福州市户外广告设置管理办法》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2df58c6642fe
原文节选
第十六条（节选）　利用公共资源设置商业广告的，其使用权取得实行有偿使用制度，具体办法由市人民政府制定。
制定编制主体
-/
def check_b3f0046e0a4e_16 : Rule := ⟨"利用公共资源设置商业广告的，其使用权取得实行有偿使用制度，具体办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_b3f0046e0a4e_16 (e : Evidence) :
    review check_b3f0046e0a4e_16 e = .missing ↔ gap check_b3f0046e0a4e_16 e :=
  gap_iff check_b3f0046e0a4e_16 e
example : tests check_b3f0046e0a4e_16 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《福州市户外广告设置管理办法》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2df58c6642fe
原文节选
第四十三条（节选）　临时性户外广告的设置管理办法，由市人民政府另行制定。
制定编制主体
-/
def check_b3f0046e0a4e_43 : Rule := ⟨"临时性户外广告的设置管理办法，", "市人民政府", .prepare, "制定", false, true⟩
theorem rule_b3f0046e0a4e_43 (e : Evidence) :
    review check_b3f0046e0a4e_43 e = .missing ↔ gap check_b3f0046e0a4e_43 e :=
  gap_iff check_b3f0046e0a4e_43 e
example : tests check_b3f0046e0a4e_43 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《福州市水工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a180040d210e69
原文节选
第十二条（节选）　其他小型水工程由乡（镇）人民政府管理。
办理管理主体
-/
def check_2a1923a44b40_12 : Rule := ⟨"其他小型水工程", "乡（镇）人民政府", .administer, "管理", false, false⟩
theorem rule_2a1923a44b40_12 (e : Evidence) :
    review check_2a1923a44b40_12 e = .missing ↔ gap check_2a1923a44b40_12 e :=
  gap_iff check_2a1923a44b40_12 e
example : tests check_2a1923a44b40_12 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《福州市水工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a180040d210e69
原文节选
第十六条（节选）　堤防的堤身、背水坡、迎水坡及坡脚线外延至水域，由市、县（市）水行政主管部门负责管理、维修和养护。
办理管理主体
-/
def check_2a1923a44b40_16 : Rule := ⟨"堤防的堤身、背水坡、迎水坡及坡脚线外延至水域，", "市、县（市）水行政主管部门", .administer, "负责管理、维修和养护", false, false⟩
theorem rule_2a1923a44b40_16 (e : Evidence) :
    review check_2a1923a44b40_16 e = .missing ↔ gap check_2a1923a44b40_16 e :=
  gap_iff check_2a1923a44b40_16 e
example : tests check_2a1923a44b40_16 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《福州市河道防洪岸线管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852b7791265
原文节选
第七条（节选）　防洪工程建成后，新增未依法确定为集体所有的土地属国家所有，由土地管理部门登记造册。
办理管理主体
-/
def check_934be0f954a0_7 : Rule := ⟨"防洪工程建成后，新增未依法确定为集体所有的土地属国家所有，", "土地管理部门", .administer, "登记造册", false, false⟩
theorem rule_934be0f954a0_7 (e : Evidence) :
    review check_934be0f954a0_7 e = .missing ↔ gap check_934be0f954a0_7 e :=
  gap_iff check_934be0f954a0_7 e
example : tests check_934be0f954a0_7 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《福州市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7ef9c8c5601
原文节选
第三十九条（节选）　发生较大火灾事故的，由市人民政府负责组织调查处理；
办理管理主体
-/
def check_31bbeea1599a_39 : Rule := ⟨"发生较大火灾事故的，", "市人民政府", .administer, "负责组织调查处理", false, false⟩
theorem rule_31bbeea1599a_39 (e : Evidence) :
    review check_31bbeea1599a_39 e = .missing ↔ gap check_31bbeea1599a_39 e :=
  gap_iff check_31bbeea1599a_39 e
example : tests check_31bbeea1599a_39 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《福州市燃气管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d9a281cd2
原文节选
第三十一条（节选）　城市建设工程确需拆迁燃气设施的，建设单位应与燃气经营企业商定方案，由燃气经营企业负责施工，
办理管理主体
-/
def check_101afdfa5aa6_31 : Rule := ⟨"城市建设工程确需拆迁燃气设施的，建设单位应与燃气经营企业商定方案，", "燃气经营企业", .administer, "负责施工", false, false⟩
theorem rule_101afdfa5aa6_31 (e : Evidence) :
    review check_101afdfa5aa6_31 e = .missing ↔ gap check_101afdfa5aa6_31 e :=
  gap_iff check_101afdfa5aa6_31 e
example : tests check_101afdfa5aa6_31 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《福州市燃气管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d9a281cd2
原文节选
第四十二条（节选）　本办法由福州市人民政府负责应用解释。
办理管理主体
-/
def check_101afdfa5aa6_42 : Rule := ⟨"本办法", "福州市人民政府", .administer, "负责应用解释", false, false⟩
theorem rule_101afdfa5aa6_42 (e : Evidence) :
    review check_101afdfa5aa6_42 e = .missing ↔ gap check_101afdfa5aa6_42 e :=
  gap_iff check_101afdfa5aa6_42 e
example : tests check_101afdfa5aa6_42 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《福州市私营企业权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863fd8b22f6
原文节选
第十九条（节选）　专业技术资格(职称)、技术等级评定由市工商业联合会或市私营企业协会组织申报，
组织实施主体
-/
def check_25865606be1a_19 : Rule := ⟨"专业技术资格(职称)、技术等级评定", "市工商业联合会或市私营企业协会", .organize, "组织申报", false, false⟩
theorem rule_25865606be1a_19 (e : Evidence) :
    review check_25865606be1a_19 e = .missing ↔ gap check_25865606be1a_19 e :=
  gap_iff check_25865606be1a_19 e
example : tests check_25865606be1a_19 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《福州市绿化保护带若干规定》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3435fa8d6264
原文节选
第六条（节选）　绿化保护带内现有宜林荒山、迹地和退耕还林坡地，由山权单位和农村集体经济组织负责，
办理管理主体
-/
def check_f7de1b83eb1d_6 : Rule := ⟨"绿化保护带内现有宜林荒山、迹地和退耕还林坡地，", "山权单位和农村集体经济组织", .administer, "负责", false, false⟩
theorem rule_f7de1b83eb1d_6 (e : Evidence) :
    review check_f7de1b83eb1d_6 e = .missing ↔ gap check_f7de1b83eb1d_6 e :=
  gap_iff check_f7de1b83eb1d_6 e
example : tests check_f7de1b83eb1d_6 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《福州市绿化保护带若干规定》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3435fa8d6264
原文节选
第二十一条（节选）　本规定由福州市人民政府负责应用解释。
办理管理主体
-/
def check_f7de1b83eb1d_21 : Rule := ⟨"本规定", "福州市人民政府", .administer, "负责应用解释", false, false⟩
theorem rule_f7de1b83eb1d_21 (e : Evidence) :
    review check_f7de1b83eb1d_21 e = .missing ↔ gap check_f7de1b83eb1d_21 e :=
  gap_iff check_f7de1b83eb1d_21 e
example : tests check_f7de1b83eb1d_21 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《福州市蔬菜基地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286093da1fb4
原文节选
第十七条（节选）　新菜地开发建设基金由市土地管理部门负责收取。
办理管理主体
-/
def check_32a5609c54be_17 : Rule := ⟨"新菜地开发建设基金", "市土地管理部门", .administer, "负责收取", false, false⟩
theorem rule_32a5609c54be_17 (e : Evidence) :
    review check_32a5609c54be_17 e = .missing ↔ gap check_32a5609c54be_17 e :=
  gap_iff check_32a5609c54be_17 e
example : tests check_32a5609c54be_17 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《福州市蔬菜基地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286093da1fb4
原文节选
第十八条（节选）　新菜地开发建设基金实行财政专户存储，由市蔬菜行政主管部门负责专项用于蔬菜基地的改造、开发建设和必要的管理费用等。
办理管理主体
-/
def check_32a5609c54be_18 : Rule := ⟨"新菜地开发建设基金实行财政专户存储，", "市蔬菜行政主管部门", .administer, "负责专项用于蔬菜基地的改造、开发建设和必要的管理费用等", false, false⟩
theorem rule_32a5609c54be_18 (e : Evidence) :
    review check_32a5609c54be_18 e = .missing ↔ gap check_32a5609c54be_18 e :=
  gap_iff check_32a5609c54be_18 e
example : tests check_32a5609c54be_18 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《福州市蔬菜基地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286093da1fb4
原文节选
第三十条（节选）　新菜地开发建设基金缴纳的标准，由市人民政府规定。
制定编制主体
-/
def check_32a5609c54be_30 : Rule := ⟨"新菜地开发建设基金缴纳的标准，", "市人民政府", .prepare, "规定", false, false⟩
theorem rule_32a5609c54be_30 (e : Evidence) :
    review check_32a5609c54be_30 e = .missing ↔ gap check_32a5609c54be_30 e :=
  gap_iff check_32a5609c54be_30 e
example : tests check_32a5609c54be_30 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《福州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4b9a834d9
原文节选
第十八条（节选）　具体办法由市人民政府依法制定。
制定编制主体
-/
def check_c1c8ed7b74ac_18 : Rule := ⟨"具体办法", "市人民政府", .prepare, "制定", true, false⟩
theorem rule_c1c8ed7b74ac_18 (e : Evidence) :
    review check_c1c8ed7b74ac_18 e = .missing ↔ gap check_c1c8ed7b74ac_18 e :=
  gap_iff check_c1c8ed7b74ac_18 e
example : tests check_c1c8ed7b74ac_18 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .outside, .pending, .pending] := by rfl

/- 《福州市闽菜技艺文化保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e864a5fe0
原文节选
第十四条（节选）　闽菜技艺项目代表性传承人及工作室评定和管理的具体办法，由市人民政府另行制定。
制定编制主体
-/
def check_00618cc66b09_14 : Rule := ⟨"闽菜技艺项目代表性传承人及工作室评定和管理的具体办法，", "市人民政府", .prepare, "制定", false, true⟩
theorem rule_00618cc66b09_14 (e : Evidence) :
    review check_00618cc66b09_14 e = .missing ↔ gap check_00618cc66b09_14 e :=
  gap_iff check_00618cc66b09_14 e
example : tests check_00618cc66b09_14 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《福州长乐国际机场保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed8d152d48
原文节选
第三十五条（节选）　依法划定的机场规划用地区域、净空保护区域、电磁环境保护区域，由福州市人民政府公布。
公告发布主体
-/
def check_e74110da441e_35 : Rule := ⟨"依法划定的机场规划用地区域、净空保护区域、电磁环境保护区域，", "福州市人民政府", .publish, "公布", false, false⟩
theorem rule_e74110da441e_35 (e : Evidence) :
    review check_e74110da441e_35 e = .missing ↔ gap check_e74110da441e_35 e :=
  gap_iff check_e74110da441e_35 e
example : tests check_e74110da441e_35 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《福清融侨经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128657a262458
原文节选
第三十五条（节选）　开发区内的税收收入分成，按照财政管理体制的规定原则，由省人民政府确定。
决定审批主体
-/
def check_30687452a989_35 : Rule := ⟨"开发区内的税收收入分成，按照财政管理体制的规定原则，", "省人民政府", .decide, "确定", false, false⟩
theorem rule_30687452a989_35 (e : Evidence) :
    review check_30687452a989_35 e = .missing ↔ gap check_30687452a989_35 e :=
  gap_iff check_30687452a989_35 e
example : tests check_30687452a989_35 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
