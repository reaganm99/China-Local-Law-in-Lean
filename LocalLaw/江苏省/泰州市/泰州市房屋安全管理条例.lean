import Std

/- 《泰州市房屋安全管理条例》
泰州市人民代表大会常务委员会 · 索引公布日 2016-10-11
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce81320e79
-/

namespace LocalLaw.«江苏省».«泰州市».«泰州市房屋安全管理条例»

/- 原文
第十四条　房屋所有权人、使用人对非住宅房屋装饰装修，实施本条例第十二条第一款所列行为的，应当在装饰装修工程开工前，依照本条例第十二条第二款规定办理相关手续后，向房屋所在地县级市（区）住房和城乡建设部门办理房屋安全备案登记。
-/

/- 房屋所有权人、使用人的非住宅房屋装饰装修。进行第十二条第一款所列行为的，须在工程开工前，按该条第二款办妥相关手续后办理房屋安全备案登记。 -/
def renovationFilingComplies (nonResidential listedWork proceduresBeforeFiling filingBeforeWork : Bool) :
    Bool :=
  !(nonResidential && listedWork) || (proceduresBeforeFiling && filingBeforeWork)

theorem nonResidentialFilingSequence (proceduresBeforeFiling filingBeforeWork : Bool)
    (h : renovationFilingComplies true true proceduresBeforeFiling filingBeforeWork = true) :
    proceduresBeforeFiling = true ∧ filingBeforeWork = true := by
  cases proceduresBeforeFiling <;> cases filingBeforeWork <;> simp_all [renovationFilingComplies]

example : renovationFilingComplies true true true true = true := rfl
example : renovationFilingComplies true true true false = false := rfl

/- 原文
第二十七条　房屋安全责任人拒绝或者怠于治理危险房屋，危及公共安全的，房屋所在地县级市（区）人民政府应当组织相关部门采取必要的应急排险措施，相关费用由房屋安全责任人承担。
特殊困难家庭无力治理危险房屋的，经申请后，市、县级市（区）人民政府可以对危险房屋进行置换，或者纳入公共租赁住房保障范围。
-/

/- 特殊困难家庭无力治理危险房屋。特殊困难家庭无力治理危险房屋并提出申请的，市、县级市（区）人民政府可以置换危险房屋，或者将其纳入公共租赁住房保障范围。 -/
def housingAssistanceMayBeConsidered (specialHardship unableToRemedy applied : Bool) : Bool :=
  specialHardship && unableToRemedy && applied

theorem housingAssistanceRequiresApplication (specialHardship unableToRemedy applied : Bool)
    (h : housingAssistanceMayBeConsidered specialHardship unableToRemedy applied = true) :
    applied = true := by
  cases specialHardship <;> cases unableToRemedy <;> cases applied <;>
    simp_all [housingAssistanceMayBeConsidered]

example : housingAssistanceMayBeConsidered true true true = true := rfl
example : housingAssistanceMayBeConsidered true true false = false := rfl

end LocalLaw.«江苏省».«泰州市».«泰州市房屋安全管理条例»
