import Std

/- 《宁夏回族自治区计算机信息系统安全保护条例》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2009-07-31，施行日 2009-10-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc20c30c6e
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区计算机信息系统安全保护条例»

/- 原文
第二十四条　  计算机信息系统安全等级测评机构和从事计算机信息系统安全保护工作的人员，应当保守用户秘密, 不得泄露用户信息，不得擅自占有、使用用户的信息资源。
-/

/- 用户秘密和信息资源权益。适用机构和人员须保守用户秘密，不得泄露用户信息或者擅自占有、使用用户的信息资源。 -/
def userInformationObligationsMet (assessmentInstitution protectionWorker preservesSecrets
    disclosesInformation unauthorizedPossession unauthorizedUse : Bool) : Bool :=
  !(assessmentInstitution || protectionWorker) ||
    (preservesSecrets && !disclosesInformation && !unauthorizedPossession && !unauthorizedUse)

theorem either_covered_role_triggers_user_protection
    (assessmentInstitution protectionWorker preservesSecrets disclosesInformation
      unauthorizedPossession unauthorizedUse : Bool)
    (covered : assessmentInstitution = true ∨ protectionWorker = true) :
    userInformationObligationsMet assessmentInstitution protectionWorker preservesSecrets
      disclosesInformation unauthorizedPossession unauthorizedUse = true ↔
      preservesSecrets = true ∧ disclosesInformation = false ∧
        unauthorizedPossession = false ∧ unauthorizedUse = false := by
  rcases covered with h | h
  · simp [userInformationObligationsMet, h, and_assoc]
  · simp [userInformationObligationsMet, h, and_assoc]

example : userInformationObligationsMet true false true false false false = true := by decide
example : userInformationObligationsMet false true true false false true = false := by decide

/- 原文
第三十一条　公民、法人和其他组织发现有危害计算机信息系统安全违法行为的，有权向公安机关举报。公安机关应当公布接受举报电子邮箱、电话等，并为举报人保守秘密。
-/

/- 举报权及举报人保密保障。公民、法人和其他组织发现条文所指违法行为，有权向公安机关举报；公安机关须公布举报联系方式，并为举报人保守秘密。 -/
inductive ReportingParty where
  | citizen
  | legalPerson
  | otherOrganization
  | outsideScope

def eligibleReportingParty : ReportingParty → Bool
  | .citizen | .legalPerson | .otherOrganization => true
  | .outsideScope => false

def mayReportToPublicSecurity (party : ReportingParty) (discoveredViolation : Bool) : Bool :=
  eligibleReportingParty party && discoveredViolation

def publicSecurityReportingDutiesMet (contactPublished secrecyPreserved : Bool) : Bool :=
  contactPublished && secrecyPreserved

theorem discovery_gives_eligible_reporter_reporting_right (party : ReportingParty) :
    mayReportToPublicSecurity party true = true ↔
      party = .citizen ∨ party = .legalPerson ∨ party = .otherOrganization := by
  cases party <;> simp [mayReportToPublicSecurity, eligibleReportingParty]

example : mayReportToPublicSecurity .otherOrganization true = true := by decide
example : mayReportToPublicSecurity .citizen false = false := by decide
example : publicSecurityReportingDutiesMet true true = true := by decide
example : publicSecurityReportingDutiesMet true false = false := by decide

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区计算机信息系统安全保护条例»
