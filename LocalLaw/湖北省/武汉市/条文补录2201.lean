import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《武汉东湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478eb3c2077c
原文节选
第二条（节选）　风景区的范围以国务院批准的《武汉东湖风景名胜区总体规划》（以下简称风景区总体规划）划定的范围为准，由市人民政府公布。
公告发布主体
-/
def check_423e666bec29_2 : Rule := ⟨"风景区的范围以国务院批准的《武汉东湖风景名胜区总体规划》（以下简称风景区总体规划）划定的范围为准，", "市人民政府", .publish, "公布", false, false⟩
theorem rule_423e666bec29_2 (e : Evidence) :
    review check_423e666bec29_2 e = .missing ↔ gap check_423e666bec29_2 e :=
  gap_iff check_423e666bec29_2 e
example : tests check_423e666bec29_2 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《武汉东湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478eb3c2077c
原文节选
第八条（节选）　具体办法由市人民政府依法制定。
制定编制主体
-/
def check_423e666bec29_8 : Rule := ⟨"具体办法", "市人民政府", .prepare, "制定", true, false⟩
theorem rule_423e666bec29_8 (e : Evidence) :
    review check_423e666bec29_8 e = .missing ↔ gap check_423e666bec29_8 e :=
  gap_iff check_423e666bec29_8 e
example : tests check_423e666bec29_8 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .outside, .pending, .pending] := by rfl

/- 《武汉市专利管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801785e71ac6902cd
原文节选
第五条（节选）　专利资助资金管理办法由市人民政府另行规定。
制定编制主体
-/
def check_fdfd0380d46d_5 : Rule := ⟨"专利资助资金管理办法", "市人民政府", .prepare, "规定", false, true⟩
theorem rule_fdfd0380d46d_5 (e : Evidence) :
    review check_fdfd0380d46d_5 e = .missing ↔ gap check_fdfd0380d46d_5 e :=
  gap_iff check_fdfd0380d46d_5 e
example : tests check_fdfd0380d46d_5 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《武汉市人民代表大会及其常务委员会制定地方性法规办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e4f984eb6
原文节选
第六条（节选）　对没有列入年度计划的制定地方性法规建议项目，急需当年审议制定且条件成熟的，由常务委员会主任会议决定补充列入年度制定地方性法规计划。
决定审批主体
-/
def check_e5f148387d01_6 : Rule := ⟨"对没有列入年度计划的制定地方性法规建议项目，急需当年审议制定且条件成熟的，", "常务委员会主任会议", .decide, "决定补充列入年度制定地方性法规计划", false, false⟩
theorem rule_e5f148387d01_6 (e : Evidence) :
    review check_e5f148387d01_6 e = .missing ↔ gap check_e5f148387d01_6 e :=
  gap_iff check_e5f148387d01_6 e
example : tests check_e5f148387d01_6 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《武汉市人民代表大会及其常务委员会制定地方性法规办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e4f984eb6
原文节选
第九条（节选）　对地方性法规草案的主要内容有分歧意见时，属本市行政管理方面的，由市人民政府协调；
组织实施主体
-/
def check_e5f148387d01_9 : Rule := ⟨"对地方性法规草案的主要内容有分歧意见时，属本市行政管理方面的，", "市人民政府", .organize, "协调", false, false⟩
theorem rule_e5f148387d01_9 (e : Evidence) :
    review check_e5f148387d01_9 e = .missing ↔ gap check_e5f148387d01_9 e :=
  gap_iff check_e5f148387d01_9 e
example : tests check_e5f148387d01_9 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《武汉市人民代表大会及其常务委员会制定地方性法规办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e4f984eb6
原文节选
第十七条（节选）　市人民代表大会主席团向市人民代表大会提出的地方性法规案，由市人民代表大会会议审议。
决定审批主体
-/
def check_e5f148387d01_17 : Rule := ⟨"市人民代表大会主席团向市人民代表大会提出的地方性法规案，", "市人民代表大会会议", .decide, "审议", false, false⟩
theorem rule_e5f148387d01_17 (e : Evidence) :
    review check_e5f148387d01_17 e = .missing ↔ gap check_e5f148387d01_17 e :=
  gap_iff check_e5f148387d01_17 e
