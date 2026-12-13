import Std

/- 《嘉兴市大运河世界文化遗产保护条例》
嘉兴市人民代表大会常务委员会 · 索引公布日 2021-10-13，施行日 2021-10-13
https://flk.npc.gov.cn/detail?id=ff8081817d0978b3017d0cc80b3904e6
-/

namespace LocalLaw.«浙江省».«嘉兴市».«嘉兴市大运河世界文化遗产保护条例»

/- 原文
第十一条　市、县两级文物主管部门应当根据市大运河遗产保护规划设置大运河遗产标志牌以及大运河遗产区、缓冲区边界界桩，并建立大运河遗产所在地标识系统，向公众提供真实、完整的大运河遗产信息。
-/

/- 文物主管部门依规划设置的设施和面向公众的信息。设置标志牌、两类边界界桩，建立标识系统，并提供真实完整的信息 -/
def identificationRequirements (sign heritageBoundary bufferBoundary system truthful complete : Bool) : Bool :=
  sign && heritageBoundary && bufferBoundary && system && truthful && complete

theorem heritageMarkersIncludeBufferBoundary (a b c d e f : Bool)
    (h : identificationRequirements a b c d e f = true) : c = true := by
  cases c <;> simp [identificationRequirements] at h ⊢

example : identificationRequirements true true true true true true = true := by decide
example : identificationRequirements true true false true true true = false := by decide

/- 原文
第十二条　在大运河遗产区内，除大运河遗产保护和展示、景观维护、防洪排涝、清淤疏浚、水工设施维护、水文水质监测设施建设、航道和港口设施建设、跨河桥梁和隧道建设、游船码头和建筑物修缮等必要的建设工程外，不得进行其他工程建设或者爆破、钻探、挖掘、采石等作业。
在大运河遗产区内进行工程建设，应当符合市大运河遗产保护规划，避开大运河水工遗存相关古迹、遗址，并采取对大运河遗产影响最小的施工工艺。因特殊情况不能避开的，应当按照有关法律、法规的规定采取保护措施，实施原址保护。
-/

/- 第二款遗产区内工程建设。符合规划并采用影响最小的施工工艺，且避开相关古迹、遗址，特殊情况不能避开时依法采取措施并原址保护 -/
def heritageConstructionRequirements (plan minimalImpact avoidsSite specialCase lawfulMeasures inPlace : Bool) : Bool :=
  plan && minimalImpact && (avoidsSite || (specialCase && lawfulMeasures && inPlace))

theorem unavoidableSiteNeedsInPlaceProtection (plan minimalImpact specialCase lawfulMeasures inPlace : Bool)
    (h : heritageConstructionRequirements plan minimalImpact false specialCase lawfulMeasures inPlace = true) :
    inPlace = true := by
  cases inPlace <;> simp [heritageConstructionRequirements] at h ⊢

example : heritageConstructionRequirements true true false true true true = true := by decide
example : heritageConstructionRequirements true true false true true false = false := by decide

end LocalLaw.«浙江省».«嘉兴市».«嘉兴市大运河世界文化遗产保护条例»


/- 《嘉兴市大运河世界文化遗产保护条例》
嘉兴市人民代表大会常务委员会 · 索引公布日 2021-10-13，施行日 2021-10-13
https://flk.npc.gov.cn/detail?id=ff8081817d0978b3017d0cc80b3904e6
-/

namespace LocalLaw.«浙江省».«嘉兴市».«嘉兴市大运河世界文化遗产保护条例».Extra3

/- 原文
第三条　大运河遗产保护遵循"统一规划、分级负责、属地管理、合理利用"的原则，维护大运河遗产的真实性、完整性和延续性。
-/

/- 保护原则及保护目标。保护遵循统一规划、分级负责、属地管理、合理利用，并维护真实性、完整性与延续性 -/
def meetsCanalProtectionPrinciples
    (unifiedPlanning tieredResponsibility territorialManagement reasonableUse : Bool) : Bool :=
  unifiedPlanning && tieredResponsibility && territorialManagement && reasonableUse

def meetsCanalProtectionArticle
    (observesPrinciples authenticity integrity continuity : Bool) : Bool :=
  observesPrinciples && authenticity && integrity && continuity

theorem canalProtectionRequiresContinuity :
    meetsCanalProtectionArticle (meetsCanalProtectionPrinciples true true true true) true true false = false := rfl
example : meetsCanalProtectionArticle (meetsCanalProtectionPrinciples true true true true) true true true = true := rfl
example : meetsCanalProtectionArticle (meetsCanalProtectionPrinciples true false true true) true true true = false := rfl

end LocalLaw.«浙江省».«嘉兴市».«嘉兴市大运河世界文化遗产保护条例».Extra3
