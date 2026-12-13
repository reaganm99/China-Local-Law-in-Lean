import Std

/- 《衡水市城市市容和环境卫生管理条例》
衡水市人民代表大会常务委员会 · 索引公布日 2019-09-28，施行日 2019-12-01
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eda62f7b160c3
-/

namespace LocalLaw.«河北省».«衡水市».«衡水市城市市容和环境卫生管理条例»

/- 原文
第三十一条　餐饮业和食堂产生的餐厨废弃物，应当分类存放、专业收集、密闭运输，统一处置，并由依法设立并取得许可证书的单位收集、运输和处置，不得随意出售、倒运或者擅自处理。
-/

/- 餐饮业和食堂产生的餐厨废弃物的分类与交付。合规模式要求分类存放、专业收集、密闭运输和统一处置，承担收运处置的单位依法设立且持有许可证书。 -/
def foodWasteHandlingCompliant
    (sorted professionalCollection closedTransport unifiedDisposal lawfulOperator licensed : Bool) : Bool :=
  sorted && professionalCollection && closedTransport && unifiedDisposal && lawfulOperator && licensed

theorem foodWasteHandlingRequiresLicense
    (sorted professionalCollection closedTransport unifiedDisposal lawfulOperator : Bool) :
    foodWasteHandlingCompliant sorted professionalCollection closedTransport unifiedDisposal lawfulOperator false = false := by
  simp [foodWasteHandlingCompliant]

example : foodWasteHandlingCompliant true true true true true true = true := by decide
example : foodWasteHandlingCompliant true true false true true true = false := by decide

/- 原文
第三十五条　垃圾收集站（点）、处理场和垃圾箱（桶）的管理者和使用者应当对其定期灭害消毒，垃圾箱（桶）应当加盖（罩），防止污染环境。
-/

/- 垃圾箱（桶）的加盖（罩）要求。将对象区分为收集站点、处理场和垃圾箱桶，并仅对垃圾箱桶建模加盖（罩）要求。 -/
inductive WasteFacility where
  | collectionStation
  | treatmentSite
  | container

def meetsCoverRequirement (facility : WasteFacility) (covered : Bool) : Bool :=
  match facility with
  | .container => covered
  | .collectionStation | .treatmentSite => true

theorem uncoveredWasteContainerFails : meetsCoverRequirement .container false = false := rfl

example : meetsCoverRequirement .container true = true := by decide
example : meetsCoverRequirement .container false = false := by decide
example : meetsCoverRequirement .treatmentSite false = true := by decide

end LocalLaw.«河北省».«衡水市».«衡水市城市市容和环境卫生管理条例»


/- 《衡水市城市市容和环境卫生管理条例》
衡水市人民代表大会常务委员会 · 索引公布日 2019-09-28，施行日 2019-12-01
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eda62f7b160c3
-/

namespace LocalLaw.«河北省».«衡水市».«衡水市城市市容和环境卫生管理条例».Extra3

/- 原文
第三条　城市市容和环境卫生管理实行统一领导、分级负责、属地管理、公众参与、社会监督、以人为本相结合的原则。
-/

/- 城市市容和环境卫生管理原则。六项原则共同适用。 -/
def combinedPrinciples (unified tiered territorial participation social people : Bool) : Bool :=
  unified && tiered && territorial && participation && social && people

theorem missingPublicParticipation (unified tiered territorial social people : Bool) :
    combinedPrinciples unified tiered territorial false social people = false := by
  simp [combinedPrinciples]

example : combinedPrinciples true true true true true true = true := by decide
example : combinedPrinciples true false true true true true = false := by decide

end LocalLaw.«河北省».«衡水市».«衡水市城市市容和环境卫生管理条例».Extra3
