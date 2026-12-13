import Std

/- 《呼和浩特市人民代表大会常务委员会工作条例》
呼和浩特市人民代表大会常务委员会 · 索引公布日 2022-10-09，施行日 2022-10-09
https://flk.npc.gov.cn/detail?id=ff808181844232f701854248df5f0f94
-/

namespace LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市人民代表大会常务委员会工作条例»

/- 原文
第十三条　常务委员会主任因为健康情况不能工作或者缺位的时候，由常务委员会在副主任中推选一人代理主任的职务，直到主任恢复健康或者市人民代表大会选出新的主任为止。
-/

/- 代理主任的起始条件。健康原因不能工作或缺位时，由常委会在副主任中推选一人代理 -/
def actingChairStart (unableForHealth vacant committeeSelected deputy : Bool) : Bool :=
  (unableForHealth || vacant) && committeeSelected && deputy

theorem vacancyRequiresSelectedDeputy (vacant committeeSelected deputy : Bool) :
    actingChairStart false vacant committeeSelected deputy =
      (vacant && committeeSelected && deputy) := rfl

example : actingChairStart false true true true = true := rfl
example : actingChairStart false true true false = false := rfl
example : actingChairStart false false true true = false := rfl
example : actingChairStart true false true true = true := rfl

/- 原文
第十四条　在市人民代表大会闭会期间，决定副市长的个别任免；市长、市监察委员会主任、市中级人民法院院长、市人民检察院检察长因故不能担任职务的时候，根据主任会议的提名，从市人民政府、市监察委员会、市中级人民法院、市人民检察院副职领导人员中决定代理的人选；决定代理检察长，须报自治区人民检察院和自治区人民代表大会常务委员会备案。
-/

/- 决定代理检察长与备案。闭会期间因故不能任职，根据主任会议提名从副职领导人员中决定代理检察长，并报自治区检察院和人大常委会备案 -/
def meetsActingChiefProsecutorRequirements
    (recess incumbentUnable nominated deputy regionalProcuratorate regionalStandingCommittee : Bool) : Bool :=
  recess && incumbentUnable && nominated && deputy && regionalProcuratorate && regionalStandingCommittee

theorem actingChiefProsecutorRequiresBothFilings
    (regionalProcuratorate regionalStandingCommittee : Bool) :
    meetsActingChiefProsecutorRequirements true true true true
      regionalProcuratorate regionalStandingCommittee =
      (regionalProcuratorate && regionalStandingCommittee) := rfl

example : meetsActingChiefProsecutorRequirements true true true true true true = true := rfl
example : meetsActingChiefProsecutorRequirements true true true true true false = false := rfl
example : meetsActingChiefProsecutorRequirements true true true true false true = false := rfl

end LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市人民代表大会常务委员会工作条例»
