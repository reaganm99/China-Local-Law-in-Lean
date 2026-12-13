import Std

/- 《乌鲁木齐市公共场所禁止吸烟规定》
乌鲁木齐市人民代表大会常务委员会 · 国家库快照版本 4028abcc6127779301612856d4091622
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612856d4091622
-/

namespace LocalLaw.«新疆维吾尔自治区».«乌鲁木齐市».«乌鲁木齐市公共场所禁止吸烟规定»

/- 原文
第二条　本市公共场所禁止吸烟工作实行"限定场所，单位负责，加强引导，严格管理"的原则。
-/

/- 禁烟工作原则。按限定场所、单位负责、加强引导和严格管理实施。 -/
inductive StatedprincipleItem where
  | unitResponsibility
  | limitedPlaces
  | guidance
  | strictManagement
  | universalPlaces

def statedPrinciple : StatedprincipleItem → Bool
  | .unitResponsibility => true
  | .limitedPlaces => true
  | .guidance => true
  | .strictManagement => true
  | .universalPlaces => false

theorem unitResponsibilityListed  : statedPrinciple .unitResponsibility = true := by
  rfl

example : statedPrinciple .strictManagement = true := by decide
example : statedPrinciple .universalPlaces = false := by decide

/- 原文
第六条　在禁止吸烟的公共场所，公民有权要求吸烟者停止吸烟，有权举报违反本规定的行为。
-/

/- 公民权利。在禁烟公共场所可以要求吸烟者停止吸烟，也可举报违规行为。 -/
inductive CitizenAction where
  | requestStop | reportViolation | imposeFine

def citizenMayAct (smokeFreePublicPlace : Bool) : CitizenAction → Bool
  | .requestStop => smokeFreePublicPlace
  | .reportViolation => smokeFreePublicPlace
  | .imposeFine => false

theorem citizenMayRequestAndReport  : citizenMayAct true .requestStop = true ∧ citizenMayAct true .reportViolation = true := by
  exact ⟨rfl, rfl⟩

example : citizenMayAct true .reportViolation = true := by decide
example : citizenMayAct false .requestStop = false := by decide

/- 原文
第九条　卫生行政主管机关对禁止吸烟公共场所的经营、管理单位做出行政处罚时，应出具统一制作的行政处罚决定书。卫生监督员及受卫生行政主管机关委托的卫生检查员依据本规定对在禁止吸烟的公共场所的吸烟者处罚时，应出具执法证件，并使用统一印制的罚款单据。
-/

/- 处罚凭证。处罚经营管理单位时须出具统一制作的处罚决定书；法定监督或受委托检查人员处罚吸烟者时须出具执法证件并使用统一罚款单据。 -/
-- 适用于本条所指行政机关对相应场所经营、管理单位作出处罚的案件。
def operatorPenaltyDocuments (decisionIssued uniformDecision : Bool) : Bool :=
  decisionIssued && uniformDecision

example : operatorPenaltyDocuments true true = true := rfl
example : operatorPenaltyDocuments false true = false := rfl

def smokerFineDocuments (credentials uniformReceipt : Bool) : Bool :=
  credentials && uniformReceipt

theorem smokerFineStillNeedsReceipt (receipt : Bool) : smokerFineDocuments true receipt = receipt := by
  rfl

example : smokerFineDocuments true true = true := by decide
example : smokerFineDocuments true false = false := by decide

end LocalLaw.«新疆维吾尔自治区».«乌鲁木齐市».«乌鲁木齐市公共场所禁止吸烟规定»
