import Std

/- 《青岛市红十字会条例》
青岛市人民代表大会常务委员会 · 索引公布日 2025-11-20，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b355bf14e2f8f
-/

namespace LocalLaw.«山东省».«青岛市».«青岛市红十字会条例»

/- 原文
第三条　红十字会是中国共产党领导下的群团组织，是从事人道主义工作的社会救助团体，是党和政府在人道领域的助手和联系群众的桥梁纽带，依照法律、法规和中国红十字会章程独立自主开展工作。
-/

/- 自主开展工作的规范依据。独立自主开展工作依照法律、法规和中国红十字会章程 -/
def independentWorkCompliant (law regulations charter : Bool) : Bool :=
  law && regulations && charter

theorem charterComplianceRequired (law regulations : Bool) :
    independentWorkCompliant law regulations false = false := by
  simp [independentWorkCompliant]

example : independentWorkCompliant true true true = true := by decide
example : independentWorkCompliant true false true = false := by decide

/- 原文
第七条　市、区（市）按照行政区域建立红十字会，依法取得社会团体法人资格，设置独立的财务、办公场所，配备专职工作人员。
镇、街道、村、社区和学校、医疗机构、企业等单位，根据需要可以建立红十字会基层组织，并为其开展工作提供必要保障。
上级红十字会指导下级红十字会工作。
-/

/- 市和区（市）红十字会设置要求。市和区（市）依法取得法人资格，并具备独立财务、办公场所及专职工作人员 -/
inductive SocietyLevel where
  | city | district | grassroots

def meetsMandatorySetup (level : SocietyLevel)
    (legalPerson independentFinance office fullTimeStaff : Bool) : Bool :=
  match level with
  | .city | .district => legalPerson && independentFinance && office && fullTimeStaff
  | .grassroots => true

theorem districtNeedsFullTimeStaff (legalPerson independentFinance office : Bool) :
    meetsMandatorySetup .district legalPerson independentFinance office false = false := by
  simp [meetsMandatorySetup]

example : meetsMandatorySetup .city true true true true = true := by decide
example : meetsMandatorySetup .city true false true true = false := by decide

/- 原文
第三十三条　市、区（市）红十字会财产的收入和使用情况，依法接受财政、审计、税务等部门的监督。
市、区（市）红十字会接受社会捐赠及其使用情况，依法接受民政部门的监督。
-/

/- 财产及社会捐赠监督分工。市和区（市）红十字会财产收入及使用接受财政、审计和税务等部门监督，社会捐赠的接受和使用接受民政部门监督 -/
inductive OversightDepartment where
  | finance | audit | taxation | civilAffairs

inductive OversightSubject where
  | propertyRevenueAndUse | donationReceiptAndUse

def expresslyOversees : OversightDepartment → OversightSubject → Bool
  | .finance, .propertyRevenueAndUse | .audit, .propertyRevenueAndUse
  | .taxation, .propertyRevenueAndUse | .civilAffairs, .donationReceiptAndUse => true
  | _, _ => false

theorem civilAffairsOverseesDonations :
    expresslyOversees .civilAffairs .donationReceiptAndUse = true := rfl

example : expresslyOversees .audit .propertyRevenueAndUse = true := rfl
example : expresslyOversees .audit .donationReceiptAndUse = false := rfl

end LocalLaw.«山东省».«青岛市».«青岛市红十字会条例»
