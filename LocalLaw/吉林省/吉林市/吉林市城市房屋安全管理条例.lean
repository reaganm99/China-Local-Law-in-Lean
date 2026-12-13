import Std

/- 《吉林市城市房屋安全管理条例》
吉林市人民代表大会常务委员会 · 索引公布日 2009-12-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282982256c5b
-/

namespace LocalLaw.«吉林省».«吉林市».«吉林市城市房屋安全管理条例»

/- 原文
第十八条　房屋所有权有争议、已列入拆迁范围、经鉴定为危险房屋或者存在安全隐患的，县（市）区房屋安全行政主管部门不得受理房屋结构拆改申请。
-/

/- 县（市）区主管部门受理房屋结构拆改申请的排除情形。存在权属争议、列入拆迁范围、鉴定为危房或存在隐患时，不得受理。 -/
def acceptanceBarred (ownershipDisputed slatedForDemolition assessedDangerous hasHazard : Bool) : Bool :=
  ownershipDisputed || slatedForDemolition || assessedDangerous || hasHazard

theorem hazard_bars_acceptance : acceptanceBarred false false false true = true := rfl

example : acceptanceBarred false true false false = true := rfl
example : acceptanceBarred false false false false = false := rfl

/- 原文
第二十五条　教育、卫生、体育、文化、交通、商贸服务、洗浴、室内公共游泳场馆等公共场所房屋拆改的，达到房屋拆改竣工验收报告确定的可以继续正常使用年限后，进行房屋安全鉴定。
超过设计使用年限的公共场所，每年进行一次房屋安全鉴定。
-/

/- 公共场所房屋拆改后的鉴定和超过设计使用年限后的年度鉴定。拆改后达到验收报告确定年限时应鉴定，超过设计使用年限的公共场所每年鉴定一次。 -/
def assessmentDuties (publicVenue altered reportTermReached designLifeExceeded : Bool) : Bool × Bool :=
  (publicVenue && altered && reportTermReached, publicVenue && designLifeExceeded)

theorem annual_regardless_of_alteration (altered reached : Bool) :
    (assessmentDuties true altered reached true).2 = true := rfl

example : assessmentDuties true true true true = (true, true) := rfl
example : assessmentDuties true true false false = (false, false) := rfl

end LocalLaw.«吉林省».«吉林市».«吉林市城市房屋安全管理条例»
