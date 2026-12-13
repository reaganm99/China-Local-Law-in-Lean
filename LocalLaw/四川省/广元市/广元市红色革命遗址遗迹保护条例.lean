import Std

/- 《广元市红色革命遗址遗迹保护条例》
广元市人民代表大会常务委员会 · 索引公布日 2020-12-07，施行日 2021-01-01
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301769287848f211e
-/

namespace LocalLaw.«四川省».«广元市».«广元市红色革命遗址遗迹保护条例»

/- 原文
第一条　为了加强红色革命遗址遗迹的保护利用，传承红色基因，弘扬社会主义核心价值观，根据《中华人民共和国文物保护法》《中华人民共和国英雄烈士保护法》《中华人民共和国文物保护法实施条例》《四川省\<中华人民共和国文物保护法\>实施办法》等法律法规的规定，结合广元市实际制定本条例。
-/

/- 立法目的。列明保护利用、传承红色基因、弘扬社会主义核心价值观三项目的 -/
structure HeritageAims where
  preserveAndUse : Bool
  transmitRedHeritage : Bool
  promoteCoreValues : Bool

def coversHeritageAims (a : HeritageAims) : Bool :=
  a.preserveAndUse && a.transmitRedHeritage && a.promoteCoreValues

theorem protectionAloneIsIncomplete : coversHeritageAims ⟨true, false, false⟩ = false := rfl
example : coversHeritageAims ⟨true, true, true⟩ = true := rfl
example : coversHeritageAims ⟨true, true, false⟩ = false := rfl

/- 原文
第三条　本条例所称红色革命遗址遗迹，是指新民主主义革命时期，中国共产党团结带领各族人民在本行政区域内进行革命活动所形成的遗址遗迹。包括：
（一）重要机构、重要会议旧址；
（二）重要人物和英雄烈士故居、旧居、活动地或者墓地；
（三）重要事件和重大战役、战斗发生地；
（四）反映革命历史、革命精神的重要文献资料和代表性实物；
（五）其他需要保护的红色革命遗址遗迹。
-/

/- 遗址遗迹认定。列举类别须同时满足革命时期、本行政区域及所述革命活动来源条件 -/
inductive HeritageCategory where
  | institutionOrMeeting | personResidenceActivitySiteOrGrave
  | eventOrBattleSite | importantDocumentOrRepresentativeObject | otherNeedingProtection

def qualifiesAsHeritage (_category : HeritageCategory) (inPeriod withinArea ledRevolutionaryActivity : Bool) : Bool :=
  inPeriod && withinArea && ledRevolutionaryActivity

theorem territoryIsRequired (category : HeritageCategory) (period activity : Bool) :
    qualifiesAsHeritage category period false activity = false := by
  cases period <;> rfl

example : qualifiesAsHeritage .institutionOrMeeting true true true = true := rfl
example : qualifiesAsHeritage .eventOrBattleSite false true true = false := rfl

/- 原文
第三十三条　市、县区人民政府公安、民政、自然资源、住房和城乡建设、交通运输、文化旅游等部门及其他单位和个人面向公众制作辖区地图及提供互联网地图服务、命名道路、开发公众服务平台、建设公共交通站台、设置旅游交通标识时，应当包含不可移动红色革命遗址遗迹标识内容。
-/

/- 公共服务标识。列举的面向公众制作或服务事项须包含不可移动遗址遗迹标识 -/
inductive HeritagePublicService where
  | map | internetMap | roadNaming | publicPlatform | transitStop | touristTrafficSign | other

def heritageMarkerRequired (service : HeritagePublicService) (publicFacing : Bool) : Bool :=
  publicFacing && (match service with
    | .other => false
    | _ => true)

theorem publicInternetMapsNeedMarkers : heritageMarkerRequired .internetMap true = true := rfl
example : heritageMarkerRequired .roadNaming true = true := rfl
example : heritageMarkerRequired .other true = false := rfl

/- 原文
第三十八条　违反本条例第二十一条第七项规定，在红色革命遗址遗迹保护范围内，建设污染红色革命遗址遗迹及其环境的设施，由市生态环境主管部门依照有关法律法规的规定给予处罚。
-/

/- 生态环境处罚机关。保护范围内建设污染遗址遗迹及其环境的设施，由市生态环境主管部门依相关法律法规处罚 -/
inductive HeritagePenaltyOffice where
  | cityEcologyEnvironment
  deriving DecidableEq

def heritagePenaltyOffice (inProtectionArea buildsPollutingFacility : Bool) : Option HeritagePenaltyOffice :=
  if inProtectionArea && buildsPollutingFacility then some .cityEcologyEnvironment else none

theorem penaltyAssignmentRequiresProtectionArea (builds : Bool) :
    heritagePenaltyOffice false builds = none := rfl

example : heritagePenaltyOffice true true = some .cityEcologyEnvironment := rfl
example : heritagePenaltyOffice true false = none := rfl

/- 原文
第四十条　市、县区人民政府负责红色革命遗址遗迹保护的主管部门或者其他有关部门、机构，不依法履行本条例规定的职责，对直接负责的主管人员和其他直接责任人员依法追究责任。
-/

/- 保护职责失履责任。有关部门或机构不依法履职时，直接负责的主管人员及其他直接责任人员依法被追责 -/
inductive HeritageStaffRole where
  | directlyResponsibleSupervisor | otherDirectlyResponsible | other

def heritageAccountability (role : HeritageStaffRole) (coveredOffice failedDuty : Bool) : Bool :=
  coveredOffice && failedDuty && (match role with
    | .other => false
    | _ => true)

theorem onlyDirectRolesCovered (coveredOffice failedDuty : Bool) :
    heritageAccountability .other coveredOffice failedDuty = false := by
  cases coveredOffice <;> cases failedDuty <;> rfl

example : heritageAccountability .otherDirectlyResponsible true true = true := rfl
example : heritageAccountability .directlyResponsibleSupervisor true false = false := rfl

end LocalLaw.«四川省».«广元市».«广元市红色革命遗址遗迹保护条例»
