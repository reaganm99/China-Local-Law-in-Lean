import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《长春市人民代表大会专门委员会工作规则》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188244188375e50
原文节选
第二条（节选）　专门委员会的设立、撤销及名称变动，由市人民代表大会决定。
决定审批主体
-/
def check_0aaffe2a5415_2 : Rule := ⟨"专门委员会的设立、撤销及名称变动，", "市人民代表大会", .decide, "决定", false, false⟩
theorem rule_0aaffe2a5415_2 (e : Evidence) :
    review check_0aaffe2a5415_2 e = .missing ↔ gap check_0aaffe2a5415_2 e :=
  gap_iff check_0aaffe2a5415_2 e
example : tests check_0aaffe2a5415_2 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《长春市人民代表大会专门委员会工作规则》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188244188375e50
原文节选
第十一条（节选）　在每年年底前，提出与本委员会职责相关的执法检查的建议议题，由常务委员会办事机构拟订常务委员会执法检查年度计划，
制定编制主体
-/
def check_0aaffe2a5415_11 : Rule := ⟨"在每年年底前，提出与本委员会职责相关的执法检查的建议议题，", "常务委员会办事机构", .prepare, "拟订常务委员会执法检查年度计划", false, false⟩
theorem rule_0aaffe2a5415_11 (e : Evidence) :
    review check_0aaffe2a5415_11 e = .missing ↔ gap check_0aaffe2a5415_11 e :=
  gap_iff check_0aaffe2a5415_11 e
example : tests check_0aaffe2a5415_11 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《长春市人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188245484285e71
原文节选
第二十二条（节选）　如果会议期间不能查清，由主任会议决定暂不交付表决。
决定审批主体
-/
def check_ca8334b4bb06_22 : Rule := ⟨"如果会议期间不能查清，", "主任会议", .decide, "决定暂不交付表决", false, false⟩
theorem rule_ca8334b4bb06_22 (e : Evidence) :
    review check_ca8334b4bb06_22 e = .missing ↔ gap check_ca8334b4bb06_22 e :=
  gap_iff check_ca8334b4bb06_22 e
example : tests check_ca8334b4bb06_22 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《长春市人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188245484285e71
原文节选
第三十一条（节选）　市人大常委会组成人员和市人大专门委员会组成人员的市人大代表职务被罢免的，所担任的市人大常委会和市人大专门委员会的职务相应撤销，由市人大常委会公告。
公告发布主体
-/
def check_ca8334b4bb06_31 : Rule := ⟨"市人大常委会组成人员和市人大专门委员会组成人员的市人大代表职务被罢免的，所担任的市人大常委会和市人大专门委员会的职务相应撤销，", "市人大常委会", .publish, "公告", false, false⟩
theorem rule_ca8334b4bb06_31 (e : Evidence) :
    review check_ca8334b4bb06_31 e = .missing ↔ gap check_ca8334b4bb06_31 e :=
  gap_iff check_ca8334b4bb06_31 e
example : tests check_ca8334b4bb06_31 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《长春市人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188245484285e71
原文节选
第三十二条（节选）　市人大常委会会议通过的人事任免名单，由市人大常委会公告，
公告发布主体
-/
def check_ca8334b4bb06_32 : Rule := ⟨"市人大常委会会议通过的人事任免名单，", "市人大常委会", .publish, "公告", false, false⟩
theorem rule_ca8334b4bb06_32 (e : Evidence) :
    review check_ca8334b4bb06_32 e = .missing ↔ gap check_ca8334b4bb06_32 e :=
  gap_iff check_ca8334b4bb06_32 e
example : tests check_ca8334b4bb06_32 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《长春市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188243c0d955e3e
原文节选
第八条（节选）　会议日程由主任会议决定。
决定审批主体
-/
def check_9873515ea450_8 : Rule := ⟨"会议日程", "主任会议", .decide, "决定", false, false⟩
theorem rule_9873515ea450_8 (e : Evidence) :
    review check_9873515ea450_8 e = .missing ↔ gap check_9873515ea450_8 e :=
  gap_iff check_9873515ea450_8 e
