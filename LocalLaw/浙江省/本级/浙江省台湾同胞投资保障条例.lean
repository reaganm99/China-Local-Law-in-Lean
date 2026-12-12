import Std

/- 《浙江省台湾同胞投资保障条例》
浙江省人民代表大会常务委员会 · 索引公布日 2021-03-26，施行日 2021-03-26
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d9abfa3a1f7e
-/

namespace LocalLaw.«浙江省».«本级».«浙江省台湾同胞投资保障条例»

/- 原文
第十二条　台湾同胞投资企业或者个体工商户的产品和服务，可以按照国家和省有关规定进入本省的政府采购市场,任何单位和个人不得阻挠和限制。
台湾同胞投资企业或者个体工商户生产的合格产品出口、销售，与本省其他企业或者个体工商户享受同等待遇和服务。
-/

/- 第二款合格产品出口和销售同等待遇。台湾同胞投资企业或者个体工商户生产的合格产品出口和销售时，与本省其他企业或者个体工商户享受同等待遇和服务。 -/
def equalProductTreatment (investmentEnterprise individualBusiness qualified isExport sale : Bool) : Bool :=
  (investmentEnterprise || individualBusiness) && qualified && (isExport || sale)

theorem qualified_enterprise_export_gets_equal_treatment
    (individualBusiness sale : Bool) :
    equalProductTreatment true individualBusiness true true sale = true := by
  simp [equalProductTreatment]

example : equalProductTreatment false true true false true = true := by decide
example : equalProductTreatment false true false false true = false := by decide
example : equalProductTreatment true false true false false = false := by decide

/- 原文
第十九条　台湾同胞投资者和随行家属，以及在本省合法就业的台湾同胞和随行家属，在购买或者租赁住房、住宿、医疗、旅游、交通、通讯等方面，按照规定享受所在地居民同等待遇。
台湾同胞投资者在本省共同居住的子女，以及在本省合法就业的台湾同胞在本省共同居住的子女，可以按照有关规定进入所在地幼儿园、中小学（含中等职业技术学校）就读，与所在地学生享有同等待遇。
-/

/- 第二款子女入学同等待遇的人员条件。子女须与台湾同胞投资者或在本省合法就业的台湾同胞在本省共同居住。入学依有关规定办理。 -/
def childEnrollmentPersonnelConditions (investor lawfulLocalEmployment sharedLocalResidence : Bool) : Bool :=
  (investor || lawfulLocalEmployment) && sharedLocalResidence

theorem child_requires_shared_residence (investor lawfulLocalEmployment : Bool) :
    childEnrollmentPersonnelConditions investor lawfulLocalEmployment false = false := by
  simp [childEnrollmentPersonnelConditions]

example : childEnrollmentPersonnelConditions false true true = true := by decide
example : childEnrollmentPersonnelConditions true false false = false := by decide
example : childEnrollmentPersonnelConditions false false true = false := by decide

end LocalLaw.«浙江省».«本级».«浙江省台湾同胞投资保障条例»
