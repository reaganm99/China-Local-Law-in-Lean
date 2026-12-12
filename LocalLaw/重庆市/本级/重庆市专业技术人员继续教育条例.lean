import Std

/- 《重庆市专业技术人员继续教育条例》
重庆市人民代表大会常务委员会 · 索引公布日 2025-07-31，施行日 2025-07-31
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199cd25238152ea
-/

namespace LocalLaw.«重庆市».«重庆市专业技术人员继续教育条例»

/- 原文
第六条　专业技术人员接受继续教育，享受下列权利：
（一）每年接受继续教育的累计时间应当符合国家有关规定；
（二）接受继续教育期间享受与本单位在岗工作人员同等的工资、福利待遇，但是与本单位另有约定的除外；
（三）有权就侵害其接受继续教育权利的行为向人力资源和社会保障部门或者行业主管部门提出申诉或者申请仲裁。
-/

/- 第二项工资和福利待遇。单位另有约定时适用例外。 -/
def payBenefitsRule (otherAgreement equalPay equalBenefits : Bool) : Bool :=
  otherAgreement || (equalPay && equalBenefits)
theorem equalTreatmentWithoutAgreement (pay benefits : Bool) :
    payBenefitsRule false pay benefits = (pay && benefits) := rfl
example : payBenefitsRule true false false = true := by decide
example : payBenefitsRule false true false = false := by decide

/- 原文
第十条　普通高等院校、经教育行政主管部门批准登记的各类职业教育机构，可以在其专业范围内从事继续教育活动。其他单位设立从事专业技术人员继续教育专门机构的，应当经教育行政主管部门会同人力资源和社会保障部门审批。
-/

/- 两类机构的从事条件。高校或获教育部门批准登记的职教机构限在专业范围内从事，其他单位设立专门机构须联合审批。 -/
def regularProvider (university registeredVocational inScope : Bool) : Bool :=
  (university || registeredVocational) && inScope

def specializedInstitutionApproved (educationApproval humanResourcesApproval : Bool) : Bool :=
  educationApproval && humanResourcesApproval
theorem registeredVocationalWithinScope (university : Bool) :
    regularProvider university true true = true := by cases university <;> decide
example : regularProvider true false false = false := by decide
example : specializedInstitutionApproved true true = true := by decide
example : specializedInstitutionApproved true false = false := by decide

/- 原文
第十二条　专业技术人员应当在接受完继续教育后，凭有关证书或者证明文件，向所在单位或者代理其人事档案的人才交流机构申请记载。
-/

/- 申请记载所需材料和受理主体。教育完成后，凭证书或证明文件向单位或代理档案的人才交流机构申请。 -/
def recordApplication (completed certificate proof unit archiveAgent : Bool) : Bool :=
  completed && (certificate || proof) && (unit || archiveAgent)
theorem completionRequired (certificate proof unit agent : Bool) :
    recordApplication false certificate proof unit agent = false := rfl
example : recordApplication true false true false true = true := by decide
example : recordApplication true true false false false = false := by decide

/- 原文
第十六条　企、事业单位的继续教育经费按照国家会计制度和财务管理的规定在职工教育经费中支付。职工继续教育经费的比例不得低于职工工资总额的1.5％。
继续教育经费实行专款专用，不得截留、侵占、挪用。
-/

/- 经费最低比例和专款专用。最低比例为工资总额的1.5%，并禁止截留、侵占和挪用。金额以同一最小单位表示。 -/
def fundingMinimum (fund wages : Nat) : Bool :=
  decide (3 * wages ≤ 200 * fund)

def earmarkedFunding (withheld seized diverted : Bool) : Bool :=
  !(withheld || seized || diverted)
theorem exactFundingThreshold (fund wages : Nat) (h : 3 * wages = 200 * fund) :
    fundingMinimum fund wages = true := by
  simp [fundingMinimum, h]
example : fundingMinimum 15 1000 = true := by decide
example : fundingMinimum 14 1000 = false := by decide
example : earmarkedFunding false true false = false := by decide

end LocalLaw.«重庆市».«重庆市专业技术人员继续教育条例»
