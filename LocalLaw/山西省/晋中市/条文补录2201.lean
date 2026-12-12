import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《晋中市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019095348f3e0292
原文节选
第十五条（节选）　立法计划在实施过程中需要调整的，由市人民代表大会常务委员会法制工作委员会提出意见，
制定编制主体
-/
def check_f3155e3327e6_15 : Rule := ⟨"立法计划在实施过程中需要调整的，", "市人民代表大会常务委员会法制工作委员会", .prepare, "提出意见", false, false⟩
theorem rule_f3155e3327e6_15 (e : Evidence) :
    review check_f3155e3327e6_15 e = .missing ↔ gap check_f3155e3327e6_15 e :=
  gap_iff check_f3155e3327e6_15 e
example : tests check_f3155e3327e6_15 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《晋中市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196ad97a00c04fa
原文节选
第十二条（节选）　跨行政区域的，由共同的上一级环境卫生主管部门确定。
决定审批主体
-/
def check_9dc24a9dc065_12 : Rule := ⟨"跨行政区域的，", "共同的上一级环境卫生主管部门", .decide, "确定", false, false⟩
theorem rule_9dc24a9dc065_12 (e : Evidence) :
    review check_9dc24a9dc065_12 e = .missing ↔ gap check_9dc24a9dc065_12 e :=
  gap_iff check_9dc24a9dc065_12 e
example : tests check_9dc24a9dc065_12 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《晋中市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cce699732132a
原文节选
第二十条（节选）　电梯日常运行、维护保养、检验、检测、安全评估等所需费用由电梯使用单位承担。
办理管理主体
-/
def check_8d97717d95e4_20 : Rule := ⟨"电梯日常运行、维护保养、检验、检测、安全评估等所需费用", "电梯使用单位", .administer, "承担", false, false⟩
theorem rule_8d97717d95e4_20 (e : Evidence) :
    review check_8d97717d95e4_20 e = .missing ↔ gap check_8d97717d95e4_20 e :=
  gap_iff check_8d97717d95e4_20 e
example : tests check_8d97717d95e4_20 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《晋中市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101940748f1ef286e
原文节选
第十一条（节选）　市、县级集中式饮用水水源保护区的划定，由市、县（市、区）人民政府提出划定方案，
制定编制主体
-/
def check_a0f77e9bab36_11 : Rule := ⟨"市、县级集中式饮用水水源保护区的划定，", "市、县（市、区）人民政府", .prepare, "提出划定方案", false, false⟩
theorem rule_a0f77e9bab36_11 (e : Evidence) :
    review check_a0f77e9bab36_11 e = .missing ↔ gap check_a0f77e9bab36_11 e :=
  gap_iff check_a0f77e9bab36_11 e
example : tests check_a0f77e9bab36_11 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
