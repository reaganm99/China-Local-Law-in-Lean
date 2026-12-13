import Std

/- 《武汉市推进科技创新中心建设条例》
武汉市人民代表大会常务委员会 · 索引公布日 2025-06-25，施行日 2025-08-01
https://flk.npc.gov.cn/detail?id=ff80818197f7595f0198162cc61a58d5
-/

namespace LocalLaw.«湖北省».«武汉市».«武汉市推进科技创新中心建设条例»

/- 原文
第三条　本市按照国家和湖北省战略部署，致力于建设成为创新主体活跃、创新要素集聚、创新环境优良、开放包容、具有全国影响力的科技创新中心，成为支撑中部、辐射全国、融入世界的创新增长极，为科技强国建设提供重要支撑。
-/

/- 中心建设的目标构成。将创新主体活跃、要素集聚、环境优良、开放包容及全国影响力分别列为建设目标。 -/
def centerGoals (actors resources environment openness nationalInfluence : Bool) : Bool :=
  actors && resources && environment && openness && nationalInfluence

theorem centerGoalsRequireOpenness (a r e n : Bool) :
    centerGoals a r e false n = false := by
  cases a <;> cases r <;> cases e <;> cases n <;> decide

example : centerGoals true true true true true = true := by decide
example : centerGoals true true true true false = false := by decide

/- 原文
第十一条　科技创新中心建设以东湖科学城、武汉新城、光谷科技创新大走廊、车谷产业创新大走廊等为重要平台，建设科技创新和产业创新主阵地。
东湖科学城聚焦重大科技基础设施集群、高水平实验室集聚区、科教融合园区建设，建设成为科技创新中心核心承载区。
武汉新城聚焦重大产业创新平台建设，建设成为国家战略性新兴产业高地。
光谷科技创新大走廊聚焦高能级创新平台和重大共性技术研发平台建设，重点发展光电子信息、大健康、人工智能等新兴产业和未来产业。
车谷产业创新大走廊结合产业基础优势，聚焦高水平创新平台和技术创新高地建设，重点发展新能源与智能网联汽车、先进材料等产业。
-/

/- 明列平台及各自的定位。对应四个明列平台及其各一项定位或建设重点。 -/
inductive InnovationPlatform where
  | donghuScienceCity | wuhanNewCity | opticsValleyCorridor | autoValleyCorridor

inductive PlatformFocus where
  | coreZone | emergingIndustryHub | commonTechnologyPlatforms | technologyHub
  deriving DecidableEq

def platformFocus : InnovationPlatform → PlatformFocus
  | .donghuScienceCity => .coreZone
  | .wuhanNewCity => .emergingIndustryHub
  | .opticsValleyCorridor => .commonTechnologyPlatforms
  | .autoValleyCorridor => .technologyHub

theorem newCityTargetsEmergingIndustry :
    platformFocus .wuhanNewCity = .emergingIndustryHub := rfl

example : platformFocus .donghuScienceCity = .coreZone := by decide
example : platformFocus .autoValleyCorridor ≠ .coreZone := by decide

/- 原文
第十九条　鼓励在汉国家实验室、全国重点实验室、湖北实验室创新管理体制和运行机制，开展基础研究和关键技术攻关，提升重要领域原始创新能力，推动科技成果转化和产业化。
市、区人民政府应当建立健全服务保障在汉国家实验室工作机制，在基础设施建设、人才服务、研发攻关以及国际合作交流等方面予以支持。
-/

/- 第二款服务保障机制的人才服务及国际交流。在汉国家实验室的人才服务和国际合作交流列入市、区政府支持范围。 -/
inductive LabSupportGovernment where
  | city | district | other

inductive LabAdministrativeSupport where
  | talentServices | internationalExchange

def hasLabSupportDuty (government : LabSupportGovernment)
    (_support : LabAdministrativeSupport) (nationalLabInWuhan : Bool) : Bool :=
  match government with
  | .city | .district => nationalLabInWuhan
  | .other => false

theorem districtSupportsLabTalent :
    hasLabSupportDuty .district .talentServices true = true := rfl

example : hasLabSupportDuty .city .internationalExchange true = true := rfl
example : hasLabSupportDuty .district .talentServices false = false := rfl

end LocalLaw.«湖北省».«武汉市».«武汉市推进科技创新中心建设条例»
