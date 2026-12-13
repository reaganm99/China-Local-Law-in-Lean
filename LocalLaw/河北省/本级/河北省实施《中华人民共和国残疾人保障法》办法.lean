import Std

/- 《河北省实施《中华人民共和国残疾人保障法》办法》
河北省人民代表大会常务委员会 · 索引公布日 2023-05-30，施行日 2023-05-30
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188fc0ce1a32a33
-/

namespace LocalLaw.«河北省».«本级».«河北省实施《中华人民共和国残疾人保障法》办法»

/- 原文
第三十五条　用人单位在招录人员时，除国家另有规定外，不得以残疾为由拒绝招录符合条件的残疾人。
-/

/- 招录中的残疾歧视。国家无另行规定时，用人单位不得以残疾为由拒绝招录符合条件的残疾人 -/
def refusalProhibited (qualified refusedBecauseOfDisability nationalException : Bool) : Bool :=
  qualified && refusedBecauseOfDisability && !nationalException

theorem qualifiedDisabilityBasedRefusal (qualified refusedBecauseOfDisability : Bool)
    (hq : qualified = true) (hr : refusedBecauseOfDisability = true) :
    refusalProhibited qualified refusedBecauseOfDisability false = true := by
  simp [refusalProhibited, hq, hr]

example : refusalProhibited true true false = true := rfl
example : refusalProhibited true true true = false := rfl
example : refusalProhibited true false false = false := rfl

/- 原文
第五十三条　各级人民政府对无劳动能力、无生活来源、无法定赡养、抚养、扶养义务人或者法定赡养、抚养、扶养义务人不具有赡养、抚养、扶养能力的残疾人，应当分别纳入城乡居民最低生活保障、农村五保供养或者集中供养。
各级人民政府对靠父母或者其他亲属供养的成年重度残疾人，经本人或者其供养人申请可以单独纳入城乡居民最低生活保障范围。
各级人民政府对纳入最低生活保障范围的残疾人家庭，适当提高最低生活保障金。
-/

/- 成年重度残疾人单独纳入最低生活保障。靠父母或其他亲属供养的成年重度残疾人，经本人或其供养人申请，可以单独纳入城乡居民最低生活保障范围 -/
def mayBeIndividuallyIncluded (adult severeDisability supportedByRelative
    appliedPersonally appliedBySupporter : Bool) : Bool :=
  adult && severeDisability && supportedByRelative &&
    (appliedPersonally || appliedBySupporter)

theorem supporterApplicationQualifies (appliedPersonally : Bool) :
    mayBeIndividuallyIncluded true true true appliedPersonally true = true := by
  simp [mayBeIndividuallyIncluded]

example : mayBeIndividuallyIncluded true true true false true = true := rfl
example : mayBeIndividuallyIncluded true true true false false = false := rfl
example : mayBeIndividuallyIncluded true true false true false = false := rfl

end LocalLaw.«河北省».«本级».«河北省实施《中华人民共和国残疾人保障法》办法»
