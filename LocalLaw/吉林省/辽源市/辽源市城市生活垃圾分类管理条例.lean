import Std

/- 《辽源市城市生活垃圾分类管理条例》
辽源市人民代表大会常务委员会 · 索引公布日 2026-10-14，施行日 2026-10-14
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175fbc6db54e4
-/

namespace LocalLaw.«吉林省».«辽源市».«辽源市城市生活垃圾分类管理条例»

/- 原文
第二十二条　生活垃圾应当按照下列要求进行分类处理：
（一）有害垃圾应当进行无害化处理，其中属于危险废物的，应当交由有资质的危险废物处理企业进行处理；
（二）可回收物应当进行再生资源利用处理，无法回收利用的可以通过焚烧发电等方式进行无害化处理；
（三）厨余垃圾应当交由具备相应资质的单位，通过生化处理、制沼、堆肥技术或者其他无害化方式处理和利用；
（四）其他垃圾采取焚烧发电等方式进行无害化处理。
-/

/- 第二项可回收物处理。在可回收物范围内，能够回收利用时适用再生资源利用要求；无法回收利用时可以进行无害化处理。 -/
def recyclableTreatmentComplies (canRecover recoveredAsResource harmlessTreatment : Prop) : Prop :=
  (canRecover ∧ recoveredAsResource) ∨ (¬ canRecover ∧ harmlessTreatment)

theorem recyclableMaterialNeedsResourceRecovery
    {canRecover recoveredAsResource harmlessTreatment : Prop}
    (recoverable : canRecover)
    (complies : recyclableTreatmentComplies canRecover recoveredAsResource harmlessTreatment) :
    recoveredAsResource := by
  rcases complies with recovered | fallback
  · exact recovered.2
  · exact False.elim (fallback.1 recoverable)

example : recyclableTreatmentComplies False False True := by
  unfold recyclableTreatmentComplies
  decide

example : ¬ recyclableTreatmentComplies True False True := by
  unfold recyclableTreatmentComplies
  decide

end LocalLaw.«吉林省».«辽源市».«辽源市城市生活垃圾分类管理条例»
