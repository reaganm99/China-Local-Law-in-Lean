import Std

/- 《安顺市亚鲁王非物质文化遗产保护条例》
安顺市人民代表大会常务委员会 · 索引公布日 2026-08-04，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a060e3548040bc
-/

namespace LocalLaw.«贵州省».«安顺市».«安顺市亚鲁王非物质文化遗产保护条例»

/- 原文
第四条　亚鲁王非物质文化遗产保护和传承工作实行保护为主、抢救第一、合理利用、传承发展的方针，坚持政府主导、社会参与的原则，体现铸牢中华民族共同体意识和促进民族团结进步的要求，注重真实性和整体性。
-/

/- 保护传承方针。保护优先与抢救优先、合理利用、传承发展并行，政府主导并吸纳社会参与，体现共同体和民族团结要求，注重真实性与整体性。 -/
def article4 (protection rescue properUse transmission governmentLead participation communityConsciousness ethnicUnity authenticity integrity : Bool) : Bool :=
  protection && rescue && properUse && transmission && governmentLead && participation && communityConsciousness && ethnicUnity && authenticity && integrity

theorem heritagePolicyRequiresIntegrity (protection rescue properUse transmission governmentLead participation communityConsciousness ethnicUnity authenticity integrity : Bool)
    (h : article4 protection rescue properUse transmission governmentLead participation communityConsciousness ethnicUnity authenticity integrity = true) : integrity = true := by
  simp [article4, Bool.and_eq_true] at h
  exact h.2

example : article4 true true true true true true true true true true = true := by decide
example : article4 true true true true true true true true true false = false := by decide

/- 原文
第二十六条　县级以上人民政府有关部门对属于亚鲁王非物质文化遗产的古旧建（构）筑物、遗迹、遗址、山体等实物和场所，在不改变其原有风貌、文化内涵的前提下，可以创造条件向公众开放。
-/

/- 遗产实物和场所开放。县级以上政府有关部门在维持所属遗产实物和场所的原有风貌及文化内涵时，可以创造条件开放。 -/
def article26 (competentDepartment heritageProperty originalAppearance culturalMeaning : Bool) : Bool :=
  competentDepartment && heritageProperty && originalAppearance && culturalMeaning

theorem publicOpeningPreservesCulturalMeaning (competentDepartment heritageProperty originalAppearance culturalMeaning : Bool)
    (h : article26 competentDepartment heritageProperty originalAppearance culturalMeaning = true) : culturalMeaning = true := by
  simp [article26, Bool.and_eq_true] at h
  exact h.2

example : article26 true true true true = true := by decide
example : article26 true true true false = false := by decide

/- 原文
第二十八条　鼓励、支持与亚鲁王非物质文化遗产有关的故事、史诗、音乐、舞蹈、工艺美术、体育、游艺、绘画等进入中小学校园。
-/

/- 校园传承。在中小学校园内引入与亚鲁王非遗有关的故事、史诗、音乐等，属于鼓励支持的事项。 -/
def article28 (relatedHeritage activityOfCoveredKind primaryOrSecondarySchoolCampus : Bool) : Bool :=
  relatedHeritage && activityOfCoveredKind && primaryOrSecondarySchoolCampus

theorem schoolTransmissionRequiresCampus (relatedHeritage activityOfCoveredKind primaryOrSecondarySchoolCampus : Bool)
    (h : article28 relatedHeritage activityOfCoveredKind primaryOrSecondarySchoolCampus = true) : primaryOrSecondarySchoolCampus = true := by
  simp [article28, Bool.and_eq_true] at h
  exact h.2

example : article28 true true true = true := by decide
example : article28 true true false = false := by decide

/- 原文
第三十四条　县级以上人民政府非物质文化遗产主管部门和有关部门及其工作人员在亚鲁王非物质文化遗产保护传承工作中，违反本条例规定，滥用职权、玩忽职守、徇私舞弊，尚不构成犯罪的，依法给予处分。
-/

/- 行政处分。有关主管等部门及其工作人员违法履行保护传承职责并有法定失职行为，尚不构成犯罪的，依法处分。 -/
def article34 (coveredDepartmentOrStaff protectionOrTransmissionWork violatesRegulation coveredAbuseOrNeglect noncriminal : Bool) : Bool :=
  coveredDepartmentOrStaff && protectionOrTransmissionWork && violatesRegulation && coveredAbuseOrNeglect && noncriminal

theorem heritageDisciplineRequiresNoncriminalConduct (coveredDepartmentOrStaff protectionOrTransmissionWork violatesRegulation coveredAbuseOrNeglect noncriminal : Bool)
    (h : article34 coveredDepartmentOrStaff protectionOrTransmissionWork violatesRegulation coveredAbuseOrNeglect noncriminal = true) : noncriminal = true := by
  simp [article34, Bool.and_eq_true] at h
  exact h.2

example : article34 true true true true true = true := by decide
example : article34 true true true true false = false := by decide

/- 原文
第四十一条　本条例自2019年1月1日起施行。
-/

/- 原条文施行日期。用年月日整数编码核对原文起点。 -/
def article41 (date : Nat) : Bool := 20190101 ≤ date

theorem effectiveOnOriginalStart : article41 20190101 = true := by decide

example : article41 20190101 = true := by decide
example : article41 20181231 = false := by decide

end LocalLaw.«贵州省».«安顺市».«安顺市亚鲁王非物质文化遗产保护条例»
