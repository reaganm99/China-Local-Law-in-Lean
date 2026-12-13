import Std

/- 《福州市农业技术推广若干规定》
福州市人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016128007e7041d4
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128007e7041d4
-/

namespace LocalLaw.«福建省».«福州市».«福州市农业技术推广若干规定»

/- 原文
第三条　 
农业技术推广网络由市、县(市、区)的农业技术推广中心(站)、乡(镇)农业技术推广中心(站)、村农业技术推广组组成。
-/

/- 所列实体条件及程序。市县农业技术推广中心站、乡镇农业技术推广中心站及村农业技术推广组构成网络。 -/
def extensionNetworkMember (institution : Nat) : Bool :=
  decide (1 ≤ institution ∧ institution ≤ 4)
theorem extensionNetworkMember_rule : extensionNetworkMember 4 = true := by decide
example : extensionNetworkMember 4 = true := by decide
example : extensionNetworkMember 5 = false := by decide

/- 原文
第十五条　 
在乡(镇)农业技术推广中心(站)从事农业技术推广工作30年(女25年)以上的农业技术人员，退休后享受原标准工资百分之百退休金。
-/

/- 所列实体条件及程序。乡镇推广中心站从事农业技术推广的退休农业技术人员，女性年限至少二十五年，其他至少三十年，享受原标准工资全额退休金。 -/
def fullOriginalSalaryPension (retiredEligibleTechnician female : Bool) (serviceYears : Nat) : Bool :=
  retiredEligibleTechnician && decide ((if female then 25 else 30) ≤ serviceYears)
theorem fullOriginalSalaryPension_rule : fullOriginalSalaryPension true true 25 = true ∧ fullOriginalSalaryPension true false 25 = false := by decide
example : fullOriginalSalaryPension true true 25 = true := by decide
example : fullOriginalSalaryPension true false 29 = false := by decide

/- 原文
第十七条　 
农业技术推广机构、农业科研单位和有关院校可根据农村经济发展的需要，兴办经济实体，开展技术指导与物资供应相结合等多种形式的经营服务，其合法经营和收入受法律保护。
-/

/- 所列实体条件及程序。农业推广机构、农业科研单位和有关院校可依农村经济发展需要办实体及开展经营服务，合法经营和收入受保护。 -/
def extensionEnterpriseService (institution : Nat) (ruralNeed lawfulBusiness : Bool) : Bool × Bool :=
  let eligible := decide (1 ≤ institution ∧ institution ≤ 3)
  (eligible && ruralNeed, eligible && lawfulBusiness)
theorem extensionEnterpriseService_rule : extensionEnterpriseService 3 true true = (true, true) := by decide
example : extensionEnterpriseService 3 true true = (true, true) := by decide
example : extensionEnterpriseService 3 true false = (true, false) := by decide

/- 原文
第十八条　 
乡、村的农业技术推广站、水技站、林业站、植保站、经管站、水管站、畜牧兽医站、种子站、农机站、气象站，以及农民技术组织、专业合作社和城镇其他各类事业单位为农业生产提供技术服务或劳务所取得的收入，暂免征收所得税。
农业机耕、排灌、病虫害防治、植保、农牧保险，以及相关的技术培训业务，禽畜、水生动物的配种和疾病防治免征营业税。
-/

/- 所列实体条件及程序。所列单位为农业生产提供技术服务或劳务的所得暂免所得税。对本条列举的非敏感业务建模其营业税免征条件。 -/
def agriculturalTaxRelief (listedProvider agriculturalServiceIncome : Bool) (activity : Nat) : Bool × Bool :=
  (listedProvider && agriculturalServiceIncome, decide (1 ≤ activity ∧ activity ≤ 4))
theorem agriculturalTaxRelief_rule : agriculturalTaxRelief true true 4 = (true, true) := by decide
example : agriculturalTaxRelief true true 4 = (true, true) := by decide
example : agriculturalTaxRelief true false 5 = (false, false) := by decide

end LocalLaw.«福建省».«福州市».«福州市农业技术推广若干规定»
