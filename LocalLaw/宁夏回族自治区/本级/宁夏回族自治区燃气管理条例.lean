import Std

/- 《宁夏回族自治区燃气管理条例》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2023-09-23，施行日 2023-11-01
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41ed0fbd7dea
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区燃气管理条例»

/- 原文
第二十三条　管道燃气的用气量，应当以法定计量检定机构检定合格的燃气计量装置的记录为准。
燃气用户对管道燃气计量有异议的，可以按照有关规定委托法定计量检定机构检定，经检定误差在法定范围的，检定费用由燃气用户承担；检定误差超过法定范围的，由燃气经营企业承担，并由燃气经营企业免费更换燃气计量装置，退还多收取的燃气费。
-/

/- 管道燃气计量异议的检定费用与处理。按法定机构的检定误差是否超出法定范围区分费用承担主体。超范围时，企业还须免费更换装置并退还多收费用。 -/
def userPays (outsideRange : Bool) : Bool := !outsideRange
def enterpriseDuties (outsideRange : Bool) : Bool × Bool × Bool :=
  (outsideRange, outsideRange, outsideRange)
theorem excess_error_triggers_enterprise_duties :
    enterpriseDuties true = (true, true, true) ∧ userPays true = false := by
  decide
example : userPays false = true := by decide
example : enterpriseDuties false = (false, false, false) := by decide

/- 原文
第五十一条　违反本条例规定，未取得燃气经营许可证从事燃气经营活动的，由燃气管理部门责令停止违法行为，处五万元以上五十万元以下罚款；有违法所得的，没收违法所得；构成犯罪的，依法追究刑事责任。
违反本条例规定，燃气经营企业不按照燃气经营许可证的规定从事燃气经营活动的，由燃气管理部门责令限期改正，处三万元以上二十万元以下罚款；有违法所得的，没收违法所得；情节严重的，吊销燃气经营许可证；构成犯罪的，依法追究刑事责任。
-/

/- 燃气经营许可违法的罚款、没收和吊销。无证经营与超出许可规定经营的罚款区间不同。有违法所得时没收，持证但违反许可规定且情节严重时吊销许可证。 -/
inductive LicenseViolation where
  | unlicensed
  | outsideLicense
def fineWithinRange (violation : LicenseViolation) (yuan : Nat) : Bool :=
  match violation with
  | .unlicensed => decide (50000 ≤ yuan ∧ yuan ≤ 500000)
  | .outsideLicense => decide (30000 ≤ yuan ∧ yuan ≤ 200000)
def confiscateProceeds (hasUnlawfulProceeds : Bool) : Bool := hasUnlawfulProceeds
def revokeLicense (violation : LicenseViolation) (serious : Bool) : Bool :=
  match violation with
  | .unlicensed => false
  | .outsideLicense => serious
theorem license_violation_fine_ranges_overlap :
    fineWithinRange .unlicensed 50000 = true ∧
    fineWithinRange .outsideLicense 50000 = true := by decide
example : fineWithinRange .unlicensed 49999 = false := by decide
example : fineWithinRange .outsideLicense 200001 = false := by decide
example : confiscateProceeds true = true ∧ revokeLicense .outsideLicense true = true := by decide
example : revokeLicense .outsideLicense false = false := by decide

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区燃气管理条例»
