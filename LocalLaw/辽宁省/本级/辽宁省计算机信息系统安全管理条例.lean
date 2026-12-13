import Std

/- 《辽宁省计算机信息系统安全管理条例》
辽宁省人民代表大会常务委员会 · 索引公布日 2013-09-27
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef01872ed4
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省计算机信息系统安全管理条例»

/- 原文
第二十五条　从事测评业务的机构违反本条例第十三条第二款、第三款规定的，由公安机关给予警告，责令限期改正。
-/

/- 全条。从事测评业务的机构违反第十三条第二款或第三款规定的，由公安机关给予警告并责令限期改正。 -/
inductive AssessmentRemedy where
  | warning
  | timeLimitedCorrection

def assessmentRemedyRequired (isAssessmentAgency violatesSecond violatesThird : Prop) :
    AssessmentRemedy → Prop
  | .warning => isAssessmentAgency ∧ (violatesSecond ∨ violatesThird)
  | .timeLimitedCorrection => isAssessmentAgency ∧ (violatesSecond ∨ violatesThird)

theorem assessmentAgencyCorrectionAndWarning (violatesSecond violatesThird : Prop)
    (violation : violatesSecond ∨ violatesThird) :
    assessmentRemedyRequired True violatesSecond violatesThird .warning ∧
    assessmentRemedyRequired True violatesSecond violatesThird .timeLimitedCorrection :=
  ⟨⟨trivial, violation⟩, ⟨trivial, violation⟩⟩

example : assessmentRemedyRequired True False True .timeLimitedCorrection :=
  ⟨trivial, Or.inr trivial⟩
example : ¬ assessmentRemedyRequired True False False .warning :=
  fun duty => duty.2.elim id id

/- 原文
第二十九条　公安机关和其他有关部门及其工作人员有下列情形之一的，对主管人员和直接责任人员给予行政处分；构成犯罪的，依法追究刑事责任：
（一）利用职权索取、收受贿赂，或者不履行法定职责的；
（二）泄露信息系统运营、使用单位或者个人的有关信息、资料及数据文件的；
（三）有其他徇私舞弊、玩忽职守、滥用职权行为的。
-/

/- 第一项、第三项及相应责任。列明的一般职务违法行为触发对主管人员和直接责任人员的行政处分；构成犯罪的依法追究刑事责任。 -/
structure OfficialMisconduct where
  usesOfficeForBribery : Prop
  omitsStatutoryDuty : Prop
  otherFavoritismOrNeglectOrAbuse : Prop
  constitutesCrime : Prop

def officialDisciplineRequired (matter : OfficialMisconduct) : Prop :=
  matter.usesOfficeForBribery ∨ matter.omitsStatutoryDuty ∨
    matter.otherFavoritismOrNeglectOrAbuse

def officialCriminalAccountabilityRequired (matter : OfficialMisconduct) : Prop :=
  officialDisciplineRequired matter ∧ matter.constitutesCrime

theorem officialMisconductCrimeRequiresOffense (matter : OfficialMisconduct)
    (duty : officialCriminalAccountabilityRequired matter) :
    officialDisciplineRequired matter ∧ matter.constitutesCrime := duty

example : officialDisciplineRequired ⟨False, True, False, False⟩ :=
  Or.inr (Or.inl trivial)
example : ¬ officialCriminalAccountabilityRequired ⟨False, True, False, False⟩ :=
  fun duty => duty.2

end LocalLaw.«辽宁省».«本级».«辽宁省计算机信息系统安全管理条例»
