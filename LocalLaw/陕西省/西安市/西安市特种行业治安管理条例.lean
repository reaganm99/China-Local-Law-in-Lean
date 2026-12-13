import Std

/- 《西安市特种行业治安管理条例》
西安市人民代表大会常务委员会 · 索引公布日 2025-12-16，施行日 2025-12-16
https://flk.npc.gov.cn/detail?id=ff8081819e20a843019e4347f0c87f4e
-/

namespace LocalLaw.«陕西省».«西安市».«西安市特种行业治安管理条例»

/- 原文
第七条　任何单位和个人发现违反特种行业治安管理规定的行为，有权向公安机关举报，公安机关接到举报后应当及时处理。
-/

/- 举报权及公安机关处理义务。单位和个人发现违反规定的行为可以向公安机关举报，公安机关收到举报后负有及时处理义务。 -/
inductive Reporter where
  | unit
  | individual

def reportingRight (reporter : Reporter) (discoveredViolation : Bool) : Bool :=
  match reporter with
  | .unit | .individual => discoveredViolation

def timelyHandlingRequired (receivedReport : Bool) : Prop :=
  receivedReport = true

theorem individualReportAndHandlingDuty :
    reportingRight .individual true = true ∧ timelyHandlingRequired true :=
  ⟨rfl, rfl⟩

example : reportingRight .unit true = true := rfl
example : ¬ timelyHandlingRequired false := by simp [timelyHandlingRequired]

/- 原文
第二十一条　典当业经营者收当、续当、赎当实行查验登记和保管制度，如实登记承接物品的名称、数量、规格等信息，并实时向公安机关特种行业治安管理信息系统传输。
典当业经营者不得收当国家明令禁止流通的财物。
-/

/- 典当经营中的登记管理与收当限制。典当经营者在收当、续当、赎当时须落实查验登记和保管制度，并如实记录物品信息。国家明令禁止流通的财物不得收当。 -/
inductive PawnActivity where
  | intake
  | renewal
  | redemption
  | other

def verificationRecordAndCustodyRequired (pawnOperator : Bool) (activity : PawnActivity) : Bool :=
  pawnOperator && match activity with
    | .intake | .renewal | .redemption => true
    | .other => false

def intakeProhibited (pawnOperator circulationExpresslyProhibited : Bool) : Bool :=
  pawnOperator && circulationExpresslyProhibited

theorem intakeDutiesAndCirculationBan :
    verificationRecordAndCustodyRequired true .intake = true ∧ intakeProhibited true true = true :=
  ⟨rfl, rfl⟩

example : verificationRecordAndCustodyRequired true .renewal = true := rfl
example : verificationRecordAndCustodyRequired true .other = false := rfl
example : intakeProhibited true false = false := rfl

/- 原文
第二十九条　公安机关开展治安检查和查办案件，应当避免干扰经营者正常经营活动，依法保护个人隐私、商业信誉和商业秘密。
-/

/- 公安机关检查及查办案件中的经营与权益保护。公安机关开展治安检查和查办案件时，应避免干扰正常经营活动，并依法保护个人隐私、商业信誉和商业秘密。 -/
inductive PoliceActivity where
  | publicOrderInspection
  | caseHandling
  | other

def operatorProtectionsRequired (publicSecurityOrgan : Bool) (activity : PoliceActivity) : Bool :=
  publicSecurityOrgan && match activity with
    | .publicOrderInspection | .caseHandling => true
    | .other => false

theorem caseHandlingTriggersProtections :
    operatorProtectionsRequired true .caseHandling = true := rfl

example : operatorProtectionsRequired true .publicOrderInspection = true := rfl
example : operatorProtectionsRequired true .other = false := rfl

end LocalLaw.«陕西省».«西安市».«西安市特种行业治安管理条例»
