import Std

/- 《朝阳市社会信用条例》
朝阳市人民代表大会常务委员会 · 索引公布日 2026-08-12，施行日 2026-09-01
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0bdb1983c7b3a
-/

namespace LocalLaw.«辽宁省».«朝阳市».«朝阳市社会信用条例»

/- 原文
第十八条　采集、归集自然人公共信用信息，应当以公民身份号码作为关联匹配的标识；没有公民身份号码的，以其他有效身份证件号码作为关联匹配的标识。
法人和非法人组织公共信用信息的采集、归集，应当以统一社会信用代码作为关联匹配的唯一标识。
-/

/- 公共信用信息匹配标识。自然人有公民身份号码时使用该号码，没有时使用其他有效身份证件号码。法人和非法人组织使用统一社会信用代码。 -/
inductive CreditSubject where
  | person (hasCitizenNumber : Bool)
  | legalPerson
  | unincorporatedOrganization

inductive CreditIdentifier where
  | citizenNumber
  | otherValidIdentityDocumentNumber
  | unifiedSocialCreditCode
  deriving DecidableEq

def matchingIdentifier : CreditSubject → CreditIdentifier
  | .person true => .citizenNumber
  | .person false => .otherValidIdentityDocumentNumber
  | .legalPerson | .unincorporatedOrganization => .unifiedSocialCreditCode

theorem naturalPersonWithoutCitizenNumber (hasNumber : Bool) (h : hasNumber = false) :
    matchingIdentifier (.person hasNumber) = .otherValidIdentityDocumentNumber := by
  simp [matchingIdentifier, h]

example : matchingIdentifier (.person false) = .otherValidIdentityDocumentNumber := by decide
example : matchingIdentifier (.person true) ≠ .otherValidIdentityDocumentNumber := by decide
example : matchingIdentifier .unincorporatedOrganization = .unifiedSocialCreditCode := by decide

/- 原文
第二十一条　有关部门和单位根据履行职责的需要，应当在下列事项中查询公共信用信息，使用信用服务：
（一）实施行政许可、行政检查、监督抽验和行政处罚裁量；
（二）政府采购、招标投标、资金和项目支持、国有土地使用权出让、科研管理等；
（三）国家工作人员招录、职务任用和晋升；
（四）人大代表、政协委员候选人人选资格审查；
（五）表彰奖励；
（六）法律、法规和国家规定的其他事项。
-/

/- 有关部门和单位履职。在需要履行职责且事项属于规定范围时，应当查询公共信用信息并使用信用服务。 -/
def creditDuty (neededForDuty listedMatter : Bool) : Bool :=
  neededForDuty && listedMatter

theorem creditDutyUnderOfficialNeed (neededForDuty listedMatter : Bool)
    (h : neededForDuty = true) :
    creditDuty neededForDuty listedMatter = listedMatter := by
  simp [creditDuty, h]

example : creditDuty true true = true := by decide
example : creditDuty false true = false := by decide
example : creditDuty true false = false := by decide

end LocalLaw.«辽宁省».«朝阳市».«朝阳市社会信用条例»
