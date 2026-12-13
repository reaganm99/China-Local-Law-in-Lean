import Std

/- 《张家口市文明行为促进条例》
张家口市人民代表大会常务委员会 · 索引公布日 2022-12-08，施行日 2022-12-20
https://flk.npc.gov.cn/detail?id=ff808181844232f70185764156465d6a
-/

namespace LocalLaw.«河北省».«张家口市».«张家口市文明行为促进条例»

/- 原文
第二十二条　国家机关、企事业单位、人民团体、社会组织应当将文明行为纳入本单位职业规范要求，加强工作人员文明行为培训，积极树立行业新风，为社会提供优质产品和服务。
-/

/- 职业规范与培训。职业规范、人员培训、行业新风及服务供给分别建模。 -/
def workplaceMeasures (norms training newPractices quality : Bool) : Bool :=
  norms && training && newPractices && quality

theorem workplaceMeasuresRequireNormsAndTraining (norms training newPractices quality : Bool)
    (h : workplaceMeasures norms training newPractices quality = true) :
    norms = true ∧ training = true := by
  cases norms <;> cases training <;> simp_all [workplaceMeasures]

example : workplaceMeasures true true true true = true := by decide
example : workplaceMeasures true false true true = false := by decide

/- 原文
第二十三条　广播、电视、报纸、网络、手机客户端、户外广告等大众传播媒介应当宣传文明行为促进工作，刊播公益广告，宣传先进典型，加强对不文明行为的舆论监督，依法曝光不文明现象，营造全社会鼓励和促进文明行为的氛围。
-/

/- 大众传媒公益宣传。抽取宣传促进工作、刊播公益广告、宣传先进典型三项。 -/
def mediaPromotion (promotesWork publicServiceAds promotesModels : Bool) : Bool :=
  promotesWork && publicServiceAds && promotesModels

theorem missingPublicServiceAdsBlocksMediaPromotion (promotesWork promotesModels : Bool) :
    mediaPromotion promotesWork false promotesModels = false := by
  cases promotesWork <;> cases promotesModels <;> decide

example : mediaPromotion true true true = true := by decide
example : mediaPromotion true false true = false := by decide

end LocalLaw.«河北省».«张家口市».«张家口市文明行为促进条例»
