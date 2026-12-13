import Std

/- 《乌兰察布市见义勇为人员奖励和权益保障条例》
乌兰察布市人民代表大会常务委员会 · 索引公布日 2025-08-08，施行日 2025-10-01
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf5422724cfb
-/

namespace LocalLaw.«内蒙古自治区».«乌兰察布市».«乌兰察布市见义勇为人员奖励和权益保障条例»

/- 原文
第十八条　因见义勇为产生的医疗费、丧葬费和应当支付的其他费用按照下列顺序解决：
（一）由加害行为人承担；
（二）由受益单位、个人支付；
（三）由见义勇为人员所在单位支付或者暂付；
（四）由行为发生地的见义勇为基金会从见义勇为基金中支付。
暂付或者支付费用的单位或者个人有民事追偿权。
-/

/- 见义勇为相关费用的顺位。以各顺位能否解决费用为输入，按法定次序选择承担方。 -/
inductive ExpensePayer where
  | wrongdoer | beneficiary | workplace | fund
  deriving DecidableEq

def expensePayer (wrongdoer beneficiary workplace : Bool) : ExpensePayer :=
  if wrongdoer then .wrongdoer
  else if beneficiary then .beneficiary
  else if workplace then .workplace
  else .fund

theorem workplaceBeforeFund : expensePayer false false true = .workplace := rfl

example : expensePayer true true true = .wrongdoer := rfl
example : expensePayer false false false ≠ .workplace := by decide

/- 原文
第二十条　见义勇为人员负伤治疗期间的工资、福利待遇不得降低。
因见义勇为致残的，无其他法定事由、非经法定程序，用人单位不得解除劳动关系。
因见义勇为部分或者完全丧失劳动能力，符合社会救助条件的，按程序纳入社会救助范围。
-/

/- 因见义勇为致残后的劳动关系。仅形式化本条所列的解除限制，分别检查其他法定事由和法定程序。 -/
def passesDismissalRestriction (disabledByRescue lawfulGround lawfulProcedure : Bool) : Bool :=
  !disabledByRescue || (lawfulGround && lawfulProcedure)

theorem procedureRequiredForDisabledRescuer (ground : Bool) :
    passesDismissalRestriction true ground false = false := by
  cases ground <;> rfl

example : passesDismissalRestriction true true true = true := rfl
example : passesDismissalRestriction true false true = false := rfl

end LocalLaw.«内蒙古自治区».«乌兰察布市».«乌兰察布市见义勇为人员奖励和权益保障条例»


/- 《乌兰察布市见义勇为人员奖励和权益保障条例》
乌兰察布市人民代表大会常务委员会 · 索引公布日 2025-08-08，施行日 2025-10-01
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf5422724cfb
-/

namespace LocalLaw.«内蒙古自治区».«乌兰察布市».«乌兰察布市见义勇为人员奖励和权益保障条例».Extra3

/- 原文
第三条　见义勇为行为的确认、见义勇为人员的奖励和权益保障工作坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线，坚持公开、公正、及时，遵循精神鼓励、物质奖励、抚恤优待和社会保障相结合的原则。
-/

/- 工作原则。三类工作均须遵循所列领导、主线、程序和激励保障原则 -/
structure RecognitionPrinciples where
  partyLeadership : Bool
  communityAwareness : Bool
  openProcess : Bool
  fairProcess : Bool
  timely : Bool
  moralEncouragement : Bool
  materialReward : Bool
  preferentialCare : Bool
  socialSecurity : Bool

def followsRecognitionPrinciples (p : RecognitionPrinciples) : Prop :=
  p.partyLeadership = true ∧ p.communityAwareness = true ∧
  p.openProcess = true ∧ p.fairProcess = true ∧ p.timely = true ∧
  p.moralEncouragement = true ∧ p.materialReward = true ∧
  p.preferentialCare = true ∧ p.socialSecurity = true

theorem timelinessRequired {p : RecognitionPrinciples}
    (h : followsRecognitionPrinciples p) : p.timely = true :=
  h.2.2.2.2.1

example : followsRecognitionPrinciples ⟨true,true,true,true,true,true,true,true,true⟩ :=
  ⟨rfl,rfl,rfl,rfl,rfl,rfl,rfl,rfl,rfl⟩
example : ¬ followsRecognitionPrinciples ⟨true,true,true,true,false,true,true,true,true⟩ :=
  fun h => Bool.noConfusion (timelinessRequired h)

end LocalLaw.«内蒙古自治区».«乌兰察布市».«乌兰察布市见义勇为人员奖励和权益保障条例».Extra3