example : tests check_e5f148387d01_17 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《武汉市人民代表大会及其常务委员会制定地方性法规办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e4f984eb6
原文节选
第五十三条（节选）　常务委员会工作机构研究拟订地方性法规解释草案，由主任会议决定列入常务委员会会议议程。
决定审批主体
-/
def check_e5f148387d01_53 : Rule := ⟨"常务委员会工作机构研究拟订地方性法规解释草案，", "主任会议", .decide, "决定列入常务委员会会议议程", false, false⟩
theorem rule_e5f148387d01_53 (e : Evidence) :
    review check_e5f148387d01_53 e = .missing ↔ gap check_e5f148387d01_53 e :=
  gap_iff check_e5f148387d01_53 e
example : tests check_e5f148387d01_53 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《武汉市人民代表大会及其常务委员会制定地方性法规办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e4f984eb6
原文节选
第五十八条（节选）　本办法由市人民代表大会常务委员会负责解释。
办理管理主体
-/
def check_e5f148387d01_58 : Rule := ⟨"本办法", "市人民代表大会常务委员会", .administer, "负责解释", false, false⟩
theorem rule_e5f148387d01_58 (e : Evidence) :
    review check_e5f148387d01_58 e = .missing ↔ gap check_e5f148387d01_58 e :=
  gap_iff check_e5f148387d01_58 e
example : tests check_e5f148387d01_58 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《武汉市人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612812425052d2
原文节选
第四条（节选）　经费具体管理办法由市人民政府另行制定。
制定编制主体
-/
def check_48547aa4c076_4 : Rule := ⟨"经费具体管理办法", "市人民政府", .prepare, "制定", false, true⟩
theorem rule_48547aa4c076_4 (e : Evidence) :
    review check_48547aa4c076_4 e = .missing ↔ gap check_48547aa4c076_4 e :=
  gap_iff check_48547aa4c076_4 e
example : tests check_48547aa4c076_4 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《武汉市历史文化风貌街区和优秀历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128087ce44a75
原文节选
第三十一条（节选）　具体办法由市人民政府另行制定。
制定编制主体
-/
def check_a8199ea501d2_31 : Rule := ⟨"具体办法", "市人民政府", .prepare, "制定", false, true⟩
theorem rule_a8199ea501d2_31 (e : Evidence) :
    review check_a8199ea501d2_31 e = .missing ↔ gap check_a8199ea501d2_31 e :=
  gap_iff check_a8199ea501d2_31 e
example : tests check_a8199ea501d2_31 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《武汉市古树名木和古树后续资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612866eb0b25af
原文节选
第九条（节选）　古树、名木和古树后续资源的鉴定程序由市古树名木行政主管部门另行制定。
制定编制主体
-/
def check_c600f3dcce7b_9 : Rule := ⟨"古树、名木和古树后续资源的鉴定程序", "市古树名木行政主管部门", .prepare, "制定", false, true⟩
theorem rule_c600f3dcce7b_9 (e : Evidence) :
    review check_c600f3dcce7b_9 e = .missing ↔ gap check_c600f3dcce7b_9 e :=
  gap_iff check_c600f3dcce7b_9 e
example : tests check_c600f3dcce7b_9 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《武汉市古树名木和古树后续资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612866eb0b25af
原文节选
第十二条（节选）　建设项目范围内的古树、名木和古树后续资源，在建设期间由建设单位负责养护管理。
办理管理主体
-/
def check_c600f3dcce7b_12 : Rule := ⟨"建设项目范围内的古树、名木和古树后续资源，在建设期间", "建设单位", .administer, "负责养护管理", false, false⟩
theorem rule_c600f3dcce7b_12 (e : Evidence) :
    review check_c600f3dcce7b_12 e = .missing ↔ gap check_c600f3dcce7b_12 e :=
  gap_iff check_c600f3dcce7b_12 e
