import Std

/- 《丽水市烟花爆竹经营燃放管理规定》
丽水市人民代表大会常务委员会 · 索引公布日 2026-10-19，施行日 2026-10-19
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215bc00a9260e
-/

namespace LocalLaw.«浙江省».«丽水市».«丽水市烟花爆竹经营燃放管理规定»

/- 原文
第六条　村（居）民委员会、业主委员会和物业服务企业应当协助相关部门做好烟花爆竹经营、燃放管理工作。鼓励村民会议、居民会议和业主大会就禁止燃放烟花爆竹的内容依法制定公约。
报刊、电视、广播、网络等媒体应当开展依法经营、燃放烟花爆竹的宣传。
-/

/- 第一款首句协助义务。村（居）民委员会、业主委员会和物业服务企业应协助相关部门开展经营和燃放管理。 -/
inductive ManagementParticipant where
  | villageCommittee | residentsCommittee | ownersCommittee | propertyProvider | other

def mustAssistManagement : ManagementParticipant → Bool
  | .villageCommittee | .residentsCommittee | .ownersCommittee | .propertyProvider => true
  | .other => false

theorem ownersCommitteeAndPropertyProviderMustAssist :
    mustAssistManagement .ownersCommittee = true ∧
    mustAssistManagement .propertyProvider = true := by decide

example : mustAssistManagement .residentsCommittee = true := by decide
example : mustAssistManagement .other = false := by decide

/- 原文
第十一条　从事婚庆、殡葬等服务的单位和个人在禁止燃放烟花爆竹的地点开展经营活动的，应当告知服务对象禁止燃放烟花爆竹的规定，不得提供燃放烟花爆竹服务。
-/

/- 禁燃地点经营的告知及服务限制。从事婚庆、殡葬等服务的单位或个人在禁燃地点经营时，应当告知服务对象禁燃规定并不得提供燃放服务。 -/
def serviceRestrictions (coveredService operatingAtProhibitedSite : Bool) : Bool × Bool :=
  let applies := coveredService && operatingAtProhibitedSite
  (applies, applies)

theorem coveredBusinessAtProhibitedSiteHasBothDuties
    (coveredService operatingAtProhibitedSite : Bool)
    (covered : coveredService = true) (atSite : operatingAtProhibitedSite = true) :
    serviceRestrictions coveredService operatingAtProhibitedSite = (true, true) := by
  simp [serviceRestrictions, covered, atSite]

example : serviceRestrictions true true = (true, true) := by decide
example : serviceRestrictions true false = (false, false) := by decide
example : serviceRestrictions false true = (false, false) := by decide

end LocalLaw.«浙江省».«丽水市».«丽水市烟花爆竹经营燃放管理规定»
