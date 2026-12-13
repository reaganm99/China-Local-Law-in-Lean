import Std

/- 《辽宁省精神卫生条例》
辽宁省人民代表大会常务委员会 · 索引公布日 2022-05-31，施行日 2022-10-01
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a45217cb406d
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省精神卫生条例»

/- 原文
第八条　省、市、县民政部门应当按照国家有关规定，对特困供养人员和最低生活保障家庭成员、最低生活保障边缘家庭成员等属于社会救助范围的精神障碍患者实施救助：
（一）制定精神障碍患者社会救助标准和具体措施；
（二）设立临时救助资金，与医疗机构建立精神障碍患者评估救助机制；
（三）在精神障碍患者住院期间，经患者本人或者其监护人同意，将社会救助资金直接转移到所在医疗机构用于支付伙食费用。
-/

/- 民政救助资金的住院伙食费直接划转。对纳入救助范围的患者，在住院期间有本人或监护人同意时直接划转伙食费资金。 -/
def directMealSupportTransfer
    (eligible inpatient personalConsent guardianConsent : Bool) : Bool :=
  eligible && inpatient && (personalConsent || guardianConsent)

theorem meal_support_requires_consent (eligible inpatient : Bool) :
    directMealSupportTransfer eligible inpatient false false = false := by
  simp [directMealSupportTransfer]

example : directMealSupportTransfer true true false true = true := by decide
example : directMealSupportTransfer true false true true = false := by decide

/- 原文
第十九条　有关行政部门应当将精神卫生医疗机构、心理咨询机构违反法律、行政法规和本条例规定行为相关信息纳入公共信用信息平台；精神卫生医疗机构、心理咨询机构违法行为情节严重的，依法实施信用联合惩戒。
-/

/- 违法信息归集与信用联合惩戒。适用机构的违法信息纳入公共信用信息平台，情节严重时依法信用联合惩戒。 -/
def institutionalCreditMeasures
    (covered violatesLaw violatesAdminRegulation violatesOrdinance serious : Bool) :
    Bool × Bool :=
  let record := covered && (violatesLaw || violatesAdminRegulation || violatesOrdinance)
  (record, record && serious)

theorem ordinary_violation_recording
    (violatesLaw violatesAdminRegulation violatesOrdinance : Bool)
    (h : (violatesLaw || violatesAdminRegulation || violatesOrdinance) = true) :
    institutionalCreditMeasures true violatesLaw violatesAdminRegulation
      violatesOrdinance false = (true, false) := by
  simp [institutionalCreditMeasures, h]

example : institutionalCreditMeasures true false true false true = (true, true) := by decide
example : institutionalCreditMeasures true false false false true = (false, false) := by decide

end LocalLaw.«辽宁省».«本级».«辽宁省精神卫生条例»
