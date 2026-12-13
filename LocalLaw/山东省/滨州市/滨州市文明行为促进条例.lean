import Std

/- 《滨州市文明行为促进条例》
滨州市人民代表大会常务委员会 · 索引公布日 2017-07-31，施行日 2017-10-01
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163fbe775925987
-/

namespace LocalLaw.«山东省».«滨州市».«滨州市文明行为促进条例»

/- 原文
第三十五条　工商、食品药品监管、质量监督、物价、商务、旅游等部门应当各负其责，加强工作协调配合，加强合法、诚信经营宣传，依法高效处理纠纷，制止不文明经营行为，依法查处欺诈消费者等违法经营行为。
-/

/- 部门职责。有关部门按职责分工依法处理纠纷，制止不文明经营行为并依法查处违法经营行为。 -/
structure BusinessResponse where
  handleDispute : Bool
  stopUncivilConduct : Bool
  investigateViolation : Bool
  deriving DecidableEq

def businessResponse (inRemit dispute uncivil violation : Bool) : BusinessResponse :=
  ⟨inRemit && dispute, inRemit && uncivil, inRemit && violation⟩

theorem businessViolationInvestigationIndependentOfDispute (dispute uncivil : Bool) :
    (businessResponse true dispute uncivil true).investigateViolation = true := rfl

example : businessResponse true true false true = ⟨true, false, true⟩ := by decide
example : businessResponse false true true true = ⟨false, false, false⟩ := by decide

/- 原文
第四十九条　行政执法部门应当将违反本条例规定、情节恶劣、社会影响较大、拒不执行行政处罚决定的行为，作为当事人个人信用信息录入公共信用信息平台。
-/

/- 法律责任。违反本条例且情节恶劣、社会影响较大、拒不执行行政处罚决定的，行政执法部门应当录入个人信用信息。 -/
def mustRecordCreditInformation (violation serious substantialImpact refusedExecution : Bool) : Bool :=
  violation && serious && substantialImpact && refusedExecution

theorem creditEntryRequiresRefusal (violation serious substantialImpact : Bool) :
    mustRecordCreditInformation violation serious substantialImpact false = false := by
  simp [mustRecordCreditInformation]

example : mustRecordCreditInformation true true true true = true := by decide
example : mustRecordCreditInformation true true false true = false := by decide

end LocalLaw.«山东省».«滨州市».«滨州市文明行为促进条例»
