import Std

/- 《河北省文明行为促进条例》
河北省人民代表大会常务委员会 · 索引公布日 2019-05-30，施行日 2019-09-01
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc0f3c8ae2d54
-/

namespace LocalLaw.«河北省».«本级».«河北省文明行为促进条例»

/- 原文
第十二条　村民应当践行村规民约，保护生态环境，促进移风易俗，树立文明乡风，养成文明健康生活方式，自觉遵守下列规定：
（一）保持村庄街道卫生、整洁，不随意堆放垃圾、粪便、土石、柴草等杂物；
（二）圈养家禽家畜，保持圈舍卫生，不影响周边生活环境；
（三）遵守道路安全规定，不在公路打场晒粮；
（四）妥善处理秸秆，不露天焚烧秸秆和杂物；
（五）法律、法规的其他规定。
-/

/- 第二项的圈养要求。村民圈养家禽家畜时须保持圈舍卫生且不影响周边生活环境 -/
def villageLivestockCompliant (confined clean affectsSurroundings : Bool) : Bool :=
  confined && clean && !affectsSurroundings

theorem cleanEnclosureInsufficientWhenDisturbingNeighbors (confined : Bool) :
    villageLivestockCompliant confined true true = false := by
  simp [villageLivestockCompliant]

example : villageLivestockCompliant true true false = true := by decide
example : villageLivestockCompliant false true false = false := by decide
example : villageLivestockCompliant true false false = false := by decide

/- 原文
第十四条　公民应当文明旅游，自觉遵守下列规定：
（一）尊重当地风俗习惯、文化传统和宗教信仰；
（二）爱护英雄烈士纪念设施，不从事有损纪念英雄烈士环境和氛围的活动；
（三）保护文物古迹、风景名胜等旅游资源；
（四）服从景区景点管理，爱护景区景点公共设施；
（五）法律、法规的其他规定。
-/

/- 第四项的景区行为要求。进入景区景点旅游时需兼顾服从管理与爱护该处公共设施 -/
def scenicSiteCompliant (followsManagement protectsPublicFacilities : Bool) : Bool :=
  followsManagement && protectsPublicFacilities

theorem touristComplianceRequiresCareAndObservance
    (followsManagement protectsPublicFacilities : Bool)
    (h : scenicSiteCompliant followsManagement protectsPublicFacilities = true) :
    followsManagement = true ∧ protectsPublicFacilities = true :=
  Bool.and_eq_true_iff.mp h

example : scenicSiteCompliant true true = true := by decide
example : scenicSiteCompliant true false = false := by decide
example : scenicSiteCompliant false true = false := by decide

end LocalLaw.«河北省».«本级».«河北省文明行为促进条例»
