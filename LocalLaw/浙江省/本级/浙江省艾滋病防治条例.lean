import Std

/- 《浙江省艾滋病防治条例》
浙江省人民代表大会常务委员会 · 索引公布日 2020-11-27，施行日 2020-11-27
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017684388200039d
-/

namespace LocalLaw.«浙江省».«本级».«浙江省艾滋病防治条例»

/- 原文
第四十一条　任何单位和个人不得歧视艾滋病病毒感染者和艾滋病病人及其亲属，不得侵犯、剥夺其依法享有的医疗卫生服务、劳动就业、社会保障、婚姻、学习和参加社会活动等权益。
任何单位和个人应当依法为艾滋病病毒感染者和艾滋病病人保密。未经本人或者其监护人同意，任何单位和个人不得向社会公开其本人及其家属的姓名、住址、工作单位、肖像、病史资料以及其他可能推断出其具体身份的信息。
-/

/- 第一款的平等权益保障与第二款的身份信息公开限制。禁止歧视及侵犯、剥夺依法享有的权益；本人和监护人均未同意时，禁止向社会公开可识别信息 -/
def respectsArticle41 (discriminates harmsLawfulRights publiclyIdentifies
    personConsents guardianConsents : Bool) : Prop :=
  discriminates = false ∧ harmsLawfulRights = false ∧
    ((personConsents = false ∧ guardianConsents = false) → publiclyIdentifies = false)

theorem identity_disclosure_forbidden_without_consent
    {discriminates harmsLawfulRights publiclyIdentifies personConsents guardianConsents : Bool}
    (complies : respectsArticle41 discriminates harmsLawfulRights publiclyIdentifies
      personConsents guardianConsents)
    (personDeclines : personConsents = false) (guardianDeclines : guardianConsents = false) :
    discriminates = false ∧ harmsLawfulRights = false ∧ publiclyIdentifies = false :=
  ⟨complies.1, complies.2.1, complies.2.2 ⟨personDeclines, guardianDeclines⟩⟩

example : respectsArticle41 false false false false false := by simp [respectsArticle41]
example : ¬ respectsArticle41 false false true false false := by simp [respectsArticle41]

/- 原文
第四十七条　对本省生活困难的艾滋病病毒感染者、艾滋病病人的未成年子女和感染艾滋病病毒的未成年人实行免费接受基础教育制度。
教育主管部门应当对前款规定的对象，学前教育阶段免保育费，义务教育阶段免学杂费、课本作业本费、住宿费，高中教育阶段免学费、代管费和住宿费。
-/

/- 第二款所列适用对象按教育阶段的费用减免。教育主管部门对前款对象分别免除学前保育费、义务教育三类费用及高中三类费用 -/
inductive EducationStage where
  | preschool | compulsory | highSchool

inductive EducationFee where
  | childcare | tuitionAndMiscellaneous | booksAndWorkbooks | accommodation | tuition | agencyFee

def mustWaiveEducationFee (eligible : Bool) (stage : EducationStage)
    (fee : EducationFee) : Bool :=
  eligible && (match stage, fee with
    | .preschool, .childcare => true
    | .compulsory, .tuitionAndMiscellaneous | .compulsory, .booksAndWorkbooks
    | .compulsory, .accommodation => true
    | .highSchool, .tuition | .highSchool, .agencyFee | .highSchool, .accommodation => true
    | _, _ => false)

theorem compulsory_education_fees_are_waived {eligible : Bool}
    (qualifies : eligible = true) :
    mustWaiveEducationFee eligible .compulsory .tuitionAndMiscellaneous = true ∧
    mustWaiveEducationFee eligible .compulsory .booksAndWorkbooks = true ∧
    mustWaiveEducationFee eligible .compulsory .accommodation = true := by
  subst eligible
  decide

example : mustWaiveEducationFee true .preschool .childcare = true := by decide
example : mustWaiveEducationFee false .compulsory .accommodation = false := by decide

end LocalLaw.«浙江省».«本级».«浙江省艾滋病防治条例»
