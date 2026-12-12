import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《汉中市住宅小区物业服务监督条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197e93a0986207e
原文节选
第三十三条（节选）　住宅小区物业服务等级的划分和评定，由市、县（区）住房和城乡建设主管部门制定具体的指导标准，
制定编制主体
-/
def check_6e1c84881818_33 : Rule := ⟨"住宅小区物业服务等级的划分和评定，", "市、县（区）住房和城乡建设主管部门", .prepare, "制定具体的指导标准", false, false⟩
theorem rule_6e1c84881818_33 (e : Evidence) :
    review check_6e1c84881818_33 e = .missing ↔ gap check_6e1c84881818_33 e :=
  gap_iff check_6e1c84881818_33 e
example : tests check_6e1c84881818_33 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《汉中市住宅小区物业服务监督条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197e93a0986207e
原文节选
第三十八条（节选）　实行政府指导价的由市、县人民政府确定下调幅度。
决定审批主体
-/
def check_6e1c84881818_38 : Rule := ⟨"实行政府指导价的", "市、县人民政府", .decide, "确定下调幅度", false, false⟩
theorem rule_6e1c84881818_38 (e : Evidence) :
    review check_6e1c84881818_38 e = .missing ↔ gap check_6e1c84881818_38 e :=
  gap_iff check_6e1c84881818_38 e
example : tests check_6e1c84881818_38 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《汉中市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191925875743d89
原文节选
第四十三条（节选）　常务委员会法制工作委员会拟订市地方性法规解释草案，由主任会议决定列入常务委员会会议议程。
决定审批主体
-/
def check_38e1a8e9af7a_43 : Rule := ⟨"常务委员会法制工作委员会拟订市地方性法规解释草案，", "主任会议", .decide, "决定列入常务委员会会议议程", false, false⟩
theorem rule_38e1a8e9af7a_43 (e : Evidence) :
    review check_38e1a8e9af7a_43 e = .missing ↔ gap check_38e1a8e9af7a_43 e :=
  gap_iff check_38e1a8e9af7a_43 e
example : tests check_38e1a8e9af7a_43 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《汉中市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191925875743d89
原文节选
第五十条（节选）　立法规划和立法计划，由常务委员会法制工作委员会拟订，
制定编制主体
-/
def check_38e1a8e9af7a_50 : Rule := ⟨"立法规划和立法计划，", "常务委员会法制工作委员会", .prepare, "拟订", false, false⟩
theorem rule_38e1a8e9af7a_50 (e : Evidence) :
    review check_38e1a8e9af7a_50 e = .missing ↔ gap check_38e1a8e9af7a_50 e :=
  gap_iff check_38e1a8e9af7a_50 e
example : tests check_38e1a8e9af7a_50 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《汉中藤编保护发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a28eaed270d4d
原文节选
第四条（节选）　汉中藤编保护传承对象的认定由市、县（区）人民政府文化主管部门负责，
办理管理主体
-/
def check_b990a0f55b61_4 : Rule := ⟨"汉中藤编保护传承对象的认定", "市、县（区）人民政府文化主管部门", .administer, "负责", false, false⟩
theorem rule_b990a0f55b61_4 (e : Evidence) :
    review check_b990a0f55b61_4 e = .missing ↔ gap check_b990a0f55b61_4 e :=
  gap_iff check_b990a0f55b61_4 e
example : tests check_b990a0f55b61_4 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
