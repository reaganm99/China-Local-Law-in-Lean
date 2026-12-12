import Std

/- 《浙江省劳动保障监察条例》
浙江省人民代表大会常务委员会 · 索引公布日 2020-09-24，施行日 2020-09-24
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301752efd16ec014a
-/

namespace LocalLaw.«浙江省».«本级».«浙江省劳动保障监察条例»

/- 原文
第二十六条　人力资源社会保障主管部门在调查拖欠工资的投诉时，被投诉的用人单位负有提供工资支付凭证等证据的义务。用人单位拒绝提供或者逾期不能提供证据证明未拖欠工资的，人力资源社会保障主管部门可以根据投诉人提供的材料认定事实，并责令用人单位限期支付工资。
-/

/- 拖欠工资投诉调查中的证据后果。调查拖欠工资投诉时，用人单位拒绝提供证据，或者逾期不能提供证明未拖欠工资的证据时，主管部门可根据投诉人材料认定事实并责令限期支付。 -/
def mayActOnComplainantMaterials (wageArrearsInvestigation refused overdueWithoutProof :
    Bool) : Bool :=
  wageArrearsInvestigation && (refused || overdueWithoutProof)

theorem noAuthorityWithoutEvidenceTrigger (investigation : Bool) :
    mayActOnComplainantMaterials investigation false false = false := by
  simp [mayActOnComplainantMaterials]

example : mayActOnComplainantMaterials true true false = true := by decide
example : mayActOnComplainantMaterials false false true = false := by decide

/- 原文
第三十一条　当事人对人力资源社会保障主管部门作出的行政处罚决定及责令支付劳动者工资报酬、经济补偿金、赔偿金等行政处理决定，在法定期限内不申请行政复议、也不提起行政诉讼、又不履行决定的，人力资源社会保障主管部门可以申请人民法院强制执行。
-/

/- 申请人民法院强制执行。对所列行政决定，法定期限届满时，当事人没有申请行政复议、没有提起行政诉讼且没有履行决定的，主管部门可向法院申请强制执行。 -/
def mayApplyForCourtEnforcement
    (coveredDecision deadlineExpired reviewFiled suitFiled complied : Bool) : Bool :=
  coveredDecision && deadlineExpired && !reviewFiled && !suitFiled && !complied

theorem timelySuitBarsApplication (covered expired review complied : Bool) :
    mayApplyForCourtEnforcement covered expired review true complied = false := by
  simp [mayApplyForCourtEnforcement]

example : mayApplyForCourtEnforcement true true false false false = true := by decide
example : mayApplyForCourtEnforcement true false false false false = false := by decide

end LocalLaw.«浙江省».«本级».«浙江省劳动保障监察条例»
