import Std

/- 《福州市文明行为促进条例》
福州市人民代表大会常务委员会 · 索引公布日 2020-07-31，施行日 2020-10-01
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017424e1ea337481
-/

namespace LocalLaw.«福建省».«福州市».«福州市文明行为促进条例»

/- 原文
第三十三条　任何单位和个人都有权对不文明行为进行劝阻、制止。不文明行为人应当听从劝阻，不得打击报复劝阻人、制止人。
市、县（市、区）人民政府应当通过举报电话、邮箱、微信平台等，受理市民对不文明行为的举报、投诉，并对举报人、投诉人的信息予以保密。
-/

/- 第二款。市、县（市、区）人民政府应当受理市民对不文明行为的举报、投诉，并对举报人、投诉人的信息保密。 -/
inductive SubmissionKind where
  | report | complaint | other

def coveredSubmission (localGovernment resident uncivilConduct : Bool)
    (kind : SubmissionKind) : Bool :=
  localGovernment && resident && uncivilConduct &&
    (match kind with
     | .report | .complaint => true
     | .other => false)

def acceptanceRequired := coveredSubmission
def confidentialityRequired := coveredSubmission

theorem complaintTriggersAcceptanceAndConfidentiality
    (localGovernment resident uncivilConduct : Bool)
    (government : localGovernment = true) (citizen : resident = true)
    (conduct : uncivilConduct = true) :
    acceptanceRequired localGovernment resident uncivilConduct .complaint = true ∧
    confidentialityRequired localGovernment resident uncivilConduct .complaint = true := by
  simp [acceptanceRequired, confidentialityRequired, coveredSubmission,
    government, citizen, conduct]

example : confidentialityRequired true true true .report = true := by decide
example : acceptanceRequired true true false .complaint = false := by decide

/- 原文
第三十四条　违反本条例规定，实施不文明行为，情节严重或者社会影响恶劣的，相关行政主管部门可以将违法行为通过适当方式予以曝光，但是涉及个人隐私、国家秘密、商业秘密、未成年人个人信息以及法律、法规规定不得曝光的信息除外。
-/

/- 全条。违反本条例的不文明行为情节严重或社会影响恶劣时，相关行政主管部门可以通过适当方式曝光。涉及个人隐私、国家秘密、商业秘密、未成年人个人信息或法规禁止曝光的信息除外。 -/
def protectedInformation (privacy stateSecret tradeSecret minorInfo legallyBarred : Bool) :
    Bool :=
  privacy || stateSecret || tradeSecret || minorInfo || legallyBarred

def exposurePermitted (competentDepartment suitableMethod violation serious adverseImpact
    privacy stateSecret tradeSecret minorInfo legallyBarred : Bool) : Bool :=
  competentDepartment && suitableMethod && violation && (serious || adverseImpact) &&
    !(protectedInformation privacy stateSecret tradeSecret minorInfo legallyBarred)

theorem protectedInformationBlocksExposure
    (department suitable violation serious impact privacy state trade minor barred : Bool)
    (hasProtectedInformation : protectedInformation privacy state trade minor barred = true) :
    exposurePermitted department suitable violation serious impact privacy state trade minor barred =
      false := by
  simp [exposurePermitted, hasProtectedInformation]

example : exposurePermitted true true true false true false false false false false = true :=
  by decide
example : exposurePermitted true true true true true false false false true false = false :=
  by decide

/- 原文
第四十二条　有本条例第三十五条、第三十六条行为之一，拒不改正或者多次违反的，由有关行政主管部门在法律、法规规定的处罚幅度范围内从重处罚。
-/

/- 全条。有第三十五条或第三十六条所列行为且拒不改正或者多次违反的，由有关行政主管部门在法定幅度内从重处罚。 -/
def withinRangeAggravationRequired (article35 article36 refusal repeated : Bool) : Bool :=
  (article35 || article36) && (refusal || repeated)

theorem repeatedArticle36ViolationTriggersAggravation (article35 article36 refusal repeated : Bool)
    (trafficConduct : article36 = true) (repetition : repeated = true) :
    withinRangeAggravationRequired article35 article36 refusal repeated = true := by
  simp [withinRangeAggravationRequired, trafficConduct, repetition]

example : withinRangeAggravationRequired true false true false = true := by decide
example : withinRangeAggravationRequired false false true true = false := by decide

end LocalLaw.«福建省».«福州市».«福州市文明行为促进条例»
