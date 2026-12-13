import Std

/- 《沧州市地下水管理条例》
沧州市人民代表大会常务委员会 · 索引公布日 2023-12-05，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca535b1366c78
-/

namespace LocalLaw.«河北省».«沧州市».«沧州市地下水管理条例»

/- 原文
第二十三条　市、县级水行政主管部门应当会同自然资源主管部门在海岸带区域建立海水入侵监测站网，加强对海水入侵的调查和防治。
-/

/- 海岸带海水入侵监测站网。市级或县级水行政主管部门应在海岸带会同自然资源主管部门建立监测站网 -/
inductive WaterAuthorityLevel where
  | city | county | other

def coastalNetworkConditions (level : WaterAuthorityLevel)
    (coastalArea withNaturalResources : Bool) : Bool :=
  match level with
  | .city | .county => coastalArea && withNaturalResources
  | .other => false

theorem countyCoastalNetworkMeetsConditions :
    coastalNetworkConditions .county true true = true := rfl

example : coastalNetworkConditions .city true true = true := rfl
example : coastalNetworkConditions .city false true = false := rfl
example : coastalNetworkConditions .county true false = false := rfl

/- 原文
第三十一条　本条例下列用语含义是：
中深层地热水，是指由地质作用形成的，埋藏深度在200米以下、4000米以内的，温度高于25摄氏度的水资源。按照赋存的地层层位分为明化镇组热储层、馆陶组热储层、基岩热储层。
浅层地下水，是指与当地大气降水或地表水体有直接补排关系的地下水，包括潜水及与潜水具有较密切水力联系的承压水，一般埋藏较浅。
深层地下水，是指自然状态下，与其他水体水力联系微弱且不可更新或难以更新的地下水，一般埋藏较深。
地下水源热泵系统，是指利用地表以下200米以内、温度低于25摄氏度的地下水作为低位热源，利用热泵技术，实现冷热量转移，为使用对象供热（冷）的系统。
地下水取水工程，是指地下水取水井及其配套设施，包括水井、集水廊道、集水池、渗渠、注水井以及需要取水的地热能开发利用项目的取水井和回灌井等。
地下水超采区，是指地下水实际开采量超过可开采量，引起地下水水位持续下降、引发生态损害和地质灾害的区域。
-/

/- 地下水超采区定义。实际开采量超过可开采量并造成地下水位持续下降、生态损害和地质灾害时，构成地下水超采区 -/
def isOverexploitedArea (actual available : Nat)
    (causesPersistentDecline causesEcologicalDamage causesGeologicalDisaster : Bool) : Bool :=
  decide (available < actual) && causesPersistentDecline &&
    causesEcologicalDamage && causesGeologicalDisaster

theorem equalExtractionDoesNotQualify (quantity : Nat) :
    isOverexploitedArea quantity quantity true true true = false := by
  simp [isOverexploitedArea]

example : isOverexploitedArea 101 100 true true true = true := rfl
example : isOverexploitedArea 101 100 true true false = false := rfl
example : isOverexploitedArea 100 100 true true true = false := rfl

end LocalLaw.«河北省».«沧州市».«沧州市地下水管理条例»


/- 《沧州市地下水管理条例》
沧州市人民代表大会常务委员会 · 索引公布日 2023-12-05，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca535b1366c78
-/

namespace LocalLaw.«河北省».«沧州市».«沧州市地下水管理条例».Extra22

/- 原文
第二十二条　禁止通过暗管、渗井、渗坑和机井等排放、倾倒、灌注或者利用无防渗措施的沟渠、坑塘等输送、存贮含有毒有害污染物的废水、污水以及其他废弃物，防止造成地下水污染。
-/

/- 含有毒有害污染物的废弃物与条文禁止条件。对已确认属于本条所列方式的处置，禁止条件覆盖含有毒有害污染物的废水、污水和其他废弃物。 -/
inductive Art22Material where
  | wastewater | sewage | otherWaste | unrelated

def art22Prohibited (listedConduct harmfulPollutants : Bool) (material : Art22Material) : Bool :=
  match material with
  | .wastewater | .sewage | .otherWaste => listedConduct && harmfulPollutants
  | .unrelated => false

theorem listedConductUsesSameConditionForSewageAndOtherWaste (harmful : Bool) :
    art22Prohibited true harmful .sewage = art22Prohibited true harmful .otherWaste := rfl

example : art22Prohibited true true .wastewater = true := rfl
example : art22Prohibited true false .otherWaste = false := rfl

end LocalLaw.«河北省».«沧州市».«沧州市地下水管理条例».Extra22
