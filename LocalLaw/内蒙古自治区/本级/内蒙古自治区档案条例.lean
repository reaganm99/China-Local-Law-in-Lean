import Std

/- 《内蒙古自治区档案条例》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2022-11-23，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff808181844230ec018541f2142c31de
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区档案条例»

/- 原文
第二十五条　档案馆除按照国家和自治区有关规定接收移交的档案外，还可以通过征集、接受捐献、购买、代存等方式收集档案。
档案馆不得收集来源不明或者不合法的档案。
-/

/- 档案馆收集档案的来源。档案来源须明确且合法，收集方式不改变来源要求。 -/
def archiveSourceCondition (sourceKnown sourceLawful : Bool) : Bool :=
  sourceKnown && sourceLawful

theorem unlawfulSourceFailsCollectionCondition :
    archiveSourceCondition true false = false := by decide

example : archiveSourceCondition true true = true := by decide
example : archiveSourceCondition false true = false := by decide

/- 原文
第三十五条　机关、团体、企业事业单位和其他组织以及公民利用档案馆保管的未开放的档案,应当经保管该档案的档案馆同意,必要时档案馆应当征得档案形成单位或者移交单位的同意；利用机关、团体、企业事业单位和其他组织保管的尚未移交的档案,应当经档案形成单位或者保管单位同意。
-/

/- 利用档案馆保管的未开放档案。须取得保管档案馆同意，必要时还须征得形成单位或者移交单位同意。 -/
def unopenedArchiveConsent
    (archiveConsents additionalConsentNeeded creatorConsents transferorConsents : Bool) :
    Bool :=
  archiveConsents && (!additionalConsentNeeded || creatorConsents || transferorConsents)

theorem requiredAdditionalConsentCannotBeOmitted (archiveConsents : Bool) :
    unopenedArchiveConsent archiveConsents true false false = false := by
  cases archiveConsents <;> decide

example : unopenedArchiveConsent true true false true = true := by decide
example : unopenedArchiveConsent true false false false = true := by decide
example : unopenedArchiveConsent false true true true = false := by decide

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区档案条例»
