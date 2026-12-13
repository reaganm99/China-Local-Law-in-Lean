import Std

/- 《北海市合浦汉墓群保护条例》
北海市人民代表大会常务委员会 · 索引公布日 2018-08-07，施行日 2018-09-01
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167a788b24c1f4f
-/

namespace LocalLaw.«广西壮族自治区».«北海市».«北海市合浦汉墓群保护条例»

/- 原文
第十三条　合浦汉墓群的保护范围划分为重点保护区和一般保护区。
重点保护区和一般保护区的具体范围见附件。
-/

/- 汉墓群保护范围分区。保护范围划分为重点保护区和一般保护区，具体范围以附件为准。 -/
def inProtectionScope (inKeyZone inGeneralZone : Bool) : Bool :=
  inKeyZone || inGeneralZone

theorem keyZoneInProtectionScope (inGeneralZone : Bool) :
    inProtectionScope true inGeneralZone = true := by rfl

example : inProtectionScope false true = true := by decide
example : inProtectionScope false false = false := by decide

/- 原文
第十四条　合浦汉墓群的建设控制地带划分为一类建设控制地带和二类建设控制地带。
一类建设控制地带和二类建设控制地带的具体范围见附件。
-/

/- 汉墓群建设控制地带分区。建设控制地带划分为一类和二类，具体范围以附件为准。 -/
def inConstructionControlBelt (inClassOne inClassTwo : Bool) : Bool :=
  inClassOne || inClassTwo

theorem classOneInControlBelt (inClassTwo : Bool) :
    inConstructionControlBelt true inClassTwo = true := by rfl

example : inConstructionControlBelt false true = true := by decide
example : inConstructionControlBelt false false = false := by decide

/- 原文
第二十条　合浦汉墓群的保护范围内不得进行其他建设工程或者爆破、钻探、挖掘等作业。但是，因特殊情况需要在合浦汉墓群的保护范围内进行其他建设工程或者爆破、钻探、挖掘等作业的，必须保证合浦汉墓群的安全，并经自治区人民政府批准，在批准前应当征得国务院文物行政部门同意。
-/

/- 保护范围内其他建设工程的例外条件。因特殊情况需要开展其他建设工程的，须保证汉墓群安全，先征得国务院文物行政部门同意，再经自治区人民政府批准。 -/
def otherConstructionException
    (specialNeed siteProtected priorNationalConsent regionalApproval : Bool) : Bool :=
  specialNeed && siteProtected && priorNationalConsent && regionalApproval

theorem priorConsentRequired (specialNeed siteProtected regionalApproval : Bool) :
    otherConstructionException specialNeed siteProtected false regionalApproval = false := by
  cases specialNeed <;> cases siteProtected <;> rfl

example : otherConstructionException true true true true = true := by decide
example : otherConstructionException true true true false = false := by decide

end LocalLaw.«广西壮族自治区».«北海市».«北海市合浦汉墓群保护条例»
