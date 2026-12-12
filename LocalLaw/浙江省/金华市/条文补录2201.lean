import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《金华市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b9c0cce6e2889
原文节选
第十条（节选）　申报市级传统村落，由乡（镇）人民政府、街道办事处向县（市、区）传统村落保护主管部门提出申请，
制定编制主体
-/
def check_caf39de3900f_10 : Rule := ⟨"申报市级传统村落，", "乡（镇）人民政府、街道办事处向县（市、区）传统村落保护主管部门", .prepare, "提出申请", false, false⟩
theorem rule_caf39de3900f_10 (e : Evidence) :
    review check_caf39de3900f_10 e = .missing ↔ gap check_caf39de3900f_10 e :=
  gap_iff check_caf39de3900f_10 e
example : tests check_caf39de3900f_10 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《金华市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b9c0cce6e2889
原文节选
第二十七条（节选）　传统建筑保护示范项目的实施办法，由市住房城乡建设部门制定。
制定编制主体
-/
def check_caf39de3900f_27 : Rule := ⟨"传统建筑保护示范项目的实施办法，", "市住房城乡建设部门", .prepare, "制定", false, false⟩
theorem rule_caf39de3900f_27 (e : Evidence) :
    review check_caf39de3900f_27 e = .missing ↔ gap check_caf39de3900f_27 e :=
  gap_iff check_caf39de3900f_27 e
example : tests check_caf39de3900f_27 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《金华市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f93f45001
原文节选
第八条（节选）　市人民代表大会常务委员会的立法规划和年度立法计划，由市人民代表大会常务委员会法制工作委员会负责编制，
办理管理主体
-/
def check_9b09218cc756_8 : Rule := ⟨"市人民代表大会常务委员会的立法规划和年度立法计划，", "市人民代表大会常务委员会法制工作委员会", .administer, "负责编制", false, false⟩
theorem rule_9b09218cc756_8 (e : Evidence) :
    review check_9b09218cc756_8 e = .missing ↔ gap check_9b09218cc756_8 e :=
  gap_iff check_9b09218cc756_8 e
example : tests check_9b09218cc756_8 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《金华市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f93f45001
原文节选
第五十四条（节选）　法制委员会研究拟订市地方性法规解释草案，由主任会议决定列入常务委员会会议议程。
决定审批主体
-/
def check_9b09218cc756_54 : Rule := ⟨"法制委员会研究拟订市地方性法规解释草案，", "主任会议", .decide, "决定列入常务委员会会议议程", false, false⟩
theorem rule_9b09218cc756_54 (e : Evidence) :
    review check_9b09218cc756_54 e = .missing ↔ gap check_9b09218cc756_54 e :=
  gap_iff check_9b09218cc756_54 e
example : tests check_9b09218cc756_54 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《金华市城市市容和环境卫生管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709e4e28072dda
原文节选
第九条（节选）　路（街）长制的具体规定由市、县（市、区）人民政府另行制定。
制定编制主体
-/
def check_51bfe6fd98bd_9 : Rule := ⟨"路（街）长制的具体规定", "市、县（市、区）人民政府", .prepare, "制定", false, true⟩
theorem rule_51bfe6fd98bd_9 (e : Evidence) :
    review check_51bfe6fd98bd_9 e = .missing ↔ gap check_51bfe6fd98bd_9 e :=
  gap_iff check_51bfe6fd98bd_9 e
example : tests check_51bfe6fd98bd_9 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《金华市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a662c5903dc
原文节选
第三十六条（节选）　社会服务的具体实施办法，由市人民政府另行制定。
制定编制主体
-/
def check_801df106f9dd_36 : Rule := ⟨"社会服务的具体实施办法，", "市人民政府", .prepare, "制定", false, true⟩
theorem rule_801df106f9dd_36 (e : Evidence) :
    review check_801df106f9dd_36 e = .missing ↔ gap check_801df106f9dd_36 e :=
  gap_iff check_801df106f9dd_36 e
example : tests check_801df106f9dd_36 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《金华市无偿施救规定》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a60170603a4
原文节选
第九条（节选）　具体方案由市、县（市、区）人民政府负责制定并组织实施。
办理管理主体
-/
def check_e03528d0807d_9 : Rule := ⟨"具体方案", "市、县（市、区）人民政府", .administer, "负责制定并组织实施", false, false⟩
theorem rule_e03528d0807d_9 (e : Evidence) :
    review check_e03528d0807d_9 e = .missing ↔ gap check_e03528d0807d_9 e :=
  gap_iff check_e03528d0807d_9 e
example : tests check_e03528d0807d_9 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
