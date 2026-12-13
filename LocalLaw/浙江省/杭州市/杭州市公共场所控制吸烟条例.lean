import Std

/- 《杭州市公共场所控制吸烟条例》
杭州市人民代表大会常务委员会 · 索引公布日 2018-10-20，施行日 2019-01-01
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae1301670727af52145f
-/

namespace LocalLaw.«浙江省».«杭州市».«杭州市公共场所控制吸烟条例»

/- 原文
第十一条　禁止吸烟标识应当清晰，其内容包括禁止吸烟的图形警示标识、违法吸烟的法律责任、投诉举报电话号码等。
卫生行政部门负责制定禁止吸烟标识制作标准及其张贴要求。
-/

/- 禁止吸烟标识的清晰度及明列内容。标识应清晰并具备禁烟图形警示、违法吸烟法律责任及投诉举报电话号码 -/
def requiredSignDetails (clear graphic liability complaintNumber : Bool) : Bool :=
  clear && graphic && liability && complaintNumber

theorem signFailsWithoutComplaintNumber (clear graphic liability : Bool) :
    requiredSignDetails clear graphic liability false = false := by
  simp [requiredSignDetails]

example : requiredSignDetails true true true true = true := by decide
example : requiredSignDetails true false true true = false := by decide

/- 原文
第三十四条　本条例下列用语的含义是：
吸烟是指吸入、呼出烟草的烟雾或有害电子烟气雾，以及持有点燃的烟草制品的行为。
室内是指有顶部遮蔽且四周封闭总面积达百分之五十以上的建筑物、构筑物内的所有空间。
-/

/- 室内的定义。建筑物或构筑物内的空间须有顶部遮蔽，且四周封闭面积比例至少为百分之五十 -/
def indoorSpace (inBuildingOrStructure roofCover : Bool)
    (enclosedArea totalSurroundingArea : Nat) : Prop :=
  inBuildingOrStructure = true ∧ roofCover = true ∧
  0 < totalSurroundingArea ∧ enclosedArea ≤ totalSurroundingArea ∧
  totalSurroundingArea ≤ 2 * enclosedArea

theorem halfEnclosedWithRoofQualifies (enclosed total : Nat)
    (positive : 0 < total) (half : total = 2 * enclosed) :
    indoorSpace true true enclosed total := by
  unfold indoorSpace
  exact ⟨rfl, rfl, positive, by omega, by omega⟩

example : indoorSpace true true 50 100 := by unfold indoorSpace; decide
example : ¬ indoorSpace true true 49 100 := by unfold indoorSpace; decide
example : ¬ indoorSpace true false 80 100 := by unfold indoorSpace; decide

end LocalLaw.«浙江省».«杭州市».«杭州市公共场所控制吸烟条例»


/- 《杭州市公共场所控制吸烟条例》
杭州市人民代表大会常务委员会 · 索引公布日 2018-10-20，施行日 2019-01-01
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae1301670727af52145f
-/

namespace LocalLaw.«浙江省».«杭州市».«杭州市公共场所控制吸烟条例».Extra3

/- 原文
第三条　本市公共场所控制吸烟监督管理活动遵循限定场所、加强引导、严格管理，个人自律、单位负责、社会监督的原则。
-/

/- 监督管理原则。将限定场所、加强引导、严格管理与个人自律、单位负责、社会监督列为监督管理原则 -/
def coversManagementPrinciples
    (limitedPlaces guidance strictManagement selfDiscipline unitResponsibility socialOversight : Bool) :
    Bool :=
  limitedPlaces && guidance && strictManagement && selfDiscipline &&
    unitResponsibility && socialOversight

theorem socialOversightRequired (a b c d e : Bool) :
    coversManagementPrinciples a b c d e false = false := by
  simp [coversManagementPrinciples]

example : coversManagementPrinciples true true true true true true = true := by decide
example : coversManagementPrinciples true true false true true true = false := by decide

/- 原文
第九条　在本条例规定的禁止吸烟场所或者区域内，任何人不得吸烟。
-/

/- 法定禁烟范围。任何人在本条例规定的禁烟场所或区域内吸烟均触发本条禁止 -/
def violatesSmokingBan (inStatutoryNonsmokingPlace inStatutoryNonsmokingArea isSmoking : Bool) :
    Bool :=
  (inStatutoryNonsmokingPlace || inStatutoryNonsmokingArea) && isSmoking

