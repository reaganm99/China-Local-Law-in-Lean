import Std

/- 按地方文本的完整单句分别翻译。补选使用经核实的选区标识。志愿者注册按当事人的申请和相应批准核对。
   服务项目只核对列举项，未列项目仍可属于公益服务。经费只判别来源，不据此判断管理、支出和其他合法性。 -/
namespace LocalLaw.Supplement

/- 《新疆维吾尔自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d71edddb02e2d
原文节选
第二十二条（节选）　志愿服务经费由政府支持、社会捐赠、基金收益和其他合法收入组成。
志愿服务的经费来源
-/
inductive Funding_141abe6d9494_22 where
  | government | socialDonation | fundProceeds | other (lawful : Option Bool)
def incomeSource_141abe6d9494_22 : Funding_141abe6d9494_22 → Bool
  | .government | .socialDonation | .fundProceeds => true
  | .other legal => decide (legal = some true)
theorem rule_141abe6d9494_22 (status : Option Bool) :
    incomeSource_141abe6d9494_22 (.other status) = true ↔ status = some true := by simp [incomeSource_141abe6d9494_22]
example : incomeSource_141abe6d9494_22 .socialDonation = true := by decide
example : incomeSource_141abe6d9494_22 (.other (some true)) = true := by decide
example : incomeSource_141abe6d9494_22 (.other (some false)) = false := by decide
example : incomeSource_141abe6d9494_22 (.other none) = false := by decide

end LocalLaw.Supplement