example : tests check_9873515ea450_8 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《长春市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188243c0d955e3e
原文节选
第十七条（节选）　常务委员会会议纪要由常务委员会办事机构负责整理，
办理管理主体
-/
def check_9873515ea450_17 : Rule := ⟨"常务委员会会议纪要", "常务委员会办事机构", .administer, "负责整理", false, false⟩
theorem rule_9873515ea450_17 (e : Evidence) :
    review check_9873515ea450_17 e = .missing ↔ gap check_9873515ea450_17 e :=
  gap_iff check_9873515ea450_17 e
example : tests check_9873515ea450_17 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《长春市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188243c0d955e3e
原文节选
第四十九条（节选）　常务委员会通过的其他决议、决定，由常务委员会公布。
公告发布主体
-/
def check_9873515ea450_49 : Rule := ⟨"常务委员会通过的其他决议、决定，", "常务委员会", .publish, "公布", false, false⟩
theorem rule_9873515ea450_49 (e : Evidence) :
    review check_9873515ea450_49 e = .missing ↔ gap check_9873515ea450_49 e :=
  gap_iff check_9873515ea450_49 e
example : tests check_9873515ea450_49 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《长春市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a185495b55683c
原文节选
第六条（节选）　会议召开的日期由市人民代表大会常务委员会决定并予以公布。
决定审批主体
-/
def check_ba56b5dabdff_6 : Rule := ⟨"会议召开的日期", "市人民代表大会常务委员会", .decide, "决定并予以公布", false, false⟩
theorem rule_ba56b5dabdff_6 (e : Evidence) :
    review check_ba56b5dabdff_6 e = .missing ↔ gap check_ba56b5dabdff_6 e :=
  gap_iff check_ba56b5dabdff_6 e
example : tests check_ba56b5dabdff_6 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《长春市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e756091d82678
原文节选
第十八条（节选）　既有的与城市公共供水设施相连接的居民住宅二次供水设施的改造、移交及日常管理，由市、县（市）区人民政府制定具体办法。
制定编制主体
-/
def check_7b8391d0e3f8_18 : Rule := ⟨"既有的与城市公共供水设施相连接的居民住宅二次供水设施的改造、移交及日常管理，", "市、县（市）区人民政府", .prepare, "制定具体办法", false, false⟩
theorem rule_7b8391d0e3f8_18 (e : Evidence) :
    review check_7b8391d0e3f8_18 e = .missing ↔ gap check_7b8391d0e3f8_18 e :=
  gap_iff check_7b8391d0e3f8_18 e
example : tests check_7b8391d0e3f8_18 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《长春市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e756091d82678
原文节选
第二十六条（节选）　没有实际管理单位的，由县（市）区人民政府确定责任单位进行管理和维护。
决定审批主体
-/
def check_7b8391d0e3f8_26 : Rule := ⟨"没有实际管理单位的，", "县（市）区人民政府", .decide, "确定责任单位进行管理和维护", false, false⟩
theorem rule_7b8391d0e3f8_26 (e : Evidence) :
    review check_7b8391d0e3f8_26 e = .missing ↔ gap check_7b8391d0e3f8_26 e :=
  gap_iff check_7b8391d0e3f8_26 e
example : tests check_7b8391d0e3f8_26 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《长春市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e756091d82678
原文节选
第五十四条（节选）　生活用水价格按保本微利、补偿成本、公平负担的原则由县（市）区人民政府确定。
决定审批主体
-/
def check_7b8391d0e3f8_54 : Rule := ⟨"生活用水价格按保本微利、补偿成本、公平负担的原则", "县（市）区人民政府", .decide, "确定", false, false⟩
theorem rule_7b8391d0e3f8_54 (e : Evidence) :
    review check_7b8391d0e3f8_54 e = .missing ↔ gap check_7b8391d0e3f8_54 e :=
  gap_iff check_7b8391d0e3f8_54 e
example : tests check_7b8391d0e3f8_54 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《长春市保护老年人合法权益条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282258096443
原文节选
第十六条（节选）　集体所有制企业参加统筹的，由人民保险公司负责解决；
办理管理主体
-/
def check_80470668d3a0_16 : Rule := ⟨"集体所有制企业参加统筹的，", "人民保险公司", .administer, "负责解决", false, false⟩
theorem rule_80470668d3a0_16 (e : Evidence) :
    review check_80470668d3a0_16 e = .missing ↔ gap check_80470668d3a0_16 e :=
  gap_iff check_80470668d3a0_16 e
