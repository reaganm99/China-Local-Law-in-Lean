import Std

/- 《江苏省人民代表大会常务委员会联系省人民代表大会代表办法》
江苏省人民代表大会常务委员会 · 索引公布日 2006-01-12
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128349cd574a7
-/

namespace LocalLaw.«江苏省».«本级».«江苏省人民代表大会常务委员会联系省人民代表大会代表办法»

/- 原文
第五条　省人大常委会建立常委会组成人员联系代表制度。省人大常委会组成人员每人至少与两名在基层工作的省人大代表保持经常联系。
省人大常委会组成人员到基层进行调研、视察、执法检查时，通过个别走访、召开座谈会等方式联系当地的省人大代表，听取意见。
-/

/- 组成人员联系基层代表。省人大常委会每名组成人员至少与两名在基层工作的省人大代表保持经常联系。 -/
def enoughRegularGrassrootsContacts (distinctEligibleRepresentatives : Nat) : Bool :=
  decide (2 ≤ distinctEligibleRepresentatives)

theorem oneRegularGrassrootsContactInsufficient :
    enoughRegularGrassrootsContacts 1 = false := by decide

example : enoughRegularGrassrootsContacts 2 = true := by decide
example : enoughRegularGrassrootsContacts 0 = false := by decide

/- 原文
第十九条　省人大常委会为省人大代表在闭会期间的代表活动提供必要的活动经费。省人大代表依法参加各项代表活动，执行代表职务，其所在单位应当给予时间保障，按照正常出勤对待，享受所在单位的工资、奖金和其他福利待遇。
-/

/- 闭会期间经费和代表所在单位保障。闭会期间的代表活动由省人大常委会提供必要活动经费。代表依法执行代表职务时，所在单位应给予时间保障、按正常出勤对待并保障工资、奖金及其他福利。 -/
def representativeActivityDutiesMet
    (recessActivity necessaryFunds lawfulDuty timeProvided normalAttendance
      salaryProvided bonusProvided otherBenefitsProvided : Bool) : Bool :=
  (!recessActivity || necessaryFunds) &&
    (!lawfulDuty ||
      (timeProvided && normalAttendance && salaryProvided && bonusProvided &&
        otherBenefitsProvided))

theorem bonusStillRequiredWithTimeAndAttendance :
    representativeActivityDutiesMet true true true true true true false true = false := by decide

example : representativeActivityDutiesMet true true true true true true true true = true := by decide
example : representativeActivityDutiesMet true false true true true true true true = false := by decide

end LocalLaw.«江苏省».«本级».«江苏省人民代表大会常务委员会联系省人民代表大会代表办法»
