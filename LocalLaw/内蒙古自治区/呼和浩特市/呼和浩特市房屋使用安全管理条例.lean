import Std

/- 《呼和浩特市房屋使用安全管理条例》
呼和浩特市人民代表大会常务委员会 · 索引公布日 2018-11-08，施行日 2019-01-01
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e99e77004740
-/

namespace LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市房屋使用安全管理条例»

/- 原文
第八条　房屋所有权人是房屋使用安全责任人。房屋属于国家所有的，管理单位是房屋使用安全责任人。房屋所有权人下落不明或者权属不清的，房屋实际使用人或者管理人应当承担房屋安全责任。房屋所有权人与实际使用人、管理人不一致的，房屋所有权人不得以与实际使用人、管理人之间的约定为由拒绝承担房屋使用安全责任。
-/

/- 所有权人下落不明或权属不清时的房屋安全责任。两个事由任一成立即可触发实际使用人或者管理人承担责任 -/
def fallbackResponsibility (ownerMissing titleUnclear : Bool) : Bool :=
  ownerMissing || titleUnclear

theorem uncertainTitleTriggersFallback (ownerMissing : Bool) :
    fallbackResponsibility ownerMissing true = true := by
  cases ownerMissing <;> rfl

example : fallbackResponsibility true false = true := by decide
example : fallbackResponsibility false false = false := by decide

/- 原文
第三十条　市、旗县区人民政府应当设立统筹资金，对特殊困难群体房屋安全鉴定、危险房屋治理及临时安置等活动进行适当补助。
-/

/- 统筹资金所列三类活动的补助条件。特殊困难群体与所列活动类别共同限定本模型中的补助范围 -/
inductive HousingActivity
  | appraisal | remediation | temporaryResettlement | other

def withinListedSubsidyScope (specialHardship : Bool) (activity : HousingActivity) : Bool :=
  specialHardship && match activity with
  | .appraisal | .remediation | .temporaryResettlement => true
  | .other => false

theorem listedActivitiesRequireSpecialHardship (activity : HousingActivity) :
    withinListedSubsidyScope false activity = false := by
  rfl

example : withinListedSubsidyScope true .temporaryResettlement = true := by decide
example : withinListedSubsidyScope false .remediation = false := by decide
example : withinListedSubsidyScope true .other = false := by decide

end LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市房屋使用安全管理条例»