theorem smokingInDesignatedAreaProhibited (inPlace : Bool) :
    violatesSmokingBan inPlace true true = true := by simp [violatesSmokingBan]

example : violatesSmokingBan true false true = true := by decide
example : violatesSmokingBan true true false = false := by decide

/- 原文
第十六条　国家机关、社会团体、企事业单位等可以根据实际情况，确定本条例规定以外的本单位工作、休息等场所为禁止吸烟区域，设立控烟监督员，做好相关引导和管理工作。
-/

/- 单位自定禁烟区域。有关单位可按实际情况就法规规定范围以外的本单位场所增设禁烟区域，并设置监督员和落实引导管理 -/
def withinAdditionalDesignationPower (ownPlace alreadyStatutory basedOnActualConditions : Bool) :
    Bool :=
  ownPlace && !alreadyStatutory && basedOnActualConditions

def implementsAddedDesignation (supervisor guidance management : Bool) : Bool :=
  supervisor && guidance && management

theorem existingStatutoryAreaExcluded (ownPlace actualConditions : Bool) :
    withinAdditionalDesignationPower ownPlace true actualConditions = false := by
  simp [withinAdditionalDesignationPower]

example : withinAdditionalDesignationPower true false true = true := by decide
example : withinAdditionalDesignationPower false false true = false := by decide
example : implementsAddedDesignation true true true = true := by decide
example : implementsAddedDesignation false true true = false := by decide

/- 原文
第十八条　每年5月31日的"世界无烟日",鼓励烟草制品经营者停止销售烟草制品一天。
鼓励吸烟者在"世界无烟日"停止吸烟一天。
-/

/- 世界无烟日倡导。每年五月三十一日倡导烟草制品经营者停售一天，并倡导吸烟者停吸一天 -/
inductive SmokeFreeDayRole where
  | tobaccoSeller | smoker

inductive SmokeFreeDayAction where
  | pauseSales | refrainFromSmoking

def encouragedAction (month day : Nat) (role : SmokeFreeDayRole) :
    Option SmokeFreeDayAction :=
  if month == 5 && day == 31 then
    match role with
    | .tobaccoSeller => some .pauseSales
    | .smoker => some .refrainFromSmoking
  else none

theorem encouragementOnMay31 :
    encouragedAction 5 31 .tobaccoSeller = some .pauseSales ∧
      encouragedAction 5 31 .smoker = some .refrainFromSmoking := by
  exact ⟨rfl, rfl⟩

example : encouragedAction 5 31 .smoker = some .refrainFromSmoking := by rfl
example : encouragedAction 5 30 .tobaccoSeller = none := by rfl

/- 原文
第二十四条　"12345"市长公开电话统一受理有关控制吸烟的咨询、投诉举报，有关控烟监管部门应当依据职责及时处理。
控烟监管部门应当运用信息化监控手段加强控制吸烟监督管理。
-/

/- 咨询、投诉与举报的受理处理。12345统一受理控烟咨询、投诉举报，相关监管部门依职责及时处理，并运用信息化手段加强监管 -/
inductive SmokingControlContact where
  | consultation | complaint | report | unrelated

def receivedBy12345 : SmokingControlContact → Bool
  | .consultation | .complaint | .report => true
  | .unrelated => false

def timelyHandlingRequired (contact : SmokingControlContact) (withinDepartmentRemit : Bool) :
    Bool :=
  receivedBy12345 contact && withinDepartmentRemit

def oversightDutyCovered (usesInformationSystems strengthensOversight : Bool) : Bool :=
  usesInformationSystems && strengthensOversight

theorem consultationReceivedCentrally (withinRemit : Bool) :
    receivedBy12345 .consultation = true ∧
      timelyHandlingRequired .consultation withinRemit = withinRemit := by
  exact ⟨rfl, rfl⟩

example : timelyHandlingRequired .report true = true := by decide
example : timelyHandlingRequired .complaint false = false := by decide
example : oversightDutyCovered true true = true := by decide
example : oversightDutyCovered false true = false := by decide

end LocalLaw.«浙江省».«杭州市».«杭州市公共场所控制吸烟条例».Extra3
