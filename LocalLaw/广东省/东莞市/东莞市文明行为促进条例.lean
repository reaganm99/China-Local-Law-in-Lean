import Std

/- 《东莞市文明行为促进条例》
东莞市人民代表大会常务委员会 · 索引公布日 2023-02-23，施行日 2023-05-01
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186df424af26469
-/

namespace LocalLaw.«广东省».«东莞市».«东莞市文明行为促进条例»

/- 原文
第二十一条　经营者应当诚信经营，自觉遵守以下文明行为规范：
（一）不得误导或者强制消费，不得销售假冒伪劣商品；
（二）不得使用高音广播喇叭或者采用其他持续反复发出高噪声的方法进行广告宣传；
（三）不得违法收集、使用或者泄露消费者个人信息，不得侵害消费者合法权益；
（四）不得违规摆摊设点或者占道经营；
（五）严格落实"门前责任制"，保持门前整洁卫生；
（六）应当遵守的其他商业经营文明规范。
-/

/- 商业经营广告噪声限制。广告宣传不得使用高音广播喇叭或其他持续反复发出高噪声的方法 -/
def advertisementNoiseProhibited (advertising loudspeaker repeatedHighNoise : Bool) : Bool :=
  advertising && (loudspeaker || repeatedHighNoise)

theorem loudspeakerAdvertisingProhibited (otherMethod : Bool) :
    advertisementNoiseProhibited true true otherMethod = true := rfl

example : advertisementNoiseProhibited true false true = true := by decide
example : advertisementNoiseProhibited true false false = false := by decide

/- 原文
第四十一条　未成年人违反本条例相关规定有不文明行为的，除因违反相关法律、法规由执法机关依法处理外，有关单位和个人可以以适当方式给予批评教育，也可以通知其监护人和所在学校，但不得在新闻报道、影视节目、公开出版物、网络中披露该未成年人的姓名、住所、照片、图像以及可能推断出该未成年人的信息。
-/

/- 不文明行为中未成年人可识别信息的公开披露。不得利用条文所列公开媒介披露该未成年人的身份信息或可推断其身份的信息 -/
def minorDisclosureProhibited (minorMisconduct listedMedium identifyingInformation : Bool) : Bool :=
  minorMisconduct && listedMedium && identifyingInformation

theorem identifyingDisclosureProhibited :
    minorDisclosureProhibited true true true = true := rfl

example : minorDisclosureProhibited true true true = true := by decide
example : minorDisclosureProhibited true true false = false := by decide

end LocalLaw.«广东省».«东莞市».«东莞市文明行为促进条例»


/- 《东莞市文明行为促进条例》
东莞市人民代表大会常务委员会 · 索引公布日 2023-02-23，施行日 2023-05-01
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186df424af26469
-/

namespace LocalLaw.«广东省».«东莞市».«东莞市文明行为促进条例».Extra7

/- 原文
第七条　坚持弘扬"海纳百川、厚德务实"的东莞城市精神，传播"每天绽放新精彩"东莞城市宣传口号，通过教育引导、实践养成和制度保障，提升全体市民对东莞的认同感、归属感和荣誉感，共同推进文明友善之城建设。
-/

/- 建设目标和途径。弘扬东莞城市精神、传播城市宣传口号，并通过教育引导、实践养成和制度保障提升市民认同感、归属感和荣誉感，共同推进文明友善之城建设 -/
structure CivicApproach where
  promotesCitySpirit : Bool
  sharesCitySlogan : Bool
  providesEducation : Bool
  supportsPublicPractice : Bool
  providesInstitutionalSupport : Bool

def followsCivicApproach (action : CivicApproach) : Bool :=
  action.promotesCitySpirit && action.sharesCitySlogan &&
    action.providesEducation && action.supportsPublicPractice &&
    action.providesInstitutionalSupport

theorem civicApproachIncludesInstitutionalSupport (action : CivicApproach)
    (h : followsCivicApproach action = true) : action.providesInstitutionalSupport = true :=
  (Bool.and_eq_true_iff.mp h).2

example : followsCivicApproach ⟨true, true, true, true, true⟩ = true := by decide
example : followsCivicApproach ⟨true, true, true, true, false⟩ = false := by decide

/- 原文
第二十四条　加大开展爱国卫生运动力度，加强预防传染病的健康教育，倡导文明健康的生活方式，提高公众对传染病的防治意识和应对能力。
经呼吸道传播的严重或者突发原因不明的传染病暴发、流行时，除按照疫情控制方案规定应当佩戴口罩的场所和情形外，倡导公民在以下场所或者情形下自觉佩戴口罩：
（一）商场、超市、电影院、会场、展馆、码头、农贸市场、体育馆和酒店公用区域等室内人员密集场所；
（二）乘坐厢式电梯和火车、轮船、长途车、地铁、公交车等公共交通工具时；
（三）人员密集的露天广场、剧场、公园、体育场、学校门口等室外场所；
（四）在医院就诊、陪护时；
（五）在餐厅、食堂处于非进食状态时。
公民在公共场所咳嗽、打喷嚏时遮掩口鼻，呼吸道传染性疾病患者外出时佩戴口罩。
患有传染病或者与传染病患者密切接触的，依法配合相关检验检疫、隔离治疗、健康管理等措施，如实提供有关情况。
-/

/- 首款公共宣传教育、末款如实提供情况。加大开展爱国卫生运动力度，加强健康教育并倡导文明健康生活方式；患有传染病或与传染病患者密切接触者须如实提供有关情况 -/
def followsPublicHealthOutreach (
    strengthensPatrioticHealthCampaign healthEducation advocatesHealthyLiving : Bool) : Bool :=
  strengthensPatrioticHealthCampaign && healthEducation && advocatesHealthyLiving

def mustProvideTruthfulInformation (hasInfectiousDisease closeContact : Bool) : Bool :=
  hasInfectiousDisease || closeContact

theorem closeContactMustProvideTruthfulInformation (hasInfectiousDisease : Bool) :
    mustProvideTruthfulInformation hasInfectiousDisease true = true := by
  cases hasInfectiousDisease <;> decide

example : followsPublicHealthOutreach true true true = true := by decide
example : followsPublicHealthOutreach true false true = false := by decide
example : mustProvideTruthfulInformation false true = true := by decide
example : mustProvideTruthfulInformation false false = false := by decide

end LocalLaw.«广东省».«东莞市».«东莞市文明行为促进条例».Extra7
