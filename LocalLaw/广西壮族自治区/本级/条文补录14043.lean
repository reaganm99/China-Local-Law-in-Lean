import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《广西壮族自治区专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4f69623fc
原文节选
第二十四条（节选）　专利管理部门认定专利侵权行为不成立的，应当书面告知请求人；
说明与告知内容核对
-/
def check_eff5ff5e8164_24 : Rule := ⟨"专利管理部门认定专利侵权行为不成立的，", .explain, some "书面", "告知", "请求人", []⟩
theorem rule_eff5ff5e8164_24 (e : Evidence) :
    review check_eff5ff5e8164_24 e = .unmet ↔ deficient check_eff5ff5e8164_24 e :=
  gap_iff check_eff5ff5e8164_24 e
example : tests check_eff5ff5e8164_24 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .unmet, .pending, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