example : tests check_c600f3dcce7b_12 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《武汉市古树名木和古树后续资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612866eb0b25af
原文节选
第二十三条（节选）　移植费用以及移植后五年内的养护费用，由建设单位承担。
办理管理主体
-/
def check_c600f3dcce7b_23 : Rule := ⟨"移植费用以及移植后五年内的养护费用，", "建设单位", .administer, "承担", false, false⟩
theorem rule_c600f3dcce7b_23 (e : Evidence) :
    review check_c600f3dcce7b_23 e = .missing ↔ gap check_c600f3dcce7b_23 e :=
  gap_iff check_c600f3dcce7b_23 e
example : tests check_c600f3dcce7b_23 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《武汉市地质灾害防治和地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478dcd023883
原文节选
第三十二条（节选）　自然因素造成的中、小型地质灾害，由区人民政府组织治理。
组织实施主体
-/
def check_e1a445aef35f_32 : Rule := ⟨"自然因素造成的中、小型地质灾害，", "区人民政府", .organize, "组织治理", false, false⟩
theorem rule_e1a445aef35f_32 (e : Evidence) :
    review check_e1a445aef35f_32 e = .missing ↔ gap check_e1a445aef35f_32 e :=
  gap_iff check_e1a445aef35f_32 e
example : tests check_e1a445aef35f_32 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《武汉市地质灾害防治和地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478dcd023883
原文节选
第三十四条（节选）　政府投资的地质灾害治理工程竣工后，由自然资源主管部门组织验收。
组织实施主体
-/
def check_e1a445aef35f_34 : Rule := ⟨"政府投资的地质灾害治理工程竣工后，", "自然资源主管部门", .organize, "组织验收", false, false⟩
theorem rule_e1a445aef35f_34 (e : Evidence) :
    review check_e1a445aef35f_34 e = .missing ↔ gap check_e1a445aef35f_34 e :=
  gap_iff check_e1a445aef35f_34 e
example : tests check_e1a445aef35f_34 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《武汉市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbdf2c3b2cf3
原文节选
第四条（节选）　市规划委员会的组成、议事规则等由市人民政府另行规定。
制定编制主体
-/
def check_052e8e0f0cf3_4 : Rule := ⟨"市规划委员会的组成、议事规则等", "市人民政府", .prepare, "规定", false, true⟩
theorem rule_052e8e0f0cf3_4 (e : Evidence) :
    review check_052e8e0f0cf3_4 e = .missing ↔ gap check_052e8e0f0cf3_4 e :=
  gap_iff check_052e8e0f0cf3_4 e
example : tests check_052e8e0f0cf3_4 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《武汉市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbdf2c3b2cf3
原文节选
第十九条（节选）　城市总体规划由市人民政府组织编制，
组织实施主体
-/
def check_052e8e0f0cf3_19 : Rule := ⟨"城市总体规划", "市人民政府", .organize, "组织编制", false, false⟩
theorem rule_052e8e0f0cf3_19 (e : Evidence) :
    review check_052e8e0f0cf3_19 e = .missing ↔ gap check_052e8e0f0cf3_19 e :=
  gap_iff check_052e8e0f0cf3_19 e
example : tests check_052e8e0f0cf3_19 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《武汉市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbdf2c3b2cf3
原文节选
第二十一条（节选）　综合交通、历史文化名城、城市更新和旧城改造、地下空间、城市设计等专项规划由市城乡规划主管部门组织编制；
组织实施主体
-/
def check_052e8e0f0cf3_21 : Rule := ⟨"综合交通、历史文化名城、城市更新和旧城改造、地下空间、城市设计等专项规划", "市城乡规划主管部门", .organize, "组织编制", false, false⟩
theorem rule_052e8e0f0cf3_21 (e : Evidence) :
    review check_052e8e0f0cf3_21 e = .missing ↔ gap check_052e8e0f0cf3_21 e :=
  gap_iff check_052e8e0f0cf3_21 e
example : tests check_052e8e0f0cf3_21 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《武汉市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbdf2c3b2cf3
原文节选
第二十二条（节选）　其他街道的总体规划，由区城乡规划主管部门组织编制，
组织实施主体
-/
def check_052e8e0f0cf3_22 : Rule := ⟨"其他街道的总体规划，", "区城乡规划主管部门", .organize, "组织编制", false, false⟩
theorem rule_052e8e0f0cf3_22 (e : Evidence) :
    review check_052e8e0f0cf3_22 e = .missing ↔ gap check_052e8e0f0cf3_22 e :=
  gap_iff check_052e8e0f0cf3_22 e
