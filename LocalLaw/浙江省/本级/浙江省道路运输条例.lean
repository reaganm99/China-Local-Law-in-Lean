import Std

/- 《浙江省道路运输条例》
浙江省人民代表大会常务委员会 · 索引公布日 2022-07-29，施行日 2022-10-01
https://flk.npc.gov.cn/detail?id=ff8081818225750b01826831bad744f2
-/

namespace LocalLaw.«浙江省».«本级».«浙江省道路运输条例»

/- 原文
第五十四条　机动车驾驶员培训教练员应当符合国家和省规定的条件，按照统一的教学大纲规范教学，并遵守下列规定：
（一）如实填写教学日志以及培训记录；
（二）不得索要学员财物；
（三）不得酒后教学；
（四）不得将教练车辆交给与教学无关的人员驾驶；
（五）不得同时使用两辆以上教练车从事驾驶培训；
（六）不得使用非教练车辆从事驾驶培训；
（七）在操作教学期间不得离岗。
-/

/- 第五项同时使用教练车的数量限制。驾驶培训教练员同时使用两辆以上教练车从事驾驶培训，即触及本项禁止 -/
def simultaneousTrainingProhibited (training : Bool) (cars : Nat) : Bool :=
  training && decide (2 ≤ cars)

theorem oneCarBelowThreshold (training : Bool) :
    simultaneousTrainingProhibited training 1 = false := by
  cases training <;> decide

example : simultaneousTrainingProhibited true 2 = true := by decide
example : simultaneousTrainingProhibited false 2 = false := by decide

/- 原文
第六十一条　道路运输和道路运输相关业务经营者应当在经营许可证、车辆营运证期限届满前提出延续申请；期限届满未提出延续申请，经公告后仍不提出延续申请的，由原许可机关注销经营许可证、车辆营运证。
-/

/- 逾期未延续的注销条件。原许可机关注销须同时具备届满时未申请、已经公告、公告后仍未申请 -/
def cancellationRequired (expiredWithoutRequest announced stillWithoutRequest : Bool) : Bool :=
  expiredWithoutRequest && announced && stillWithoutRequest

theorem noCancellationWithoutAnnouncement (expiredWithoutRequest stillWithoutRequest : Bool) :
    cancellationRequired expiredWithoutRequest false stillWithoutRequest = false := by
  cases expiredWithoutRequest <;> rfl

example : cancellationRequired true true true = true := by decide
example : cancellationRequired true true false = false := by decide

end LocalLaw.«浙江省».«本级».«浙江省道路运输条例»
