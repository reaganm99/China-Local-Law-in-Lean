import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《齐齐哈尔市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585199c701259
原文节选
第八条（节选）　常务委员会会议召开的日期、会议日程由主任会议决定。
决定审批主体
-/
def check_1d64eb3027bf_8 : Rule := ⟨"常务委员会会议召开的日期、会议日程", "主任会议", .decide, "决定", false, false⟩
theorem rule_1d64eb3027bf_8 (e : Evidence) :
    review check_1d64eb3027bf_8 e = .missing ↔ gap check_1d64eb3027bf_8 e :=
  gap_iff check_1d64eb3027bf_8 e
example : tests check_1d64eb3027bf_8 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《齐齐哈尔市历史街区历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f4b182b22b60
原文节选
第十一条（节选）　对在历史街区、历史建筑保护工作中做出突出贡献的单位和个人，由市、县（市）、区人民政府给予奖励。
办理管理主体
-/
def check_7677cf8e5ebb_11 : Rule := ⟨"对在历史街区、历史建筑保护工作中做出突出贡献的单位和个人，", "市、县（市）、区人民政府", .administer, "给予奖励", false, false⟩
theorem rule_7677cf8e5ebb_11 (e : Evidence) :
    review check_7677cf8e5ebb_11 e = .missing ↔ gap check_7677cf8e5ebb_11 e :=
  gap_iff check_7677cf8e5ebb_11 e
example : tests check_7677cf8e5ebb_11 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《齐齐哈尔市历史街区历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f4b182b22b60
原文节选
第二十八条（节选）　本市历史建筑实施分类保护，分类标准由市人民政府制定，
制定编制主体
-/
def check_7677cf8e5ebb_28 : Rule := ⟨"本市历史建筑实施分类保护，分类标准", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_7677cf8e5ebb_28 (e : Evidence) :
    review check_7677cf8e5ebb_28 e = .missing ↔ gap check_7677cf8e5ebb_28 e :=
  gap_iff check_7677cf8e5ebb_28 e
example : tests check_7677cf8e5ebb_28 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《齐齐哈尔市历史街区历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f4b182b22b60
原文节选
第三十四条（节选）　弃用房产，由住建部门确定责任人。
决定审批主体
-/
def check_7677cf8e5ebb_34 : Rule := ⟨"弃用房产，", "住建部门", .decide, "确定责任人", false, false⟩
theorem rule_7677cf8e5ebb_34 (e : Evidence) :
    review check_7677cf8e5ebb_34 e = .missing ↔ gap check_7677cf8e5ebb_34 e :=
  gap_iff check_7677cf8e5ebb_34 e
example : tests check_7677cf8e5ebb_34 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《齐齐哈尔市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a6130180f4b83ced2b9d
原文节选
第五条（节选）　城乡规划委员会的具体组成形式、议事规则和程序由本级人民政府制定。
制定编制主体
-/
def check_50564963874a_5 : Rule := ⟨"城乡规划委员会的具体组成形式、议事规则和程序", "本级人民政府", .prepare, "制定", false, false⟩
theorem rule_50564963874a_5 (e : Evidence) :
    review check_50564963874a_5 e = .missing ↔ gap check_50564963874a_5 e :=
  gap_iff check_50564963874a_5 e
example : tests check_50564963874a_5 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《齐齐哈尔市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a6130180f4b83ced2b9d
原文节选
第八条（节选）　隶属于区的，由区人民政府报市人民政府审批；
决定审批主体
-/
def check_50564963874a_8 : Rule := ⟨"隶属于区的，", "区人民政府报市人民政府", .decide, "审批", false, false⟩
theorem rule_50564963874a_8 (e : Evidence) :
    review check_50564963874a_8 e = .missing ↔ gap check_50564963874a_8 e :=
  gap_iff check_50564963874a_8 e
example : tests check_50564963874a_8 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《齐齐哈尔市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a6130180f4b83ced2b9d
原文节选
第十条（节选）　隶属于区的，由区人民政府报市人民政府审批；
决定审批主体
-/
def check_50564963874a_10 : Rule := ⟨"隶属于区的，", "区人民政府报市人民政府", .decide, "审批", false, false⟩
theorem rule_50564963874a_10 (e : Evidence) :
    review check_50564963874a_10 e = .missing ↔ gap check_50564963874a_10 e :=
  gap_iff check_50564963874a_10 e