example : tests check_052e8e0f0cf3_22 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《武汉市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbdf2c3b2cf3
原文节选
第二十三条（节选）　中心城区的控制性详细规划，由市城乡规划主管部门组织编制，
组织实施主体
-/
def check_052e8e0f0cf3_23 : Rule := ⟨"中心城区的控制性详细规划，", "市城乡规划主管部门", .organize, "组织编制", false, false⟩
theorem rule_052e8e0f0cf3_23 (e : Evidence) :
    review check_052e8e0f0cf3_23 e = .missing ↔ gap check_052e8e0f0cf3_23 e :=
  gap_iff check_052e8e0f0cf3_23 e
example : tests check_052e8e0f0cf3_23 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《武汉市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbdf2c3b2cf3
原文节选
第二十五条（节选）　重要街区、重点景观区等重要地块的修建性详细规划，由城乡规划主管部门组织编制，
组织实施主体
-/
def check_052e8e0f0cf3_25 : Rule := ⟨"重要街区、重点景观区等重要地块的修建性详细规划，", "城乡规划主管部门", .organize, "组织编制", false, false⟩
theorem rule_052e8e0f0cf3_25 (e : Evidence) :
    review check_052e8e0f0cf3_25 e = .missing ↔ gap check_052e8e0f0cf3_25 e :=
  gap_iff check_052e8e0f0cf3_25 e
example : tests check_052e8e0f0cf3_25 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《武汉市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbdf2c3b2cf3
原文节选
第三十七条（节选）　乡村建设规划许可证由区城乡规划主管部门核发。
办理管理主体
-/
def check_052e8e0f0cf3_37 : Rule := ⟨"乡村建设规划许可证", "区城乡规划主管部门", .administer, "核发", false, false⟩
theorem rule_052e8e0f0cf3_37 (e : Evidence) :
    review check_052e8e0f0cf3_37 e = .missing ↔ gap check_052e8e0f0cf3_37 e :=
  gap_iff check_052e8e0f0cf3_37 e
example : tests check_052e8e0f0cf3_37 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《武汉市城市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478f141a0780
原文节选
第二条（节选）　城市公园的具体名录由市人民政府公布。
公告发布主体
-/
def check_2312fd1bb6b7_2 : Rule := ⟨"城市公园的具体名录", "市人民政府", .publish, "公布", false, false⟩
theorem rule_2312fd1bb6b7_2 (e : Evidence) :
    review check_2312fd1bb6b7_2 e = .missing ↔ gap check_2312fd1bb6b7_2 e :=
  gap_iff check_2312fd1bb6b7_2 e
example : tests check_2312fd1bb6b7_2 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《武汉市城市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478f141a0780
原文节选
第二十八条（节选）　经市人民政府批准收费的公园，收费标准由价格主管部门审定。
决定审批主体
-/
def check_2312fd1bb6b7_28 : Rule := ⟨"经市人民政府批准收费的公园，收费标准", "价格主管部门", .decide, "审定", false, false⟩
theorem rule_2312fd1bb6b7_28 (e : Evidence) :
    review check_2312fd1bb6b7_28 e = .missing ↔ gap check_2312fd1bb6b7_28 e :=
  gap_iff check_2312fd1bb6b7_28 e
example : tests check_2312fd1bb6b7_28 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《武汉市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb526019e1b1c96771c9a
原文节选
第十二条（节选）　具体办法由市城市更新主管部门制定。
制定编制主体
-/
def check_88e8154fb0b1_12 : Rule := ⟨"具体办法", "市城市更新主管部门", .prepare, "制定", false, false⟩
theorem rule_88e8154fb0b1_12 (e : Evidence) :
    review check_88e8154fb0b1_12 e = .missing ↔ gap check_88e8154fb0b1_12 e :=
  gap_iff check_88e8154fb0b1_12 e
