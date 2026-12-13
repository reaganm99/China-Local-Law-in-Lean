import Std

/- 《内蒙古大兴安岭汗马国家级自然保护区条例》
呼伦贝尔市人民代表大会常务委员会 · 索引公布日 2018-10-29，施行日 2019-01-01
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e9a782d34883
-/

namespace LocalLaw.«内蒙古自治区».«呼伦贝尔市».«内蒙古大兴安岭汗马国家级自然保护区条例»

/- 原文
第十三条　进入保护区内从事相关活动的单位和个人，应当事先向保护区管理机构提交申请，经批准由保护区管理机构发放入区证件，凭入区证件进入保护区。
-/

/- 进入保护区从事相关活动的入区手续。事先向管理机构申请、获准、由管理机构发证并凭该证入区 -/
def entryProcedure (priorApplication approved issuedByAuthority entersWithCredential : Bool) : Bool :=
  priorApplication && approved && issuedByAuthority && entersWithCredential

theorem approvalAndIssueDoNotReplaceCredential (priorApplication : Bool) :
    entryProcedure priorApplication true true false = false := by
  simp [entryProcedure]

example : entryProcedure true true true true = true := by decide
example : entryProcedure true true true false = false := by decide

/- 原文
第十五条　除法律、法规另有规定以外，保护区内禁止从事下列活动：
（一）砍伐、放牧、狩猎、捕捞、放生、采药、开垦、烧荒、葬坟、开矿、采石、挖沙、取土、打拉烧柴、采集林副产品等活动；
（二）在保护区的核心区和缓冲区内建设生产设施，在实验区内建设污染环境、破坏资源或者景观的生产设施；
（三）擅自移动、破坏保护区界标、标牌及其他设施、设备；
（四）法律、法规禁止的其他行为。
-/

/- 第二项生产设施建设禁令。法律法规另有规定时适用例外；核心区、缓冲区禁止建设生产设施，实验区以污染环境、破坏资源或景观之一为触发条件 -/
inductive ReserveZone where
  | core
  | buffer
  | experimental

def productionFacilityProhibited (zone : ReserveZone)
    (legalException construction pollution resourceDamage landscapeDamage : Bool) : Bool :=
  !legalException && construction &&
    match zone with
    | .core | .buffer => true
    | .experimental => pollution || resourceDamage || landscapeDamage

theorem experimentalResourceDamageProhibited (pollution landscapeDamage : Bool) :
    productionFacilityProhibited .experimental false true pollution true landscapeDamage = true := by
  simp [productionFacilityProhibited]

example : productionFacilityProhibited .experimental false true false true false = true := by decide
example : productionFacilityProhibited .experimental false true false false false = false := by decide
example : productionFacilityProhibited .experimental true true false true false = false := by decide

end LocalLaw.«内蒙古自治区».«呼伦贝尔市».«内蒙古大兴安岭汗马国家级自然保护区条例»


/- 《内蒙古大兴安岭汗马国家级自然保护区条例》
呼伦贝尔市人民代表大会常务委员会 · 索引公布日 2018-10-29，施行日 2019-01-01
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e9a782d34883
-/

namespace LocalLaw.«内蒙古自治区».«呼伦贝尔市».«内蒙古大兴安岭汗马国家级自然保护区条例».Extra2

/- 原文
第二条　保护区位于内蒙古自治区根河市境内,属于大型森林生态系统类型自然保护区。保护区面积、界线以国务院批准的面积、界线为准。
-/

/- 保护区面积与界线。面积与界线均以国务院批准为准 -/
def approvedExtent (areaMatches boundaryMatches : Bool) : Bool :=
  areaMatches && boundaryMatches

theorem approvedExtent_requires_both (areaMatches boundaryMatches : Bool) :
    approvedExtent areaMatches boundaryMatches = true ↔
      areaMatches = true ∧ boundaryMatches = true := by
  cases areaMatches <;> cases boundaryMatches <;> decide

example : approvedExtent true true = true := by decide
example : approvedExtent true false = false := by decide

end LocalLaw.«内蒙古自治区».«呼伦贝尔市».«内蒙古大兴安岭汗马国家级自然保护区条例».Extra2
