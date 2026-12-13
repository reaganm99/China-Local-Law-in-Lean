import Std

/- 《鄂尔多斯市居民住宅区消防安全管理条例》
鄂尔多斯市人民代表大会常务委员会 · 索引公布日 2025-08-11，施行日 2025-10-01
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf5d49474dfa
-/

namespace LocalLaw.«内蒙古自治区».«鄂尔多斯市».«鄂尔多斯市居民住宅区消防安全管理条例»

/- 原文
第五条　市、旗区人民政府应急管理部门对本行政区域内的居民住宅区消防安全工作实施监督管理，并由本级人民政府消防救援机构负责实施。
公安、住房和城乡建设、自然资源、教育体育、市场监督管理、城市综合执法、民政等部门应当按照管行业必须管安全、管业务必须管安全、管生产经营必须管安全的要求，依据各自职责做好居民住宅区消防安全管理工作。
-/

/- 市、旗区居民住宅区消防安全行政监督。本行政区域由本级应急管理部门实施监督管理，由本级消防救援机构负责实施。 -/
def administrativeRoles (withinJurisdiction : Bool) : Option (String × String) :=
  if withinJurisdiction then some ("应急管理部门", "本级消防救援机构")
  else none

theorem jurisdictionRequired (withinJurisdiction : Bool) :
    administrativeRoles withinJurisdiction = none ↔ withinJurisdiction = false := by
  cases withinJurisdiction <;> simp [administrativeRoles]

example : administrativeRoles true = some ("应急管理部门", "本级消防救援机构") := rfl
example : administrativeRoles false = none := rfl

/- 原文
第十六条　业主大会、业主委员会应当履行下列消防安全职责：
（一）引导、督促业主、物业使用人履行消防安全义务；
（二）监督物业服务人履行消防安全职责；
（三）配合嘎查、村（居）民委员会开展消防安全工作；
（四）依法使用业主共有部分的经营收益、申请专项维修资金以及筹集维修资金，用于共用消防设施、器材的维修、更新和改造；
（五）法律、法规规定的其他消防安全职责。
-/

/- 业主大会、业主委员会的资金管理职责。依法使用共有部分经营收益、申请专项维修资金以及筹集维修资金，资金用途限于本项所列的共用设施器材维修、更新或改造。 -/
inductive FundingPurpose where
  | repair | renewal | renovation | other
  deriving DecidableEq

def specifiedFundingPurpose (common : Bool) (purpose : FundingPurpose) : Bool :=
  common && (decide (purpose = .repair) || decide (purpose = .renewal) ||
    decide (purpose = .renovation))

theorem commonFacilitiesRequired (purpose : FundingPurpose) :
    specifiedFundingPurpose false purpose = false := rfl

example : specifiedFundingPurpose true .renewal = true := rfl
example : specifiedFundingPurpose true .other = false := rfl

end LocalLaw.«内蒙古自治区».«鄂尔多斯市».«鄂尔多斯市居民住宅区消防安全管理条例»