example : tests check_50564963874a_10 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《齐齐哈尔市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a6130180f4b83ced2b9d
原文节选
第三十六条（节选）　具体规定由市人民政府制定。
制定编制主体
-/
def check_50564963874a_36 : Rule := ⟨"具体规定", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_50564963874a_36 (e : Evidence) :
    review check_50564963874a_36 e = .missing ↔ gap check_50564963874a_36 e :=
  gap_iff check_50564963874a_36 e
example : tests check_50564963874a_36 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《齐齐哈尔市城市供热管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161d019351a088c
原文节选
第十条（节选）　供热再次加压设施的维修和管理，由供热单位负责。
办理管理主体
-/
def check_8f69590cdc44_10 : Rule := ⟨"供热再次加压设施的维修和管理，", "供热单位", .administer, "负责", false, false⟩
theorem rule_8f69590cdc44_10 (e : Evidence) :
    review check_8f69590cdc44_10 e = .missing ↔ gap check_8f69590cdc44_10 e :=
  gap_iff check_8f69590cdc44_10 e
example : tests check_8f69590cdc44_10 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《齐齐哈尔市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8724282c4470
原文节选
第十条（节选）　河道管理范围内绿地，由水务部门负责；
办理管理主体
-/
def check_cfa8b89b2fd6_10 : Rule := ⟨"河道管理范围内绿地，", "水务部门", .administer, "负责", false, false⟩
theorem rule_cfa8b89b2fd6_10 (e : Evidence) :
    review check_cfa8b89b2fd6_10 e = .missing ↔ gap check_cfa8b89b2fd6_10 e :=
  gap_iff check_cfa8b89b2fd6_10 e
example : tests check_cfa8b89b2fd6_10 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《齐齐哈尔市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128123bef52ca
原文节选
第十五条（节选）　住宅小区的道路，由物业企业负责养护、维修。
办理管理主体
-/
def check_a8236ae3b22d_15 : Rule := ⟨"住宅小区的道路，", "物业企业", .administer, "负责养护、维修", false, false⟩
theorem rule_a8236ae3b22d_15 (e : Evidence) :
    review check_a8236ae3b22d_15 e = .missing ↔ gap check_a8236ae3b22d_15 e :=
  gap_iff check_a8236ae3b22d_15 e
example : tests check_a8236ae3b22d_15 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《齐齐哈尔市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183d3f7adea37c9
原文节选
第十一条（节选）　户外牌匾、广告的设置标准，由市市容环境卫生行政主管部门制定并且公布。
制定编制主体
-/
def check_6677b34f8a8a_11 : Rule := ⟨"户外牌匾、广告的设置标准，", "市市容环境卫生行政主管部门", .prepare, "制定并且公布", false, false⟩
theorem rule_6677b34f8a8a_11 (e : Evidence) :
    review check_6677b34f8a8a_11 e = .missing ↔ gap check_6677b34f8a8a_11 e :=
  gap_iff check_6677b34f8a8a_11 e
example : tests check_6677b34f8a8a_11 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《齐齐哈尔市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612879308a368e
原文节选
第十七条（节选）　殡仪馆建设由市、县（市）民政部门提出方案，
制定编制主体
-/
def check_4c6156388635_17 : Rule := ⟨"殡仪馆建设", "市、县（市）民政部门", .prepare, "提出方案", false, false⟩
theorem rule_4c6156388635_17 (e : Evidence) :
    review check_4c6156388635_17 e = .missing ↔ gap check_4c6156388635_17 e :=
  gap_iff check_4c6156388635_17 e
example : tests check_4c6156388635_17 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《齐齐哈尔市限制养犬规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a14d05b08
原文节选
第二十六条（节选）　本规定具体应用中的问题，由市人民政府负责解释。
办理管理主体
-/
def check_4db21f02bdcc_26 : Rule := ⟨"本规定具体应用中的问题，", "市人民政府", .administer, "负责解释", false, false⟩
theorem rule_4db21f02bdcc_26 (e : Evidence) :
    review check_4db21f02bdcc_26 e = .missing ↔ gap check_4db21f02bdcc_26 e :=
  gap_iff check_4db21f02bdcc_26 e
example : tests check_4db21f02bdcc_26 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
