import Std

/- 《红河哈尼族彝族自治州留守儿童关爱保护条例》
红河哈尼族彝族自治州人民代表大会常务委员会 · 索引公布日 2025-08-01，施行日 2025-09-01
https://flk.npc.gov.cn/detail?id=ff808181987f0d79019898266eba0cca
-/

namespace LocalLaw.«云南省».«红河哈尼族彝族自治州».«红河哈尼族彝族自治州留守儿童关爱保护条例»

/- 原文
第九条　留守儿童的父母应当依法委托具有照护能力的完全民事行为能力人代为照护留守儿童，并及时将委托照护情况及务工地点、联系方式等信息告知留守儿童所在学校、幼儿园和实际居住地的村（居）民委员会。
被委托人应当对留守儿童依法履行照护职责，为留守儿童提供生活、健康、情感、安全等方面的照护，不得让留守儿童脱离照护单独生活，不得侵害留守儿童的合法权益。
-/

/- 第一款受托人资格与告知。父母应当依法委托具有照护能力的完全民事行为能力人，并及时告知就读学校或幼儿园及实际居住地村（居）民委员会相关信息。 -/
def delegatedCareChecks
    (fullCivilCapacity careCapability timelySchoolNotice timelyResidenceNotice : Bool) : Bool :=
  fullCivilCapacity && careCapability && timelySchoolNotice && timelyResidenceNotice

theorem delegatedCareRequiresLocalNotice
    (capacity capability schoolNotice : Bool) :
    delegatedCareChecks capacity capability schoolNotice false = false := by
  simp [delegatedCareChecks]

example : delegatedCareChecks true true true true = true := by decide
example : delegatedCareChecks false true true true = false := by decide

/- 原文
第二十一条　鼓励外出务工的父母携带未成年子女共同生活或者一方留家照料。
携带适龄未成年子女跨县域务工的，务工地县级人民政府应当在入园、入学等方面予以保障。
-/

/- 第二款务工地入园入学保障。携带适龄未成年子女跨县域务工的，务工地县级人民政府应当在入园、入学等方面予以保障。 -/
def destinationCountyEducationDuty (crossCountyWork accompanied eligibleMinor : Bool) : Bool :=
  crossCountyWork && accompanied && eligibleMinor

theorem accompaniedCrossCountyWorkTriggersEducationGuarantee
    (crossCountyWork accompanied eligibleMinor : Bool)
    (crosses : crossCountyWork = true) (travels : accompanied = true)
    (eligible : eligibleMinor = true) :
    destinationCountyEducationDuty crossCountyWork accompanied eligibleMinor = true := by
  simp [destinationCountyEducationDuty, crosses, travels, eligible]

example : destinationCountyEducationDuty true true true = true := by decide
example : destinationCountyEducationDuty true false true = false := by decide

end LocalLaw.«云南省».«红河哈尼族彝族自治州».«红河哈尼族彝族自治州留守儿童关爱保护条例»