example : tests check_80470668d3a0_16 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《长春市全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8231d38b4
原文节选
第十五条（节选）　利用体育彩票公益金配建的公共体育设施，由受赠单位负责设施的日常管理和维护，
办理管理主体
-/
def check_a12901c45cbf_15 : Rule := ⟨"利用体育彩票公益金配建的公共体育设施，", "受赠单位", .administer, "负责设施的日常管理和维护", false, false⟩
theorem rule_a12901c45cbf_15 (e : Evidence) :
    review check_a12901c45cbf_15 e = .missing ↔ gap check_a12901c45cbf_15 e :=
  gap_iff check_a12901c45cbf_15 e
example : tests check_a12901c45cbf_15 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《长春市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7b519bb726b8
原文节选
第三条（节选）　公园的名录由市人民政府公布。
公告发布主体
-/
def check_5dd8178d2b35_3 : Rule := ⟨"公园的名录", "市人民政府", .publish, "公布", false, false⟩
theorem rule_5dd8178d2b35_3 (e : Evidence) :
    review check_5dd8178d2b35_3 e = .missing ↔ gap check_5dd8178d2b35_3 e :=
  gap_iff check_5dd8178d2b35_3 e
example : tests check_5dd8178d2b35_3 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《长春市农业技术推广条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814b7a25557
原文节选
第三十条（节选）　对连续从事农业技术推广工作二十五年以上的农业技术推广人员，由市人民政府颁发农业技术推广荣誉证书。
办理管理主体
-/
def check_f2cfa542b52f_30 : Rule := ⟨"对连续从事农业技术推广工作二十五年以上的农业技术推广人员，", "市人民政府", .administer, "颁发农业技术推广荣誉证书", false, false⟩
theorem rule_f2cfa542b52f_30 (e : Evidence) :
    review check_f2cfa542b52f_30 e = .missing ↔ gap check_f2cfa542b52f_30 e :=
  gap_iff check_f2cfa542b52f_30 e
example : tests check_f2cfa542b52f_30 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《长春市农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e755b68e25f63
原文节选
第二十四条（节选）　农业机械作业质量标准由市农业机械管理部门制定，
制定编制主体
-/
def check_9a302beea501_24 : Rule := ⟨"农业机械作业质量标准", "市农业机械管理部门", .prepare, "制定", false, false⟩
theorem rule_9a302beea501_24 (e : Evidence) :
    review check_9a302beea501_24 e = .missing ↔ gap check_9a302beea501_24 e :=
  gap_iff check_9a302beea501_24 e
example : tests check_9a302beea501_24 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《长春市农村供水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666957c357ace
原文节选
第十九条（节选）　农村集中供水水价由县（市）区人民政府价格主管部门核定。
决定审批主体
-/
def check_6c3174938729_19 : Rule := ⟨"农村集中供水水价", "县（市）区人民政府价格主管部门", .decide, "核定", false, false⟩
theorem rule_6c3174938729_19 (e : Evidence) :
    review check_6c3174938729_19 e = .missing ↔ gap check_6c3174938729_19 e :=
  gap_iff check_6c3174938729_19 e
example : tests check_6c3174938729_19 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《长春市制定地方性法规的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287473b5325c
原文节选
第四十四条（节选）　常务委员会法制工作委员会研究拟订法规解释草案，由主任会议决定列入常务委员会会议议程。
决定审批主体
-/
def check_3808b0159140_44 : Rule := ⟨"常务委员会法制工作委员会研究拟订法规解释草案，", "主任会议", .decide, "决定列入常务委员会会议议程", false, false⟩
theorem rule_3808b0159140_44 (e : Evidence) :
    review check_3808b0159140_44 e = .missing ↔ gap check_3808b0159140_44 e :=
  gap_iff check_3808b0159140_44 e
example : tests check_3808b0159140_44 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《长春市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941098681647e2
原文节选
第十八条（节选）　市区范围的历史文化街区保护规划由市人民政府组织编制，
组织实施主体
-/
def check_f7ea3c4dc2b8_18 : Rule := ⟨"市区范围的历史文化街区保护规划", "市人民政府", .organize, "组织编制", false, false⟩
theorem rule_f7ea3c4dc2b8_18 (e : Evidence) :
    review check_f7ea3c4dc2b8_18 e = .missing ↔ gap check_f7ea3c4dc2b8_18 e :=
  gap_iff check_f7ea3c4dc2b8_18 e
