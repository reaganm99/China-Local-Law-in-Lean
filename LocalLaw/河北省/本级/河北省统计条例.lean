import Std

/- 《河北省统计条例》
河北省人民代表大会常务委员会 · 索引公布日 2025-07-29，施行日 2025-07-29
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e93c6839312f
-/

namespace LocalLaw.«河北省».«本级».«河北省统计条例»

/- 原文
第十五条　统计调查对象应当按照规定提供统计资料。国家机关、企业事业单位或者其他组织作为统计调查对象的，应当由填报人员、统计负责人和单位负责人在统计资料上签字，并加盖公章；个人或者个体工商户作为统计调查对象的，应当由本人在统计资料上签字。统计调查制度规定不需要签字、加盖公章的除外。
统计调查对象使用网络提供统计资料的，按照国家有关规定执行。
-/

/- 非网络报送的签字和盖章要求。制度无豁免时，单位需三类人员签字并盖章，个人和个体工商户需本人签字 -/
inductive FilingParty where
  | organization
  | individualOrSoleProprietor

def filingAuthentication (party : FilingParty) (signatureExempt sealExempt
    reporterSigned statisticsLeadSigned unitLeadSigned sealed selfSigned : Bool) : Bool :=
  match party with
  | .organization =>
      (signatureExempt || (reporterSigned && statisticsLeadSigned && unitLeadSigned)) &&
        (sealExempt || sealed)
  | .individualOrSoleProprietor => signatureExempt || selfSigned

theorem organizationWithoutSealFails (signatureExempt reporterSigned statisticsLeadSigned
    unitLeadSigned selfSigned : Bool) :
    filingAuthentication .organization signatureExempt false reporterSigned
      statisticsLeadSigned unitLeadSigned false selfSigned = false := by
  simp [filingAuthentication]

example : filingAuthentication .organization false false true true true true false = true := by
  decide

example : filingAuthentication .organization false false true false true true true = false := by
  decide

example : filingAuthentication .individualOrSoleProprietor false false true true true true false =
    false := by decide

example : filingAuthentication .individualOrSoleProprietor true false false false false false false =
    true := by decide

/- 原文
第十九条　县级以上人民政府统计机构和有关部门根据统计工作需要，可以通过合作开发、购买服务等方式，获取社会信息资源，但不得损害社会信息资源涉及的第三方权益。
-/

/- 县级以上统计机构及有关部门获取社会信息资源。以统计工作需要为前提，获取不得损害涉及的第三方权益 -/
def socialResourceAcquisitionAllowed (eligibleAuthority neededForStatistics
    harmsThirdPartyRights : Bool) : Bool :=
  eligibleAuthority && neededForStatistics && !harmsThirdPartyRights

theorem thirdPartyHarmBarsAcquisition (eligibleAuthority neededForStatistics : Bool) :
    socialResourceAcquisitionAllowed eligibleAuthority neededForStatistics true = false := by
  simp [socialResourceAcquisitionAllowed]

example : socialResourceAcquisitionAllowed true true false = true := by decide

example : socialResourceAcquisitionAllowed true false false = false := by decide

end LocalLaw.«河北省».«本级».«河北省统计条例»
