import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《张家口市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6118f7632ce4
原文节选
第十一条（节选）　在业主、业主大会选聘物业服务人之前，建设单位选聘物业服务人的，应当签订书面的前期物业服务合同。
签署事项核对
-/
def check_499e39475d2a_11 : Rule := ⟨"在业主、业主大会选聘物业服务人之前，建设单位选聘物业服务人的，", .sign, none, "签订", "书面的前期物业服务合同", []⟩
theorem rule_499e39475d2a_11 (e : Evidence) :
    review check_499e39475d2a_11 e = .unmet ↔ deficient check_499e39475d2a_11 e :=
  gap_iff check_499e39475d2a_11 e
example : tests check_499e39475d2a_11 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《张家口市禁牧条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01624b23587634c6
原文节选
第十条（节选）　禁牧规划应当包括禁牧区域、禁牧期限、禁牧方式等内容。
明确事项核对
-/
def check_c0ec61b188f2_10 : Rule := ⟨"禁牧规划", .specify, none, "包括", "禁牧区域、禁牧期限、禁牧方式等内容", []⟩
theorem rule_c0ec61b188f2_10 (e : Evidence) :
    review check_c0ec61b188f2_10 e = .unmet ↔ deficient check_c0ec61b188f2_10 e :=
  gap_iff check_c0ec61b188f2_10 e
example : tests check_c0ec61b188f2_10 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
