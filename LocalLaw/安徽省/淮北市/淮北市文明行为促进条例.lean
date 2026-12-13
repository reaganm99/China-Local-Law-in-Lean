import Std

/- 《淮北市文明行为促进条例》
淮北市人民代表大会常务委员会 · 索引公布日 2026-08-13，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a085012e84107d
-/

namespace LocalLaw.«安徽省».«淮北市».«淮北市文明行为促进条例»

/- 原文
第十四条　获得市级以上道德模范、身边好人、优秀志愿者等荣誉称号，或者文明行为按照规定受到表彰的，记入个人档案或者个人信用记录，并纳入市公共信用信息共享服务平台，但受表彰人员自愿放弃的除外。
鼓励单位在招聘时，同等条件下优先录用、聘用市级以上道德模范、身边好人、优秀志愿者等先进人物。
-/

/- 第一款的荣誉记载。符合荣誉或表彰条件且未自愿放弃的，应纳入共享平台，并记入个人档案或者个人信用记录。 -/
def honorRecordSatisfied
    (qualifyingTitle prescribedCommendation waived archived creditRecorded platform : Bool) : Bool :=
  (!(qualifyingTitle || prescribedCommendation) || waived) ||
    ((archived || creditRecorded) && platform)

theorem platform_alone_does_not_satisfy_honor_record
    (title commendation : Bool) (h : (title || commendation) = true) :
    honorRecordSatisfied title commendation false false false true = false := by
  simp [honorRecordSatisfied, h]

example : honorRecordSatisfied true false false false true true = true := by decide
example : honorRecordSatisfied false true false true false false = false := by decide
example : honorRecordSatisfied true false true false false false = true := by decide

end LocalLaw.«安徽省».«淮北市».«淮北市文明行为促进条例»
