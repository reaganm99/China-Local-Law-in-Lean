import Std

/- 《安康市12345政务服务便民热线条例》
安康市人民代表大会常务委员会 · 索引公布日 2025-12-02，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b215593a7647a
-/

namespace LocalLaw.«陕西省».«安康市».«安康市12345政务服务便民热线条例»

/- 原文
第十一条　12345热线受理经济调节、市场监管、社会管理、公共服务、民生事务、生态环境保护等领域的咨询、求助、投诉、举报和意见建议等各类非紧急事项。
-/

/- 热线受理。以非紧急性、事项领域和诉求类型认定本条所列受理范围。 -/
def listedIntake (emergency listedDomain listedRequest : Bool) : Bool :=
  !emergency && listedDomain && listedRequest

theorem listedConsultationAccepted : listedIntake false true true = true := by decide

example : listedIntake true true true = false := by decide
example : listedIntake false false true = false := by decide

/- 原文
第十九条　除110、119、120、122等服务热线处理事项外，涉及人身安全、财产安全、公共安全等紧急事项的诉求，接线人员应当先行向相关单位电话预警，再派发诉求工单，承办单位应当快速妥善处置。
-/

/- 紧急诉求转办的衔接。专门服务热线处理的事项除外。其余符合本条条件的紧急诉求，承办单位须快速妥善处置，接线环节须满足电话预警先于派单。 -/
def article19Applies (specialHotline emergencySafetyRequest : Bool) : Bool :=
  !specialHotline && emergencySafetyRequest

def emergencyReferralCompliant (warning dispatch : Nat) (promptProperHandling : Bool) : Bool :=
  decide (warning < dispatch) && promptProperHandling

theorem simultaneousWarningFails (t : Nat) :
    emergencyReferralCompliant t t true = false := by
  simp [emergencyReferralCompliant]

example : article19Applies true true = false := by decide
example : article19Applies false true = true ∧ emergencyReferralCompliant 1 2 true = true := by decide
example : emergencyReferralCompliant 1 2 false = false := by decide

/- 原文
第二十二条　服务对象对其提出并且被受理的诉求事项办理进度和办理结果享有知情权，但依照法律法规及有关规定涉及国家秘密、工作秘密、商业秘密和个人隐私的除外。
-/

/- 进度及结果知情权。本人提出且被受理的诉求，办理进度和结果均适用知情权，依规定涉及四类保密或隐私事项的除外。 -/
def intakeDisclosure (own accepted stateSecret workSecret tradeSecret privacy : Bool) : Bool :=
  own && accepted && !(stateSecret || workSecret || tradeSecret || privacy)

theorem privacyException :
    intakeDisclosure true true false false false true = false := by decide

example : intakeDisclosure true true false false false false = true := by decide
example : intakeDisclosure true false false false false false = false := by decide

end LocalLaw.«陕西省».«安康市».«安康市12345政务服务便民热线条例»
