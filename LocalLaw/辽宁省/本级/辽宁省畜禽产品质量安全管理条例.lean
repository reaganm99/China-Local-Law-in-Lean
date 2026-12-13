import Std

/- 《辽宁省畜禽产品质量安全管理条例》
辽宁省人民代表大会常务委员会 · 索引公布日 2013-11-29
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2a97d219d
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省畜禽产品质量安全管理条例»

/- 原文
第三十三条　违反本条例规定，有下列情形之一的，由畜牧兽医主管部门责令限期改正；逾期拒不改正的，处1000元罚款：
（一）养殖小区、养殖专业户未按照规定建立或者保存兽药、饲料和饲料添加剂等使用情况记录的；
（二）畜禽收购单位、个人未按照规定建立或者保存收购记录的；
（三）从事畜禽产品运输单位、个人未按照规定建立或者保存流向记录的。
-/

/- 第二项及第三项记录管理处罚。收购记录或运输流向记录的违规先责令限期改正；逾期拒不改正才处一千元罚款 -/
def orderRecordCorrection (purchaseRecordBreach transportRecordBreach : Bool) : Bool :=
  purchaseRecordBreach || transportRecordBreach

def recordFine (purchaseRecordBreach transportRecordBreach refusalAfterDeadline : Bool) : Nat :=
  if orderRecordCorrection purchaseRecordBreach transportRecordBreach && refusalAfterDeadline
  then 1000
  else 0

theorem recordFineRequiresRefusalAfterDeadline (purchase transport : Bool) :
    recordFine purchase transport false = 0 := by
  simp [recordFine]

example : recordFine false true true = 1000 := by decide
example : recordFine false false true = 0 := by decide

/- 原文
第四十二条　违反本条例规定，被吊销许可证的单位，其法定代表人或者直接负责人自处罚决定作出之日起5年内不得从事畜禽产品生产经营管理活动。
-/

/- 吊销许可证后生产经营管理活动的限制。因违反本条例而被吊销许可证的单位，其法定代表人或者直接负责人在处罚决定日起五年内受限；以已届满周年数表示经过时间 -/
def managementRestricted
    (licenceRevokedForViolation legalRepresentative directlyResponsible : Bool)
    (completedYearsSinceDecision : Nat) : Bool :=
  licenceRevokedForViolation && (legalRepresentative || directlyResponsible) &&
    decide (completedYearsSinceDecision < 5)

theorem managementRestrictionEndsAfterFiveYears (revoked representative responsible : Bool)
    (years : Nat) (elapsed : 5 ≤ years) :
    managementRestricted revoked representative responsible years = false := by
  simp [managementRestricted, Nat.not_lt.mpr elapsed]

example : managementRestricted true false true 4 = true := by decide
example : managementRestricted true false true 5 = false := by decide

end LocalLaw.«辽宁省».«本级».«辽宁省畜禽产品质量安全管理条例»