example : tests check_f7ea3c4dc2b8_18 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《长春市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8349038c8
原文节选
第十二条（节选）　城乡规划委员会的组成形式、议事制度等由市、县（市）人民政府制定。
制定编制主体
-/
def check_5152916e18a2_12 : Rule := ⟨"城乡规划委员会的组成形式、议事制度等", "市、县（市）人民政府", .prepare, "制定", false, false⟩
theorem rule_5152916e18a2_12 (e : Evidence) :
    review check_5152916e18a2_12 e = .missing ↔ gap check_5152916e18a2_12 e :=
  gap_iff check_5152916e18a2_12 e
example : tests check_5152916e18a2_12 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《长春市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8349038c8
原文节选
第十三条（节选）　本市城市总体规划由市人民政府组织编制，
组织实施主体
-/
def check_5152916e18a2_13 : Rule := ⟨"本市城市总体规划", "市人民政府", .organize, "组织编制", false, false⟩
theorem rule_5152916e18a2_13 (e : Evidence) :
    review check_5152916e18a2_13 e = .missing ↔ gap check_5152916e18a2_13 e :=
  gap_iff check_5152916e18a2_13 e
example : tests check_5152916e18a2_13 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《长春市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8349038c8
原文节选
第十七条（节选）　县（市）所辖的其他镇的控制性详细规划由镇人民政府组织编制，
组织实施主体
-/
def check_5152916e18a2_17 : Rule := ⟨"县（市）所辖的其他镇的控制性详细规划", "镇人民政府", .organize, "组织编制", false, false⟩
theorem rule_5152916e18a2_17 (e : Evidence) :
    review check_5152916e18a2_17 e = .missing ↔ gap check_5152916e18a2_17 e :=
  gap_iff check_5152916e18a2_17 e
example : tests check_5152916e18a2_17 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《长春市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e755e12c12643
原文节选
第二十一条（节选）　集中供热管网建设费标准，由价格主管部门制定。
制定编制主体
-/
def check_50454684dd2d_21 : Rule := ⟨"集中供热管网建设费标准，", "价格主管部门", .prepare, "制定", false, false⟩
theorem rule_50454684dd2d_21 (e : Evidence) :
    review check_50454684dd2d_21 e = .missing ↔ gap check_50454684dd2d_21 e :=
  gap_iff check_50454684dd2d_21 e
example : tests check_50454684dd2d_21 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《长春市城市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e7f5644d4
原文节选
第九条（节选）　本市出租汽车经营权出让和转让办法，由市人民政府制定。
制定编制主体
-/
def check_8fad988accee_9 : Rule := ⟨"本市出租汽车经营权出让和转让办法，", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_8fad988accee_9 (e : Evidence) :
    review check_8fad988accee_9 e = .missing ↔ gap check_8fad988accee_9 e :=
  gap_iff check_8fad988accee_9 e
example : tests check_8fad988accee_9 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《长春市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b6059f7e3c
原文节选
第二十九条（节选）　具体监管办法由市人民政府制定。
制定编制主体
-/
def check_f1305c0c50b3_29 : Rule := ⟨"具体监管办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_f1305c0c50b3_29 (e : Evidence) :
    review check_f1305c0c50b3_29 e = .missing ↔ gap check_f1305c0c50b3_29 e :=
  gap_iff check_f1305c0c50b3_29 e
example : tests check_f1305c0c50b3_29 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《长春市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017278a68633747f
原文节选
第三十六条（节选）　具体办法由市人民政府另行制定。
制定编制主体
-/
def check_0b4d06f02c98_36 : Rule := ⟨"具体办法", "市人民政府", .prepare, "制定", false, true⟩
theorem rule_0b4d06f02c98_36 (e : Evidence) :
    review check_0b4d06f02c98_36 e = .missing ↔ gap check_0b4d06f02c98_36 e :=
  gap_iff check_0b4d06f02c98_36 e
example : tests check_0b4d06f02c98_36 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《长春市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817e7ac344017e7b4f575503d1
原文节选
第十六条（节选）　建设工程的绿化建设费用由建设单位承担。
办理管理主体
-/
def check_6bf7c35e6774_16 : Rule := ⟨"建设工程的绿化建设费用", "建设单位", .administer, "承担", false, false⟩
theorem rule_6bf7c35e6774_16 (e : Evidence) :
    review check_6bf7c35e6774_16 e = .missing ↔ gap check_6bf7c35e6774_16 e :=
  gap_iff check_6bf7c35e6774_16 e
