import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《温州市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de1578bf70e43
原文节选
第十条（节选）　城市书房建设和管理具体办法由市人民政府制定并公布。
制定编制主体
-/
def check_880459fb8959_10 : Rule := ⟨"城市书房建设和管理具体办法", "市人民政府", .prepare, "制定并公布", false, false⟩
theorem rule_880459fb8959_10 (e : Evidence) :
    review check_880459fb8959_10 e = .missing ↔ gap check_880459fb8959_10 e :=
  gap_iff check_880459fb8959_10 e
example : tests check_880459fb8959_10 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《温州市危险住宅处置规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6165831c016168b3cc33008d
原文节选
第六条（节选）　认定不构成危险住宅的，鉴定费用由住房城乡建设主管部门承担。
办理管理主体
-/
def check_23340c0303dc_6 : Rule := ⟨"认定不构成危险住宅的，鉴定费用", "住房城乡建设主管部门", .administer, "承担", false, false⟩
theorem rule_23340c0303dc_6 (e : Evidence) :
    review check_23340c0303dc_6 e = .missing ↔ gap check_23340c0303dc_6 e :=
  gap_iff check_23340c0303dc_6 e
example : tests check_23340c0303dc_6 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《温州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb67fb08180168129dddc4014b
原文节选
第三十一条（节选）　社会服务的具体办法,由市人民政府制定。
制定编制主体
-/
def check_32d176ff7408_31 : Rule := ⟨"社会服务的具体办法,", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_32d176ff7408_31 (e : Evidence) :
    review check_32d176ff7408_31 e = .missing ↔ gap check_32d176ff7408_31 e :=
  gap_iff check_32d176ff7408_31 e
example : tests check_32d176ff7408_31 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《温州市瓯柑保护发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b914947d34a32
原文节选
第七条（节选）　核心保护区范围需要调整的，由核心保护区所在地管理机构会商市农业农村主管部门、相关区人民政府提出建议，
制定编制主体
-/
def check_0c1985eb45d7_7 : Rule := ⟨"核心保护区范围需要调整的，", "核心保护区所在地管理机构会商市农业农村主管部门、相关区人民政府", .prepare, "提出建议", false, false⟩
theorem rule_0c1985eb45d7_7 (e : Evidence) :
    review check_0c1985eb45d7_7 e = .missing ↔ gap check_0c1985eb45d7_7 e :=
  gap_iff check_0c1985eb45d7_7 e
example : tests check_0c1985eb45d7_7 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《温州市瓯柑保护发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b914947d34a32
原文节选
第十六条（节选）　瓯柑农作物种子生产经营许可证管理办法由市人民政府另行制定。
制定编制主体
-/
def check_0c1985eb45d7_16 : Rule := ⟨"瓯柑农作物种子生产经营许可证管理办法", "市人民政府", .prepare, "制定", false, true⟩
theorem rule_0c1985eb45d7_16 (e : Evidence) :
    review check_0c1985eb45d7_16 e = .missing ↔ gap check_0c1985eb45d7_16 e :=
  gap_iff check_0c1985eb45d7_16 e
example : tests check_0c1985eb45d7_16 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《温州市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163fc4d721e5a28
原文节选
第六条（节选）　具体方案和步骤由市人民政府确定。
决定审批主体
-/
def check_66a98cf0ce13_6 : Rule := ⟨"具体方案和步骤", "市人民政府", .decide, "确定", false, false⟩
theorem rule_66a98cf0ce13_6 (e : Evidence) :
    review check_66a98cf0ce13_6 e = .missing ↔ gap check_66a98cf0ce13_6 e :=
  gap_iff check_66a98cf0ce13_6 e
example : tests check_66a98cf0ce13_6 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
