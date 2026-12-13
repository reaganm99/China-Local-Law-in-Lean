import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《西藏自治区实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a139c28ea41f0b
原文节选
第十八条（节选）　渔业捕捞许可证种类及使用时间分别为：临时捕捞许可证，有效期为1年；捕捞许可证，有效期为3年，每年审核一次；专项（特许）捕捞许可证，按审批时限使用。
捕捞许可证期限
-/
-- 捕捞许可证期限。类别一临时、二普通、三专项特许，专项只核对整年审批期限，年度审核另计。
def fishingTerm_aa2f8c3a4e9c_18 (permitClass approvalYears years : Nat) : Bool :=
  (permitClass == 1 && years == 1) || (permitClass == 2 && years == 3) || (permitClass == 3 && approvalYears == years)
theorem rule_aa2f8c3a4e9c_18 : fishingTerm_aa2f8c3a4e9c_18 1 8 1 = true ∧ fishingTerm_aa2f8c3a4e9c_18 1 3 3 = false := by decide
example : fishingTerm_aa2f8c3a4e9c_18 1 8 1 = true := by decide
example : fishingTerm_aa2f8c3a4e9c_18 2 2 3 = true := by decide
example : fishingTerm_aa2f8c3a4e9c_18 3 4 4 = true := by decide
example : fishingTerm_aa2f8c3a4e9c_18 1 3 3 = false := by decide
example : fishingTerm_aa2f8c3a4e9c_18 2 1 1 = false := by decide
example : fishingTerm_aa2f8c3a4e9c_18 3 4 3 = false := by decide

end LocalLaw.Supplement
