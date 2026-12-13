import Std

/- 《哈尔滨市文明行为促进条例》
哈尔滨市人民代表大会常务委员会 · 索引公布日 2019-12-24，施行日 2020-03-01
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01736f0d997d0189
-/

namespace LocalLaw.«黑龙江省».«哈尔滨市».«哈尔滨市文明行为促进条例»

/- 原文
第十七条　鼓励公民无偿献血、依法捐献造血干细胞或者人体器官（组织）、遗体。
无偿献血者及其配偶、直系亲属临床用血依法享有优惠待遇。
-/

/- 临床用血优惠待遇的人员范围。无偿献血者本人及其配偶、直系亲属属于依法享有临床用血优惠待遇的人员范围 -/
inductive RelationToDonor where
  | self | spouse | directRelative | other
  deriving DecidableEq

def inClinicalBloodPreferenceGroup (donorGaveUnpaid : Bool)
    (relation : RelationToDonor) : Bool :=
  donorGaveUnpaid && (relation != .other)

theorem unpaidDonorsSpouseCoveredAndOtherExcluded :
    inClinicalBloodPreferenceGroup true .spouse = true ∧
      inClinicalBloodPreferenceGroup true .other = false := by decide

example : inClinicalBloodPreferenceGroup true .directRelative = true := by decide
example : inClinicalBloodPreferenceGroup false .self = false := by decide

end LocalLaw.«黑龙江省».«哈尔滨市».«哈尔滨市文明行为促进条例»
