import Std

/- 《榆林市扬尘污染防治条例》
榆林市人民代表大会常务委员会 · 索引公布日 2021-11-08，施行日 2021-12-01
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f7a18601a08a9
-/

namespace LocalLaw.«陕西省».«榆林市».«榆林市扬尘污染防治条例»

/- 原文
第十四条　 道路和管线敷设施工应当符合下列扬尘污染防治要求：
1.  实施路面切割、挖掘、破碎、清扫等作业时，采取洒水、喷淋等抑尘措施；
（二）采取分段开挖、分段回填的方式施工，已回填的沟槽，采取覆盖、洒水等抑尘措施；
（三）道路或者绿地内各类管线敷设工程完工后，及时恢复路面或者绿化。
-/

/- 道路和管线敷设施工。按作业、分段施工和回填、完工恢复三个环节分别核对。各环节适用时须满足相应要求。 -/
def complies (dustWork dustSuppression segmentedExcavation segmentedBackfill
    trenchBackfilled trenchDustSuppression completedInRoadOrGreenSpace
    timelyRestoration : Bool) : Bool :=
  (!dustWork || dustSuppression) && segmentedExcavation && segmentedBackfill &&
    (!trenchBackfilled || trenchDustSuppression) &&
    (!completedInRoadOrGreenSpace || timelyRestoration)

theorem missingRestorationFails (work suppression excavation backfill trench trenchProtected : Bool) :
    complies work suppression excavation backfill trench trenchProtected true false = false := by
  simp [complies]

example : complies true true true true true true true true = true := by decide
example : complies true false true true true true true true = false := by decide
example : complies false false true false false false false false = false := by decide
example : complies true true true true true false true true = false := by decide

/- 原文
第二十三条　鼓励农民和农业生产经营组织通过农田防护林的栽植、冬小麦及其它越冬作物的生物覆盖和留茬、秸秆覆盖等方式，防止农田扬尘污染。
-/

/- 农田扬尘污染防治。以农民和农业生产经营组织为鼓励对象，列出原文明确列举的防护林、越冬作物覆盖、留茬和秸秆覆盖方式。 -/
inductive Actor where
  | farmer | agriculturalOrganization | other

inductive Method where
  | shelterbelt | overwinteringCropCover | stubble | strawCover | other

def expresslyEncouraged (actor : Actor) (method : Method)
    (preventsFarmlandDust : Bool) : Bool :=
  preventsFarmlandDust &&
    (match actor with
    | .farmer | .agriculturalOrganization => true
    | .other => false) &&
    (match method with
    | .shelterbelt | .overwinteringCropCover | .stubble | .strawCover => true
    | .other => false)

theorem organizationStrawCoverEncouraged :
    expresslyEncouraged .agriculturalOrganization .strawCover true = true := by decide

example : expresslyEncouraged .farmer .stubble true = true := by decide
example : expresslyEncouraged .other .shelterbelt true = false := by decide
example : expresslyEncouraged .farmer .overwinteringCropCover false = false := by decide

end LocalLaw.«陕西省».«榆林市».«榆林市扬尘污染防治条例»
