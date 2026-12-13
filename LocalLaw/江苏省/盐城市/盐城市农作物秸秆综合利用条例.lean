import Std

/- 《盐城市农作物秸秆综合利用条例》
盐城市人民代表大会常务委员会 · 索引公布日 2026-08-12，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084d84da52721
-/

namespace LocalLaw.«江苏省».«盐城市».«盐城市农作物秸秆综合利用条例»

/- 原文
第七条　镇人民政府和街道办事处负责组织实施本行政区域内秸秆综合利用、禁止露天焚烧和随意弃置秸秆工作，指导村民委员会、居民委员会开展工作，协助上级人民政府有关部门依法履行监督管理职责。
-/

/- 镇政府和街道办事处的属地工作。镇人民政府和街道办事处负责组织实施本行政区域内的秸秆综合利用、禁止露天焚烧和随意弃置工作 -/
inductive LocalOffice where
  | townGovernment | subdistrictOffice | other

def strawWorkOrganizationRequired (office : LocalOffice) (withinJurisdiction : Bool) : Bool :=
  match office with
  | .townGovernment | .subdistrictOffice => withinJurisdiction
  | .other => false

theorem organizingDutiesFollowTerritory (withinJurisdiction : Bool) :
    strawWorkOrganizationRequired .townGovernment withinJurisdiction = withinJurisdiction ∧
    strawWorkOrganizationRequired .subdistrictOffice withinJurisdiction = withinJurisdiction :=
  ⟨rfl, rfl⟩

example : strawWorkOrganizationRequired .townGovernment true = true := rfl
example : strawWorkOrganizationRequired .subdistrictOffice false = false := rfl
example : strawWorkOrganizationRequired .other true = false := rfl

/- 原文
第二十七条　市、县（市、区）人民政府应当将下列秸秆综合利用项目纳入政策优惠和资金补助范围：
（一）购置秸秆综合利用设备；
（二）建设秸秆收贮中心（站）；
（三）研发和推广秸秆综合利用技术和设备；
（四）利用秸秆作为肥料、燃料、饲料、基料和工业原料。
-/

/- 政策优惠和资金补助范围。市、县（市、区）人民政府应当将条文列举的四类项目纳入政策优惠和资金补助范围 -/
inductive SupportGovernment where
  | municipality | countyLevel | other

inductive StrawProject where
  | equipmentPurchase | collectionStorageCenter | technologyOrEquipmentPromotion
  | designatedUses | other

def strawProjectCoverageRequired (government : SupportGovernment) (project : StrawProject) : Bool :=
  match government, project with
  | .other, _ | _, .other => false
  | _, _ => true

theorem listedProjectsRequireCoverage (project : StrawProject) (listed : project ≠ .other) :
    strawProjectCoverageRequired .municipality project = true ∧
    strawProjectCoverageRequired .countyLevel project = true := by
  cases project <;> simp_all [strawProjectCoverageRequired]

example : strawProjectCoverageRequired .countyLevel .collectionStorageCenter = true := rfl
example : strawProjectCoverageRequired .municipality .other = false := rfl
example : strawProjectCoverageRequired .other .equipmentPurchase = false := rfl

end LocalLaw.«江苏省».«盐城市».«盐城市农作物秸秆综合利用条例»


/- 《盐城市农作物秸秆综合利用条例》
盐城市人民代表大会常务委员会 · 索引公布日 2026-08-12，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084d84da52721
-/

namespace LocalLaw.«江苏省».«盐城市».«盐城市农作物秸秆综合利用条例».Extra19

/- 原文
第十九条　市、县（市、区）人民政府生态环境部门会同农业农村、城市管理等部门加强对禁止露天焚烧和随意弃置秸秆的监督管理，加大实时监测和执法力度。
-/

/- 行政监督主体和事项。市、县级生态环境部门牵头协同有关部门，监督禁止露天焚烧和随意弃置秸秆。 -/
def withinStrawOversight (environmentDepartment outdoorBurning arbitraryDisposal : Bool) : Bool :=
  environmentDepartment && (outdoorBurning || arbitraryDisposal)

theorem withinStrawOversightCriterion (environmentDepartment outdoorBurning arbitraryDisposal : Bool) : withinStrawOversight environmentDepartment outdoorBurning arbitraryDisposal = true ↔ environmentDepartment = true ∧ (outdoorBurning = true ∨ arbitraryDisposal = true) := by
  simp [withinStrawOversight, Bool.and_eq_true, Bool.or_eq_true]

example : withinStrawOversight true false true = true := by decide
example : withinStrawOversight false true true = false := by decide

/- 原文
第二十八条　对在秸秆综合利用、禁止露天焚烧和随意弃置秸秆工作中做出突出贡献的单位和个人，按照国家和省有关规定给予表彰、奖励。
-/

/- 表彰奖励对象。单位或个人在规定工作中做出突出贡献的，按国家和省有关规定给予表彰奖励。 -/
def withinStrawRecognition (unit person outstandingContribution : Bool) : Bool :=
  (unit || person) && outstandingContribution

theorem withinStrawRecognitionCriterion (unit person outstandingContribution : Bool) : withinStrawRecognition unit person outstandingContribution = true ↔ (unit = true ∨ person = true) ∧ outstandingContribution = true := by
  simp [withinStrawRecognition, Bool.and_eq_true, Bool.or_eq_true]

example : withinStrawRecognition false true true = true := by decide
example : withinStrawRecognition true false false = false := by decide

end LocalLaw.«江苏省».«盐城市».«盐城市农作物秸秆综合利用条例».Extra19
