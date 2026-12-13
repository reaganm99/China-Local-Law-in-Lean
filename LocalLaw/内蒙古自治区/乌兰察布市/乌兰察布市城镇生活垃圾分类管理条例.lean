import Std

/- 《乌兰察布市城镇生活垃圾分类管理条例》
乌兰察布市人民代表大会常务委员会 · 索引公布日 2026-08-06，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0571670a846ec
-/

namespace LocalLaw.«内蒙古自治区».«乌兰察布市».«乌兰察布市城镇生活垃圾分类管理条例»

/- 原文
第十九条　旗县所在地镇人民政府、街道办事处根据需要可以通过招募志愿者或者向第三方购买服务等方式，设立生活垃圾分类督导员，宣传生活垃圾分类知识，指导、督促居民开展生活垃圾分类投放。
-/

/- 生活垃圾分类督导员的设立。在有需要时，旗县所在地镇人民政府或街道办事处可以通过招募志愿者或向第三方购买服务设立督导员 -/
def listedAppointmentRoute (countySeatTown street needs volunteers purchasedService : Bool) : Bool :=
  (countySeatTown || street) && needs && (volunteers || purchasedService)

theorem streetPurchaseMayAppoint :
    listedAppointmentRoute false true true false true = true := by decide

example : listedAppointmentRoute true false true true false = true := by decide
example : listedAppointmentRoute false true false true true = false := by decide

/- 原文
第三十条　违反本条例规定的行为，《中华人民共和国生态环境法典》、《内蒙古自治区城乡生活垃圾管理条例》等有关法律、法规已经作出具体处罚规定的，从其规定。
-/

/- 已有具体处罚规定时的适用。违反本条例且有关法律法规已作出具体处罚规定时，从该具体规定 -/
def deferToExistingPenalty (localViolation concretePenaltyInOtherLaw : Bool) : Bool :=
  localViolation && concretePenaltyInOtherLaw

theorem concretePenaltyRequiresViolation (concretePenalty : Bool) :
    deferToExistingPenalty false concretePenalty = false := rfl

example : deferToExistingPenalty true true = true := by decide
example : deferToExistingPenalty true false = false := by decide

end LocalLaw.«内蒙古自治区».«乌兰察布市».«乌兰察布市城镇生活垃圾分类管理条例»