example : tests check_88e8154fb0b1_12 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《武汉市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb526019e1b1c96771c9a
原文节选
第十五条（节选）　确定统筹主体的具体办法，由市城市更新主管部门制定。
制定编制主体
-/
def check_88e8154fb0b1_15 : Rule := ⟨"确定统筹主体的具体办法，", "市城市更新主管部门", .prepare, "制定", false, false⟩
theorem rule_88e8154fb0b1_15 (e : Evidence) :
    review check_88e8154fb0b1_15 e = .missing ↔ gap check_88e8154fb0b1_15 e :=
  gap_iff check_88e8154fb0b1_15 e
example : tests check_88e8154fb0b1_15 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《武汉市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb526019e1b1c96771c9a
原文节选
第二十三条（节选）　具体办法由市人民政府制定。
制定编制主体
-/
def check_88e8154fb0b1_23 : Rule := ⟨"具体办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_88e8154fb0b1_23 (e : Evidence) :
    review check_88e8154fb0b1_23 e = .missing ↔ gap check_88e8154fb0b1_23 e :=
  gap_iff check_88e8154fb0b1_23 e
example : tests check_88e8154fb0b1_23 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《武汉市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478e4d140779
原文节选
第十九条（节选）　建设工程项目配套绿地率的核算以及绿化补偿费的收取和使用的具体办法由市人民政府制定。
制定编制主体
-/
def check_141d63126827_19 : Rule := ⟨"建设工程项目配套绿地率的核算以及绿化补偿费的收取和使用的具体办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_141d63126827_19 (e : Evidence) :
    review check_141d63126827_19 e = .missing ↔ gap check_141d63126827_19 e :=
  gap_iff check_141d63126827_19 e
example : tests check_141d63126827_19 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《武汉市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478e4d140779
原文节选
第二十九条（节选）　建设工程范围内保留的绿地，在建设期间由建设单位负责养护管理。
办理管理主体
-/
def check_141d63126827_29 : Rule := ⟨"建设工程范围内保留的绿地，在建设期间", "建设单位", .administer, "负责养护管理", false, false⟩
theorem rule_141d63126827_29 (e : Evidence) :
    review check_141d63126827_29 e = .missing ↔ gap check_141d63126827_29 e :=
  gap_iff check_141d63126827_29 e
example : tests check_141d63126827_29 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《武汉市基本生态控制线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a5c6e4bb4
原文节选
第三十六条（节选）　确定拆除的既有项目，由区人民政府组织相关部门依法予以拆除。
组织实施主体
-/
def check_2d0221cc7fc0_36 : Rule := ⟨"确定拆除的既有项目，", "区人民政府", .organize, "组织相关部门依法予以拆除", false, false⟩
theorem rule_2d0221cc7fc0_36 (e : Evidence) :
    review check_2d0221cc7fc0_36 e = .missing ↔ gap check_2d0221cc7fc0_36 e :=
  gap_iff check_2d0221cc7fc0_36 e
example : tests check_2d0221cc7fc0_36 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《武汉市多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982ffea7616561
原文节选
第三十七条（节选）　经费补助和补贴具体办法由市人民政府另行制定。
制定编制主体
-/
def check_a15f76180be2_37 : Rule := ⟨"经费补助和补贴具体办法", "市人民政府", .prepare, "制定", false, true⟩
theorem rule_a15f76180be2_37 (e : Evidence) :
    review check_a15f76180be2_37 e = .missing ↔ gap check_a15f76180be2_37 e :=
  gap_iff check_a15f76180be2_37 e
example : tests check_a15f76180be2_37 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《武汉市实施《中华人民共和国循环经济促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478cd57a7948
原文节选
第四十一条（节选）　具体办法由市发展改革主管部门另行制定。
制定编制主体
-/
def check_f13be06f7fe1_41 : Rule := ⟨"具体办法", "市发展改革主管部门", .prepare, "制定", false, true⟩
theorem rule_f13be06f7fe1_41 (e : Evidence) :
    review check_f13be06f7fe1_41 e = .missing ↔ gap check_f13be06f7fe1_41 e :=
  gap_iff check_f13be06f7fe1_41 e