example : tests check_6bf7c35e6774_16 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《长春市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817e7ac344017e7b4f575503d1
原文节选
第二十一条（节选）　居民区附属绿地，有物业服务企业的，由物业服务企业负责，
办理管理主体
-/
def check_6bf7c35e6774_21 : Rule := ⟨"居民区附属绿地，有物业服务企业的，", "物业服务企业", .administer, "负责", false, false⟩
theorem rule_6bf7c35e6774_21 (e : Evidence) :
    review check_6bf7c35e6774_21 e = .missing ↔ gap check_6bf7c35e6774_21 e :=
  gap_iff check_6bf7c35e6774_21 e
example : tests check_6bf7c35e6774_21 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《长春市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612886a0203e30
原文节选
第十二条（节选）　单位自建供水设施用水的，由市节约用水管理部门核定年度用水计划指标。
决定审批主体
-/
def check_fcab172d4a99_12 : Rule := ⟨"单位自建供水设施用水的，", "市节约用水管理部门", .decide, "核定年度用水计划指标", false, false⟩
theorem rule_fcab172d4a99_12 (e : Evidence) :
    review check_fcab172d4a99_12 e = .missing ↔ gap check_fcab172d4a99_12 e :=
  gap_iff check_fcab172d4a99_12 e
example : tests check_fcab172d4a99_12 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《长春市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b4445c7e1a
原文节选
第十三条（节选）　责任人不明确的，由市、县（市）区人民政府依法确定。
决定审批主体
-/
def check_19bd959a2791_13 : Rule := ⟨"责任人不明确的，", "市、县（市）区人民政府", .decide, "确定", true, false⟩
theorem rule_19bd959a2791_13 (e : Evidence) :
    review check_19bd959a2791_13 e = .missing ↔ gap check_19bd959a2791_13 e :=
  gap_iff check_19bd959a2791_13 e
example : tests check_19bd959a2791_13 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .pending, .met, .outside, .pending, .pending] := by rfl

/- 《长春市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b4445c7e1a
原文节选
第四十四条（节选）　餐厨垃圾的管理办法由市人民政府另行制定。
制定编制主体
-/
def check_19bd959a2791_44 : Rule := ⟨"餐厨垃圾的管理办法", "市人民政府", .prepare, "制定", false, true⟩
theorem rule_19bd959a2791_44 (e : Evidence) :
    review check_19bd959a2791_44 e = .missing ↔ gap check_19bd959a2791_44 e :=
  gap_iff check_19bd959a2791_44 e
example : tests check_19bd959a2791_44 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《长春市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bba3676001fd9
原文节选
第十六条（节选）　没有使用单位的，由市、县（市）人民政府确定文物保护责任人。
决定审批主体
-/
def check_5308d29a92f2_16 : Rule := ⟨"没有使用单位的，", "市、县（市）人民政府", .decide, "确定文物保护责任人", false, false⟩
theorem rule_5308d29a92f2_16 (e : Evidence) :
    review check_5308d29a92f2_16 e = .missing ↔ gap check_5308d29a92f2_16 e :=
  gap_iff check_5308d29a92f2_16 e
example : tests check_5308d29a92f2_16 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《长春市森林资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666b2e8d34b72
原文节选
第十一条（节选）　集体所有的，由集体经济组织负责植树造林。
办理管理主体
-/
def check_08b28a7c83e7_11 : Rule := ⟨"集体所有的，", "集体经济组织", .administer, "负责植树造林", false, false⟩
theorem rule_08b28a7c83e7_11 (e : Evidence) :
    review check_08b28a7c83e7_11 e = .missing ↔ gap check_08b28a7c83e7_11 e :=
  gap_iff check_08b28a7c83e7_11 e
example : tests check_08b28a7c83e7_11 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《长春市残疾人保障若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f680a936dd
原文节选
第十七条（节选）　具体办法由市人民政府另行制定。
制定编制主体
-/
def check_173809891173_17 : Rule := ⟨"具体办法", "市人民政府", .prepare, "制定", false, true⟩
theorem rule_173809891173_17 (e : Evidence) :
    review check_173809891173_17 e = .missing ↔ gap check_173809891173_17 e :=
  gap_iff check_173809891173_17 e
