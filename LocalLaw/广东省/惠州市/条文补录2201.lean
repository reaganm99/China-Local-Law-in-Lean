import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《惠州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921cf0c11d542b
原文节选
第十一条（节选）　立法项目库是常务委员会为了储备年度立法计划项目而建立的法规项目总汇，由常务委员会法制工作机构负责项目的征集、汇总，
办理管理主体
-/
def check_7ec086671e9d_11 : Rule := ⟨"立法项目库是常务委员会为了储备年度立法计划项目而建立的法规项目总汇，", "常务委员会法制工作机构", .administer, "负责项目的征集、汇总", false, false⟩
theorem rule_7ec086671e9d_11 (e : Evidence) :
    review check_7ec086671e9d_11 e = .missing ↔ gap check_7ec086671e9d_11 e :=
  gap_iff check_7ec086671e9d_11 e
example : tests check_7ec086671e9d_11 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《惠州市罗浮山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01633d3d7fb542b1
原文节选
第二条（节选）　罗浮山风景名胜区及其外围保护地带的范围依照国务院批准的《罗浮山风景名胜区总体规划》确定，由博罗县人民政府向社会公布。
公告发布主体
-/
def check_2f0eb137315d_2 : Rule := ⟨"罗浮山风景名胜区及其外围保护地带的范围依照国务院批准的《罗浮山风景名胜区总体规划》确定，", "博罗县人民政府", .publish, "向社会公布", false, false⟩
theorem rule_2f0eb137315d_2 (e : Evidence) :
    review check_2f0eb137315d_2 e = .missing ↔ gap check_2f0eb137315d_2 e :=
  gap_iff check_2f0eb137315d_2 e
example : tests check_2f0eb137315d_2 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