example : tests check_f13be06f7fe1_41 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《武汉市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fff3b1a5090
原文节选
第四十条（节选）　因执行指令性运输任务而发生的费用及损失，由市、区人民政府依法给予补偿。
办理管理主体
-/
def check_4def67cc9945_40 : Rule := ⟨"因执行指令性运输任务而发生的费用及损失，", "市、区人民政府", .administer, "给予补偿", true, false⟩
theorem rule_4def67cc9945_40 (e : Evidence) :
    review check_4def67cc9945_40 e = .missing ↔ gap check_4def67cc9945_40 e :=
  gap_iff check_4def67cc9945_40 e
example : tests check_4def67cc9945_40 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .outside, .pending, .pending] := by rfl

/- 《武汉市工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fb00b501e
原文节选
第四十条（节选）　工会工作人员不愿恢复劳动关系的，由劳动保障部门责令其所在单位依法支付解除劳动合同的经济补偿金，
办理管理主体
-/
def check_045fd4103b9f_40 : Rule := ⟨"工会工作人员不愿恢复劳动关系的，", "劳动保障部门责令其所在单位", .administer, "支付解除劳动合同的经济补偿金", true, false⟩
theorem rule_045fd4103b9f_40 (e : Evidence) :
    review check_045fd4103b9f_40 e = .missing ↔ gap check_045fd4103b9f_40 e :=
  gap_iff check_045fd4103b9f_40 e
example : tests check_045fd4103b9f_40 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .outside, .pending, .pending] := by rfl

/- 《武汉市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c9fde7946
原文节选
第十七条（节选）　具体办法由市人民政府另行制定。
制定编制主体
-/
def check_9ac0f760eb03_17 : Rule := ⟨"具体办法", "市人民政府", .prepare, "制定", false, true⟩
theorem rule_9ac0f760eb03_17 (e : Evidence) :
    review check_9ac0f760eb03_17 e = .missing ↔ gap check_9ac0f760eb03_17 e :=
  gap_iff check_9ac0f760eb03_17 e
example : tests check_9ac0f760eb03_17 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《武汉市建筑节能与新型墙体材料应用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478d92ed387d
原文节选
第七条（节选）　建筑节能专项规划由市、区建设主管部门负责组织实施。
办理管理主体
-/
def check_72b048b017f6_7 : Rule := ⟨"建筑节能专项规划", "市、区建设主管部门", .administer, "负责组织实施", false, false⟩
theorem rule_72b048b017f6_7 (e : Evidence) :
    review check_72b048b017f6_7 e = .missing ↔ gap check_72b048b017f6_7 e :=
  gap_iff check_72b048b017f6_7 e
example : tests check_72b048b017f6_7 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《武汉市建筑节能与新型墙体材料应用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478d92ed387d
原文节选
第二十六条（节选）　具体认定办法由市建设主管部门另行制定。
制定编制主体
-/
def check_72b048b017f6_26 : Rule := ⟨"具体认定办法", "市建设主管部门", .prepare, "制定", false, true⟩
theorem rule_72b048b017f6_26 (e : Evidence) :
    review check_72b048b017f6_26 e = .missing ↔ gap check_72b048b017f6_26 e :=
  gap_iff check_72b048b017f6_26 e
example : tests check_72b048b017f6_26 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《武汉市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280abda64bf2
原文节选
第八条（节选）　房屋安全救助专项资金的管理、使用办法，由市人民政府另行制定。
制定编制主体
-/
def check_de65460be91e_8 : Rule := ⟨"房屋安全救助专项资金的管理、使用办法，", "市人民政府", .prepare, "制定", false, true⟩
theorem rule_de65460be91e_8 (e : Evidence) :
    review check_de65460be91e_8 e = .missing ↔ gap check_de65460be91e_8 e :=
  gap_iff check_de65460be91e_8 e
example : tests check_de65460be91e_8 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《武汉市政府投资项目审计条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167af956eba24a5
原文节选
第八条（节选）　列入年度审计指导计划的政府投资项目，由审计机关指导内部审计机构和社会审计机构进行审计，
办理管理主体
-/
def check_d6ecd238b10b_8 : Rule := ⟨"列入年度审计指导计划的政府投资项目，", "审计机关", .administer, "指导内部审计机构和社会审计机构进行审计", false, false⟩
theorem rule_d6ecd238b10b_8 (e : Evidence) :
    review check_d6ecd238b10b_8 e = .missing ↔ gap check_d6ecd238b10b_8 e :=
  gap_iff check_d6ecd238b10b_8 e
