import Std

/- 《宁夏回族自治区促进科技成果转化条例》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2018-09-14，施行日 2018-11-01
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae13016652c82be502a8
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区促进科技成果转化条例»

/- 原文
第十四条　利用财政资金资助的应用类科技项目，应当在项目完成后一年内实施转化。逾期未实施转化的，组织实施该项目的政府有关部门、管理机构可以授权他人实施成果转化，成果研发团队或者完成人拥有优先转化权。
-/

/- 财政资助应用类项目逾期转化。财政资助的应用类项目完成满一年且仍未转化时，组织实施机关可授权他人转化。模型以一年期限是否已经届满为输入。 -/
def mayAuthorizeThirdParty (publiclyFunded applied deadlineExpired convertedByDeadline : Bool) : Bool :=
  publiclyFunded && applied && deadlineExpired && !convertedByDeadline

theorem thirdPartyAuthorizationConditions (publiclyFunded applied deadlineExpired convertedByDeadline : Bool) :
    mayAuthorizeThirdParty publiclyFunded applied deadlineExpired convertedByDeadline = true ↔
      publiclyFunded = true ∧ applied = true ∧ deadlineExpired = true ∧ convertedByDeadline = false := by
  cases publiclyFunded <;> cases applied <;> cases deadlineExpired <;> cases convertedByDeadline <;> decide

example : mayAuthorizeThirdParty true true true false = true := by decide
example : mayAuthorizeThirdParty true true true true = false := by decide
example : mayAuthorizeThirdParty true true false false = false := by decide

/- 原文
第四十二条　在科技成果转化活动中骗取奖励和荣誉称号、诈骗钱财、非法牟利的，由县级以上人民政府科学技术行政部门或者其他有关部门依照管理职责责令改正，对相关单位和个人予以通报批评，取消该奖励和荣誉称号，处以一万元以上十万元以下的罚款；有违法所得的，没收违法所得，并处违法所得一倍以上三倍以下的罚款；给他人造成经济损失的，依法承担民事赔偿责任；构成犯罪的，依法追究刑事责任。
-/

/- 违法所得倍数罚款。已构成本条规定的违法且存在违法所得时，另处所得一至三倍罚款。以同一最小货币单位计量。 -/
def gainFineInRange (coveredViolation : Bool) (gain fine : Nat) : Bool :=
  coveredViolation && decide (0 < gain ∧ gain ≤ fine ∧ fine ≤ 3 * gain)

theorem gainFineUpperEndpoint (gain : Nat) (positive : 0 < gain) :
    gainFineInRange true gain (3 * gain) = true := by
  have lower : gain ≤ 3 * gain := by omega
  simp [gainFineInRange, positive, lower]

example : gainFineInRange true 15000 45000 = true := by decide
example : gainFineInRange true 15000 45001 = false := by decide
example : gainFineInRange true 0 0 = false := by decide

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区促进科技成果转化条例»
