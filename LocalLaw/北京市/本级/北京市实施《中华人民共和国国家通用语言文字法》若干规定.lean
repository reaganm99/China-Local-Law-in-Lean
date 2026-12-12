import Std

/-
《北京市实施《中华人民共和国国家通用语言文字法》若干规定》 · 2003年5月30日通过，2003年8月1日起施行
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280bdcb44c97
-/

namespace LocalLaw.«北京市».«通用语言文字»

/- 原文
第九条　本市各有关部门新录（聘）用以普通话作为工作语言的播音员、节目主持人和影视话剧演员、教师、国家机关工作人员时，应当进行普通话水平测试，达到国家规定的等级标准。
-/

-- 本市有关部门新录（聘）用第九条列明的岗位人员时，判断本条的测试和等级要求。
@[reducible]
def appointmentMeetsLanguageRequirement (mandarinWorkLanguage tested meetsNationalGrade : Bool) : Prop :=
  mandarinWorkLanguage = true → tested = true ∧ meetsNationalGrade = true

theorem mandarinWorkLanguageRequiresTestAndStandard (tested meetsNationalGrade : Bool) :
    appointmentMeetsLanguageRequirement true tested meetsNationalGrade ↔
      tested = true ∧ meetsNationalGrade = true := by
  simp [appointmentMeetsLanguageRequirement]

example : appointmentMeetsLanguageRequirement true true true := by decide
example : ¬ appointmentMeetsLanguageRequirement true true false := by decide
example : ¬ appointmentMeetsLanguageRequirement true false true := by decide
example : appointmentMeetsLanguageRequirement false false false := by decide

/- 原文
第十二条　本市公共场所使用的题词和招牌中的手书字，提倡使用规范汉字。

本市山川、河流等地名标志，行政区划名称标志，居民地名称以及路名、街名、站名、桥名、建筑物名称标志，名胜古迹、纪念地、游览地标志等公共场所的设施用字应当使用规范汉字。

违反第二款规定的，由有关行政部门责令改正；拒不改正的，予以警告，并督促其限期改正。
-/

-- 仅判断第三款的警告与督促限期改正，违反第二款时的责令改正独立适用。
@[reducible]
def warningAndTimedCorrection (facilityTextViolation refusalToCorrect : Bool) : Prop :=
  facilityTextViolation = true ∧ refusalToCorrect = true

theorem warningRequiresViolationAndRefusal {violation refusal : Bool}
    (h : warningAndTimedCorrection violation refusal) :
    violation = true ∧ refusal = true := h

example : warningAndTimedCorrection true true := by decide
example : ¬ warningAndTimedCorrection true false := by decide
example : ¬ warningAndTimedCorrection false true := by decide

/- 原文
第十五条　以普通话作为工作语言的岗位，其工作人员应当在工作中坚持使用普通话。违反规定的，由所在单位对其进行批评教育，责令改正。
-/

-- 仅判断所在单位批评教育并责令改正的触发条件。
@[reducible]
def employerMustEducateAndOrderCorrection (mandarinWorkLanguage usesMandarinAtWork : Bool) : Prop :=
  mandarinWorkLanguage = true ∧ usesMandarinAtWork = false

theorem nonuseTriggersEmployerAction (usesMandarinAtWork : Bool) :
    employerMustEducateAndOrderCorrection true usesMandarinAtWork ↔
      usesMandarinAtWork = false := by
  simp [employerMustEducateAndOrderCorrection]

example : employerMustEducateAndOrderCorrection true false := by decide
example : ¬ employerMustEducateAndOrderCorrection true true := by decide
example : ¬ employerMustEducateAndOrderCorrection false false := by decide

end LocalLaw.«北京市».«通用语言文字»
