import Std

/- 《阳泉市野外用火管理规定》
阳泉市人民代表大会常务委员会 · 索引公布日 2025-11-28，施行日 2025-12-01
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cbbdf0a152da4
-/

namespace LocalLaw.«山西省».«阳泉市».«阳泉市野外用火管理规定»

/- 原文
第七条　在森林、草原、林地及其边缘，禁止下列野外用火行为：
（一）燃放烟花爆竹、烧纸、焚香、点蜡等祭祀殡葬用火；
（二）吸烟、烤火、野炊、烧烤、火把照明、点放孔明灯、焚烧垃圾；
（三）烧灰积肥、烧荒燎堰、焚烧秸秆；
（四）法律、法规禁止的其他野外用火行为。
森林、草原、林地及其边缘的范围，市、县（区）人民政府根据本行政区域的实际情况划定，并向社会公布。
-/

/- 第二款的区域划定和公开职责。将市、县（区）人民政府作为区域划定职责主体，划定后向社会公布。 -/
inductive BoundaryAuthority where
  | municipalGovernment | countyOrDistrictGovernment | other

def isBoundaryAuthority : BoundaryAuthority → Bool
  | .municipalGovernment | .countyOrDistrictGovernment => true
  | .other => false

def mustPublishBoundary (authority : BoundaryAuthority) (designated : Bool) : Bool :=
  isBoundaryAuthority authority && designated

theorem designatedBoundaryRequiresPublication (authority : BoundaryAuthority)
    (eligible : isBoundaryAuthority authority = true) :
    mustPublishBoundary authority true = true := by
  simp [mustPublishBoundary, eligible]

example : mustPublishBoundary .countyOrDistrictGovernment true = true := by decide
example : mustPublishBoundary .other true = false := by decide
example : mustPublishBoundary .municipalGovernment false = false := by decide

/- 原文
第九条　工矿企业在森林、草原、林地及其边缘范围内进行生产作业，应当建立用火防火安全管理制度，做好责任范围内的防火工作。
-/

/- 工矿企业在法定范围内生产作业时的制度义务。工矿企业在条文指定范围内进行生产作业时应建立用火防火安全管理制度。 -/
def mustEstablishFireSafetySystem (industrialOrMining withinArea producing : Bool) :
    Bool :=
  industrialOrMining && withinArea && producing

theorem noProductionNoArticleNineTrigger (enterprise area : Bool) :
    mustEstablishFireSafetySystem enterprise area false = false := by
  simp [mustEstablishFireSafetySystem]

example : mustEstablishFireSafetySystem true true true = true := by decide
example : mustEstablishFireSafetySystem true false true = false := by decide
example : mustEstablishFireSafetySystem false true true = false := by decide

end LocalLaw.«山西省».«阳泉市».«阳泉市野外用火管理规定»


/- 《阳泉市野外用火管理规定》
阳泉市人民代表大会常务委员会 · 索引公布日 2025-11-28，施行日 2025-12-01
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cbbdf0a152da4
-/

namespace LocalLaw.«山西省».«阳泉市».«阳泉市野外用火管理规定».Extra12

/- 原文
第十二条　因防治病虫鼠害、冻害等特殊情形或者进行爆破、勘察、施工等活动，确需在森林、草原、林地及其边缘范围内用火的，应当依法办理批准手续，并按照要求采取防火措施。
-/

/- 例外野外用火审批。特殊情形或条列活动确需在森林草原林地或边缘用火须依法批准 -/
def outdoorFireApprovalRequired (coveredLandOrEdge specialCircumstance listedActivity useOfFireNecessary : Bool) : Bool :=
  coveredLandOrEdge && (specialCircumstance || listedActivity) && useOfFireNecessary

theorem outdoorFireApprovalRequiredBoundary :
    outdoorFireApprovalRequired true true true true = true ∧ outdoorFireApprovalRequired true true true false = false := by decide

example : outdoorFireApprovalRequired true true true true = true := by decide
example : outdoorFireApprovalRequired true true true false = false := by decide

end LocalLaw.«山西省».«阳泉市».«阳泉市野外用火管理规定».Extra12
