import Std

/- 《浙江省知识产权保护和促进条例》
浙江省人民代表大会常务委员会 · 索引公布日 2022-09-29，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183e4b4edb74745
-/

namespace LocalLaw.«浙江省».«本级».«浙江省知识产权保护和促进条例»

/- 原文
第三十条　人民法院、人民检察院在办理知识产权案件时，应当对当事人采用电子存证技术收集、固定的相关证据，依法予以审查认定。
负有知识产权保护职责的部门在依法履行职责过程中取得的检验检测报告、鉴定意见、勘验笔录、现场笔录，除法律、法规另有规定外，其他行政机关、司法机关在履行知识产权保护职责范围内可以调用。
-/

/- 第二款所列履职材料的调用条件。其他行政机关、司法机关在履行知识产权保护职责范围内，可以调用依法履职取得的所列材料，但法律、法规另有规定的除外 -/
inductive ProtectionRecord where
  | inspectionReport
  | expertOpinion
  | inquestRecord
  | onSiteRecord
  | other

def ordinaryRecordUseAllowed (record : ProtectionRecord)
    (obtainedInLawfulProtectionDuties eligibleOtherAuthority withinProtectionDuties
      contraryProvision : Bool) : Bool :=
  let listed := match record with
    | .inspectionReport | .expertOpinion | .inquestRecord | .onSiteRecord => true
    | .other => false
  listed && obtainedInLawfulProtectionDuties && eligibleOtherAuthority &&
    withinProtectionDuties && !contraryProvision

theorem contraryProvisionBlocksOrdinaryUse (record : ProtectionRecord) :
    ordinaryRecordUseAllowed record true true true true = false := by
  cases record <;> decide

example : ordinaryRecordUseAllowed .expertOpinion true true true false = true := by decide
example : ordinaryRecordUseAllowed .expertOpinion true true false false = false := by decide
example : ordinaryRecordUseAllowed .other true true true false = false := by decide

/- 原文
第三十九条　知识产权权利人和利害关系人维护自身合法权益，应当遵守诚实信用原则，不得滥用权利。
知识产权投诉人、举报人在投诉、举报已处理完毕，且无新的事实和证据情况下，重复投诉、举报的，负有知识产权保护职责的部门可以不予受理。
-/

/- 第二款重复投诉、举报的受理裁量。投诉或举报已经处理完毕且无新事实和新证据时，知识产权保护职责部门可以不受理重复投诉、举报 -/
def repeatRefusalAllowed (handled repeated newFact newEvidence : Bool) : Bool :=
  handled && repeated && !(newFact || newEvidence)

theorem newMaterialBlocksRepeatRefusal (newFact newEvidence : Bool)
    (h : (newFact || newEvidence) = true) :
    repeatRefusalAllowed true true newFact newEvidence = false := by
  simp [repeatRefusalAllowed, h]

example : repeatRefusalAllowed true true false false = true := by decide
example : repeatRefusalAllowed true true false true = false := by decide
example : repeatRefusalAllowed false true false false = false := by decide

end LocalLaw.«浙江省».«本级».«浙江省知识产权保护和促进条例»