example : tests check_173809891173_17 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《长春市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6a96f8da04dc
原文节选
第十三条（节选）　具体办法由市人民政府另行制定。
制定编制主体
-/
def check_37a5d2476fb6_13 : Rule := ⟨"具体办法", "市人民政府", .prepare, "制定", false, true⟩
theorem rule_37a5d2476fb6_13 (e : Evidence) :
    review check_37a5d2476fb6_13 e = .missing ↔ gap check_37a5d2476fb6_13 e :=
  gap_iff check_37a5d2476fb6_13 e
example : tests check_37a5d2476fb6_13 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《长春市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170850120710ca8
原文节选
第二十二条（节选）　一般项目的抽样调查由市、县（市）区人民政府统计机构组织有关部门共同实施。
组织实施主体
-/
def check_b878de13e74a_22 : Rule := ⟨"一般项目的抽样调查", "市、县（市）区人民政府统计机构", .organize, "组织有关部门共同实施", false, false⟩
theorem rule_b878de13e74a_22 (e : Evidence) :
    review check_b878de13e74a_22 e = .missing ↔ gap check_b878de13e74a_22 e :=
  gap_iff check_b878de13e74a_22 e
example : tests check_b878de13e74a_22 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《长春市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba360d4b27f8
原文节选
第二十一条（节选）　建立八十周岁以上低收入老年人高龄津贴制度，具体办法由市人民政府制定。
制定编制主体
-/
def check_9463d9cc8fa7_21 : Rule := ⟨"建立八十周岁以上低收入老年人高龄津贴制度，具体办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_9463d9cc8fa7_21 (e : Evidence) :
    review check_9463d9cc8fa7_21 e = .missing ↔ gap check_9463d9cc8fa7_21 e :=
  gap_iff check_9463d9cc8fa7_21 e
example : tests check_9463d9cc8fa7_21 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《长春市节约用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161daca497b0b5d
原文节选
第九条（节选）　县（市）、双阳区、九台区使用城市公共供水和自建设施供水的计划用水管理范围，由当地人民政府确定。
决定审批主体
-/
def check_3cc866b87cd9_9 : Rule := ⟨"县（市）、双阳区、九台区使用城市公共供水和自建设施供水的计划用水管理范围，", "当地人民政府", .decide, "确定", false, false⟩
theorem rule_3cc866b87cd9_9 (e : Evidence) :
    review check_3cc866b87cd9_9 e = .missing ↔ gap check_3cc866b87cd9_9 e :=
  gap_iff check_3cc866b87cd9_9 e
example : tests check_3cc866b87cd9_9 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《长春市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f69d4036ff
原文节选
第七条（节选）　具体补贴办法由市人民政府制定。
制定编制主体
-/
def check_2ed894ca30c5_7 : Rule := ⟨"具体补贴办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_2ed894ca30c5_7 (e : Evidence) :
    review check_2ed894ca30c5_7 e = .missing ↔ gap check_2ed894ca30c5_7 e :=
  gap_iff check_2ed894ca30c5_7 e
example : tests check_2ed894ca30c5_7 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《长春市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f69d4036ff
原文节选
第十条（节选）　轨道交通线路规划、建设规划由相关部门组织编制，
组织实施主体
-/
def check_2ed894ca30c5_10 : Rule := ⟨"轨道交通线路规划、建设规划", "相关部门", .organize, "组织编制", false, false⟩
theorem rule_2ed894ca30c5_10 (e : Evidence) :
    review check_2ed894ca30c5_10 e = .missing ↔ gap check_2ed894ca30c5_10 e :=
  gap_iff check_2ed894ca30c5_10 e
example : tests check_2ed894ca30c5_10 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《长春高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814342154d1
原文节选
第四十三条（节选）　高新区的总体规划和分区规划由市规划行政管理部门组织编制，
组织实施主体
-/
def check_4604e8b75234_43 : Rule := ⟨"高新区的总体规划和分区规划", "市规划行政管理部门", .organize, "组织编制", false, false⟩
theorem rule_4604e8b75234_43 (e : Evidence) :
    review check_4604e8b75234_43 e = .missing ↔ gap check_4604e8b75234_43 e :=
  gap_iff check_4604e8b75234_43 e
example : tests check_4604e8b75234_43 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
