import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《江门市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193046cd246710d
原文节选
第十七条（节选）　年度立法计划需要进行调整的，由常务委员会法制工作机构提出调整意见，
制定编制主体
-/
def check_3fd52927ae36_17 : Rule := ⟨"年度立法计划需要进行调整的，", "常务委员会法制工作机构", .prepare, "提出调整意见", false, false⟩
theorem rule_3fd52927ae36_17 (e : Evidence) :
    review check_3fd52927ae36_17 e = .missing ↔ gap check_3fd52927ae36_17 e :=
  gap_iff check_3fd52927ae36_17 e
example : tests check_3fd52927ae36_17 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江门市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193046cd246710d
原文节选
第六十六条（节选）　市人民代表大会及其常务委员会制定的地方性法规，由常务委员会负责解释。
办理管理主体
-/
def check_3fd52927ae36_66 : Rule := ⟨"市人民代表大会及其常务委员会制定的地方性法规，", "常务委员会", .administer, "负责解释", false, false⟩
theorem rule_3fd52927ae36_66 (e : Evidence) :
    review check_3fd52927ae36_66 e = .missing ↔ gap check_3fd52927ae36_66 e :=
  gap_iff check_3fd52927ae36_66 e
example : tests check_3fd52927ae36_66 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江门市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176218a33e844c7
原文节选
第七条（节选）　专家咨询机构的组成、任期、职责和议事规则由本级人民政府另行制定。
制定编制主体
-/
def check_0e2108622560_7 : Rule := ⟨"专家咨询机构的组成、任期、职责和议事规则", "本级人民政府", .prepare, "制定", false, true⟩
theorem rule_0e2108622560_7 (e : Evidence) :
    review check_0e2108622560_7 e = .missing ↔ gap check_0e2108622560_7 e :=
  gap_iff check_0e2108622560_7 e
example : tests check_0e2108622560_7 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《江门市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176218a33e844c7
原文节选
第二十二条（节选）　历史建筑根据其历史文化、艺术价值以及存续年份、完好程度等实行分类保护，由市人民政府城乡规划主管部门制定分类保护技术规范，
制定编制主体
-/
def check_0e2108622560_22 : Rule := ⟨"历史建筑根据其历史文化、艺术价值以及存续年份、完好程度等实行分类保护，", "市人民政府城乡规划主管部门", .prepare, "制定分类保护技术规范", false, false⟩
theorem rule_0e2108622560_22 (e : Evidence) :
    review check_0e2108622560_22 e = .missing ↔ gap check_0e2108622560_22 e :=
  gap_iff check_0e2108622560_22 e
example : tests check_0e2108622560_22 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江门市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb704c1290358
原文节选
第十二条（节选）　市容和环境卫生责任区跨区域的，由共同的上一级市容和环境卫生行政主管部门确定责任人。
决定审批主体
-/
def check_d5a316941c3b_12 : Rule := ⟨"市容和环境卫生责任区跨区域的，", "共同的上一级市容和环境卫生行政主管部门", .decide, "确定责任人", false, false⟩
theorem rule_d5a316941c3b_12 (e : Evidence) :
    review check_d5a316941c3b_12 e = .missing ↔ gap check_d5a316941c3b_12 e :=
  gap_iff check_d5a316941c3b_12 e
example : tests check_d5a316941c3b_12 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江门市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb704c1290358
原文节选
第三十八条（节选）　环境卫生设施补建、配置资金由属地县级人民政府统筹安排。
组织实施主体
-/
def check_d5a316941c3b_38 : Rule := ⟨"环境卫生设施补建、配置资金", "属地县级人民政府", .organize, "统筹安排", false, false⟩
theorem rule_d5a316941c3b_38 (e : Evidence) :
    review check_d5a316941c3b_38 e = .missing ↔ gap check_d5a316941c3b_38 e :=
  gap_iff check_d5a316941c3b_38 e
example : tests check_d5a316941c3b_38 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江门市居家社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019908385010263a
原文节选
第九条（节选）　农村地区由镇人民政府指导村民委员会根据实际条件配置居家社区养老服务用房。
办理管理主体
-/
def check_84d14424f208_9 : Rule := ⟨"农村地区", "镇人民政府", .administer, "指导村民委员会根据实际条件配置居家社区养老服务用房", false, false⟩
theorem rule_84d14424f208_9 (e : Evidence) :
    review check_84d14424f208_9 e = .missing ↔ gap check_84d14424f208_9 e :=
  gap_iff check_84d14424f208_9 e
example : tests check_84d14424f208_9 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江门市居家社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019908385010263a
原文节选
第十条（节选）　居家社区养老服务用房的移交程序和总面积、首层面积要求等，由市和县（市、区）人民政府另行制定具体实施办法。
制定编制主体
-/
def check_84d14424f208_10 : Rule := ⟨"居家社区养老服务用房的移交程序和总面积、首层面积要求等，", "市和县（市、区）人民政府", .prepare, "制定具体实施办法", false, true⟩
theorem rule_84d14424f208_10 (e : Evidence) :
    review check_84d14424f208_10 e = .missing ↔ gap check_84d14424f208_10 e :=
  gap_iff check_84d14424f208_10 e
example : tests check_84d14424f208_10 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《江门市居家社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019908385010263a
原文节选
第十八条（节选）　已依法办理社会服务机构登记的养老服务组织，由民政部门负责指导、监督和管理。
办理管理主体
-/
def check_84d14424f208_18 : Rule := ⟨"已依法办理社会服务机构登记的养老服务组织，", "民政部门", .administer, "负责指导、监督和管理", false, false⟩
theorem rule_84d14424f208_18 (e : Evidence) :
    review check_84d14424f208_18 e = .missing ↔ gap check_84d14424f208_18 e :=
  gap_iff check_84d14424f208_18 e
example : tests check_84d14424f208_18 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
