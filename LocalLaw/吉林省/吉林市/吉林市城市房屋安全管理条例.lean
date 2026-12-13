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


/- 《吉林市城市房屋安全管理条例》
吉林市人民代表大会常务委员会 · 索引公布日 2009-12-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282982256c5b
-/

namespace LocalLaw.«吉林省».«吉林市».«吉林市城市房屋安全管理条例».Extra12

/- 原文
第十二条　房屋所有权人履行房屋的安全检查、维修、养护责任。
共有的房屋，其所有权共有人履行房屋的安全检查、维修、养护责任。
异产毗连的房屋，异产毗连部位的所有权共有人履行房屋的安全检查、维修、养护责任。
房屋所有权不清或者房屋所有权人下落不明的，房屋使用人履行房屋的安全检查、维修、养护责任。
城市拆迁范围内的房屋在房屋拆迁协议签订之日起至拆迁工作完毕期间由房屋拆迁人履行房屋安全责任。
-/

/- 全文。业主、共有部位共有人、产权不清或业主失联时的使用人，以及协议生效后至完工期间的拆迁人分别承担责任。 -/
inductive HouseDutyHolder12 where
  | owner | coowner | user | demolisher
def houseDuty12 (holder : HouseDutyHolder12)
    (jointOrAdjoining unclearOwnership ownerMissing demolitionArea agreementSigned demolitionFinished : Bool) : Bool :=
  if demolitionArea && agreementSigned && !demolitionFinished then
    match holder with | .demolisher => true | _ => false
  else
    match holder with
    | .owner => !jointOrAdjoining && !(unclearOwnership || ownerMissing)
    | .coowner => jointOrAdjoining && !(unclearOwnership || ownerMissing)
    | .user => unclearOwnership || ownerMissing
    | .demolisher => false
theorem demolisherDutyDuringTransition12 : houseDuty12 .demolisher false false false true true false = true := rfl
example : houseDuty12 .user false false true false false false = true := rfl
example : houseDuty12 .demolisher false false false true true true = false := rfl

end LocalLaw.«吉林省».«吉林市».«吉林市城市房屋安全管理条例».Extra12
