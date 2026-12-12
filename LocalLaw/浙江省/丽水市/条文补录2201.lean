import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《丽水市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215bb942b2609
原文节选
第九条（节选）　实行自我管理的住宅小区，由业主委员会负责；
办理管理主体
-/
def check_a584eab4605a_9 : Rule := ⟨"实行自我管理的住宅小区，", "业主委员会", .administer, "负责", false, false⟩
theorem rule_a584eab4605a_9 (e : Evidence) :
    review check_a584eab4605a_9 e = .missing ↔ gap check_a584eab4605a_9 e :=
  gap_iff check_a584eab4605a_9 e
example : tests check_a584eab4605a_9 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《丽水市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215bb942b2609
原文节选
第十一条（节选）　跨行政区域的，由共同的上一级市容环境卫生行政主管部门确定。
决定审批主体
-/
def check_a584eab4605a_11 : Rule := ⟨"跨行政区域的，", "共同的上一级市容环境卫生行政主管部门", .decide, "确定", false, false⟩
theorem rule_a584eab4605a_11 (e : Evidence) :
    review check_a584eab4605a_11 e = .missing ↔ gap check_a584eab4605a_11 e :=
  gap_iff check_a584eab4605a_11 e
example : tests check_a584eab4605a_11 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《丽水市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdabead5a4c85
原文节选
第四十五条（节选）　老旧住宅区的范围由市、县（市、区）人民政府确定。
决定审批主体
-/
def check_515ba591fc22_45 : Rule := ⟨"老旧住宅区的范围", "市、县（市、区）人民政府", .decide, "确定", false, false⟩
theorem rule_515ba591fc22_45 (e : Evidence) :
    review check_515ba591fc22_45 e = .missing ↔ gap check_515ba591fc22_45 e :=
  gap_iff check_515ba591fc22_45 e
example : tests check_515ba591fc22_45 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《丽水市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdabead5a4c85
原文节选
第五十一条（节选）　具体续交办法由市、县（市）人民政府另行规定。
制定编制主体
-/
def check_515ba591fc22_51 : Rule := ⟨"具体续交办法", "市、县（市）人民政府", .prepare, "规定", false, true⟩
theorem rule_515ba591fc22_51 (e : Evidence) :
    review check_515ba591fc22_51 e = .missing ↔ gap check_515ba591fc22_51 e :=
  gap_iff check_515ba591fc22_51 e
example : tests check_515ba591fc22_51 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《丽水市革命遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017bbe14b4e37f2f
原文节选
第十四条（节选）　保护标志制作标准由市文化（文物）行政主管部门规定。
制定编制主体
-/
def check_73fbb7c1012e_14 : Rule := ⟨"保护标志制作标准", "市文化（文物）行政主管部门", .prepare, "规定", false, false⟩
theorem rule_73fbb7c1012e_14 (e : Evidence) :
    review check_73fbb7c1012e_14 e = .missing ↔ gap check_73fbb7c1012e_14 e :=
  gap_iff check_73fbb7c1012e_14 e
example : tests check_73fbb7c1012e_14 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《丽水市革命遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017bbe14b4e37f2f
原文节选
第二十一条（节选）　因重大公共利益需要进行建设活动，对革命遗址无法实施原址保护、确需迁移的，由县（市、区）人民政府制定革命遗址就近迁移方案，
制定编制主体
-/
def check_73fbb7c1012e_21 : Rule := ⟨"因重大公共利益需要进行建设活动，对革命遗址无法实施原址保护、确需迁移的，", "县（市、区）人民政府", .prepare, "制定革命遗址就近迁移方案", false, false⟩
theorem rule_73fbb7c1012e_21 (e : Evidence) :
    review check_73fbb7c1012e_21 e = .missing ↔ gap check_73fbb7c1012e_21 e :=
  gap_iff check_73fbb7c1012e_21 e
example : tests check_73fbb7c1012e_21 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
