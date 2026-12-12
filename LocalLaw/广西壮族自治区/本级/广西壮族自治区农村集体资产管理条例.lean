import Std

/- 《广西壮族自治区农村集体资产管理条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2010-09-29
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d479d0c0b
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区农村集体资产管理条例»

/- 原文
第十六条　通过有偿转让或者实行租赁、股份合作、联营及中外合资、中外合作等经营方式发生集体资产的所有权或者使用权变更时，必须由取得评估资格的机构进行资产评估，评估结果要按权属关系经集体经济组织成员大会或成员代表大会确认。
集体资产评估的结果，应当报县（市）农村经济经营管理机构备案。
4.  集体资产管理
-/

/- 通过所列经营方式发生集体资产权属变更。由具备资格的机构评估，评估结果按权属关系经成员大会或成员代表大会确认，并向县（市）农村经济经营管理机构备案。 -/
def assetTransferCompliant (coveredChange qualifiedAppraisal memberConfirmed delegateConfirmed filed : Bool) : Bool :=
  !coveredChange || (qualifiedAppraisal && (memberConfirmed || delegateConfirmed) && filed)

theorem article16_no_confirmation_fails (qualifiedAppraisal filed : Bool) :
    assetTransferCompliant true qualifiedAppraisal false false filed = false := by
  cases qualifiedAppraisal <;> cases filed <;> decide

example : assetTransferCompliant true true false true true = true := by decide
example : assetTransferCompliant true true true false false = false := by decide

/- 原文
第三十条　违反本条例第十六条、二十七条规定，未进行资产评估或者资产审计的，由县（市）农村经济经营管理机构责令限期改正，可并处以责任人200元以上1000元以下的罚款。
-/

/- 违反第十六条、第二十七条未评估或未审计的处理。对适用的未评估或未审计情形责令限期改正，对责任人可以并处二百至一千元罚款。 -/
def omittedAssessmentDisposition (correctionOrdered : Bool) (fineYuan : Option Nat) : Bool :=
  correctionOrdered && (match fineYuan with
    | none => true
    | some amount => decide (200 ≤ amount ∧ amount ≤ 1000))

theorem article30_requires_correction_without_fine :
    omittedAssessmentDisposition false none = false := by decide

example : omittedAssessmentDisposition true (some 200) = true := by decide
example : omittedAssessmentDisposition true (some 1000) = true := by decide
example : omittedAssessmentDisposition true (some 1001) = false := by decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区农村集体资产管理条例»
