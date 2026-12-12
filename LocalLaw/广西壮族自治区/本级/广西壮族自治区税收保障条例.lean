import Std

/- 《广西壮族自治区税收保障条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2024-03-28，施行日 2024-03-28
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef59fabc83660
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区税收保障条例»

/- 原文
第二十二条　登记部门办理不动产和车船等权属登记，应当要求申请人提交合法的完税凭证或者减免税证明；未按规定提交的，依法不予办理。
-/

/- 办理不动产及车船等权属登记的税务凭证。申请人应提交合法完税凭证或减免税证明，未按规定提交的依法不予办理。 -/
def ownershipTaxDocuments (validTaxReceipt validReliefCertificate : Bool) : Bool :=
  validTaxReceipt || validReliefCertificate

theorem taxDocumentAlternatives (certificate : Bool) :
    ownershipTaxDocuments false certificate = certificate := rfl

example : ownershipTaxDocuments false true = true := rfl
example : ownershipTaxDocuments false false = false := rfl

/- 原文
第二十四条　举办商业性演出、比赛、会展、商贸交流等活动的主办单位应当依法代征、代扣代缴税款，并自合同订立之日起十五日内将合同和收入分配方案等涉税信息报送活动举办地的主管税务机关。
-/

/- 商业性活动主办单位报送涉税信息的期限与收件机关。报送合同、收入分配方案等涉税信息应在合同订立之日起十五日内，收件机关为活动举办地的主管税务机关。 -/
def commercialEventReportComplies (elapsedDays : Nat) (correctAuthority : Bool) : Bool :=
  decide (elapsedDays ≤ 15) && correctAuthority

theorem reportingToWrongAuthorityFails (elapsedDays : Nat) :
    commercialEventReportComplies elapsedDays false = false := by
  simp [commercialEventReportComplies]

example : commercialEventReportComplies 15 true = true := by decide
example : commercialEventReportComplies 16 true = false := by decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区税收保障条例»