example : tests check_d6ecd238b10b_8 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《武汉市文化市场管理办法》
https://flk.npc.gov.cn/detail?id=ff808181821b262901822373bbf223d3
原文节选
第三十三条（节选）　本办法的具体应用问题由武汉市人民政府负责解释。
办理管理主体
-/
def check_1ec5836c191b_33 : Rule := ⟨"本办法的具体应用问题", "武汉市人民政府", .administer, "负责解释", false, false⟩
theorem rule_1ec5836c191b_33 (e : Evidence) :
    review check_1ec5836c191b_33 e = .missing ↔ gap check_1ec5836c191b_33 e :=
  gap_iff check_1ec5836c191b_33 e
example : tests check_1ec5836c191b_33 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《武汉市文物保护若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612867ce302685
原文节选
第六条（节选）　市级和区级文物保护单位由同级人民政府核定公布；
决定审批主体
-/
def check_11341d9b6433_6 : Rule := ⟨"市级和区级文物保护单位", "同级人民政府", .decide, "核定公布", false, false⟩
theorem rule_11341d9b6433_6 (e : Evidence) :
    review check_11341d9b6433_6 e = .missing ↔ gap check_11341d9b6433_6 e :=
  gap_iff check_11341d9b6433_6 e
example : tests check_11341d9b6433_6 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《武汉市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c26177929
原文节选
第十二条（节选）　高排放机动车和非道路移动机械目录由市人民政府制定。
制定编制主体
-/
def check_3e1c0df76e8c_12 : Rule := ⟨"高排放机动车和非道路移动机械目录", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_3e1c0df76e8c_12 (e : Evidence) :
    review check_3e1c0df76e8c_12 e = .missing ↔ gap check_3e1c0df76e8c_12 e :=
  gap_iff check_3e1c0df76e8c_12 e
example : tests check_3e1c0df76e8c_12 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《武汉市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbbe8304242f
原文节选
第六条（节选）　设置市、区综合档案馆，由同级档案行政管理部门报同级人民政府批准。
决定审批主体
-/
def check_2b7db9dc2ddb_6 : Rule := ⟨"设置市、区综合档案馆，", "同级档案行政管理部门报同级人民政府", .decide, "批准", false, false⟩
theorem rule_2b7db9dc2ddb_6 (e : Evidence) :
    review check_2b7db9dc2ddb_6 e = .missing ↔ gap check_2b7db9dc2ddb_6 e :=
  gap_iff check_2b7db9dc2ddb_6 e
example : tests check_2b7db9dc2ddb_6 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《武汉市森林资源管理办法》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec019830001feb531c
原文节选
第十八条（节选）　公益林的保护措施由市林业主管部门另行制定。
制定编制主体
-/
def check_5119c85ef7da_18 : Rule := ⟨"公益林的保护措施", "市林业主管部门", .prepare, "制定", false, true⟩
theorem rule_5119c85ef7da_18 (e : Evidence) :
    review check_5119c85ef7da_18 e = .missing ↔ gap check_5119c85ef7da_18 e :=
  gap_iff check_5119c85ef7da_18 e
example : tests check_5119c85ef7da_18 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《武汉市水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478d26080744
原文节选
第四十五条（节选）　跨区的水生态修复工程由市水行政主管部门协调相关责任单位划定日常维护管理区域。
组织实施主体
-/
def check_41e768e84e07_45 : Rule := ⟨"跨区的水生态修复工程", "市水行政主管部门", .organize, "协调相关责任单位划定日常维护管理区域", false, false⟩
theorem rule_41e768e84e07_45 (e : Evidence) :
    review check_41e768e84e07_45 e = .missing ↔ gap check_41e768e84e07_45 e :=
  gap_iff check_41e768e84e07_45 e
example : tests check_41e768e84e07_45 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《武汉市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286fed922e0c
原文节选
第九条（节选）　具体救助办法由市人民政府另行制定。
制定编制主体
-/
def check_61745e5b11f8_9 : Rule := ⟨"具体救助办法", "市人民政府", .prepare, "制定", false, true⟩
theorem rule_61745e5b11f8_9 (e : Evidence) :
    review check_61745e5b11f8_9 e = .missing ↔ gap check_61745e5b11f8_9 e :=
  gap_iff check_61745e5b11f8_9 e
example : tests check_61745e5b11f8_9 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《武汉市终身学习促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93f25794719c
原文节选
第二十二条（节选）　具体办法由市人民政府制定。
制定编制主体
-/
def check_f4d256f462ea_22 : Rule := ⟨"具体办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_f4d256f462ea_22 (e : Evidence) :
    review check_f4d256f462ea_22 e = .missing ↔ gap check_f4d256f462ea_22 e :=
  gap_iff check_f4d256f462ea_22 e
example : tests check_f4d256f462ea_22 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《武汉市街道办事处条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a016402f578e57272
原文节选
第十四条（节选）　对区人民政府有关部门安排街道办事处承担的公共服务事项，相关补助经费由街道办事处统筹整合使用。
组织实施主体
-/
def check_c6903295ebfb_14 : Rule := ⟨"对区人民政府有关部门安排街道办事处承担的公共服务事项，相关补助经费", "街道办事处", .organize, "统筹整合使用", false, false⟩
theorem rule_c6903295ebfb_14 (e : Evidence) :
    review check_c6903295ebfb_14 e = .missing ↔ gap check_c6903295ebfb_14 e :=
  gap_iff check_c6903295ebfb_14 e
example : tests check_c6903295ebfb_14 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《武汉市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fff174d5082
原文节选
第十四条（节选）　具体奖金标准和奖励办法由市人民政府另行制定。
制定编制主体
-/
def check_1de8a7f27c28_14 : Rule := ⟨"具体奖金标准和奖励办法", "市人民政府", .prepare, "制定", false, true⟩
theorem rule_1de8a7f27c28_14 (e : Evidence) :
    review check_1de8a7f27c28_14 e = .missing ↔ gap check_1de8a7f27c28_14 e :=
  gap_iff check_1de8a7f27c28_14 e
example : tests check_1de8a7f27c28_14 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《武汉市防洪管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb60fab1935a2
原文节选
第八条（节选）　堤防和水库大坝禁脚地范围内的土地，由市水行政主管部门提出划定意见，
制定编制主体
-/
def check_2c2158b685c1_8 : Rule := ⟨"堤防和水库大坝禁脚地范围内的土地，", "市水行政主管部门", .prepare, "提出划定意见", false, false⟩
theorem rule_2c2158b685c1_8 (e : Evidence) :
    review check_2c2158b685c1_8 e = .missing ↔ gap check_2c2158b685c1_8 e :=
  gap_iff check_2c2158b685c1_8 e
example : tests check_2c2158b685c1_8 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《武汉市防洪管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb60fab1935a2
原文节选
第十六条（节选）　沿江河的通道闸口和下水道出口闸，由使用单位负责维修管理和汛期防守。
办理管理主体
-/
def check_2c2158b685c1_16 : Rule := ⟨"沿江河的通道闸口和下水道出口闸，", "使用单位", .administer, "负责维修管理和汛期防守", false, false⟩
theorem rule_2c2158b685c1_16 (e : Evidence) :
    review check_2c2158b685c1_16 e = .missing ↔ gap check_2c2158b685c1_16 e :=
  gap_iff check_2c2158b685c1_16 e
example : tests check_2c2158b685c1_16 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《武汉市鼓励和保护台湾同胞投资办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804915c4630
原文节选
第十七条（节选）　台湾同胞投资企业的自有商标被评为驰名商标、著名商标的，由市人民政府给予奖励。
办理管理主体
-/
def check_22888001b60e_17 : Rule := ⟨"台湾同胞投资企业的自有商标被评为驰名商标、著名商标的，", "市人民政府", .administer, "给予奖励", false, false⟩
theorem rule_22888001b60e_17 (e : Evidence) :
    review check_22888001b60e_17 e = .missing ↔ gap check_22888001b60e_17 e :=
  gap_iff check_22888001b60e_17 e
example : tests check_22888001b60e_17 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
