import Std

/- 《白银市农作物秸秆露天禁烧和利用条例》
白银市人民代表大会常务委员会 · 索引公布日 2026-08-05，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0426428225f9f
-/

namespace LocalLaw.«甘肃省».«白银市».«白银市农作物秸秆露天禁烧和利用条例»

/- 原文
第三条　本条例所称农作物秸秆，包括粮食、油料、瓜菜、药材等收获籽实后的根、茎、秧、芯、壳及树木修剪后的废弃枝条等。
-/

/- 秸秆定义的两类来源。列明的收获后残余和修剪后的废弃树枝均纳入所称秸秆 -/
def coveredResidue (isListedPostHarvestResidue isDiscardedPrunedBranch : Bool) : Bool :=
  isListedPostHarvestResidue || isDiscardedPrunedBranch

theorem coveredResidueApplied (isDiscardedPrunedBranch : Bool) :
    coveredResidue false isDiscardedPrunedBranch = isDiscardedPrunedBranch := by
  rfl

example : coveredResidue true false = true := by decide
example : coveredResidue false false = false := by decide

/- 原文
第四条　农作物秸秆露天禁烧和利用工作坚持政府主导、社会参与、源头治理、疏堵结合的原则。
-/

/- 组织原则。政府主导与社会参与同时适用 -/
def organizationPrinciples (governmentLed publicParticipation : Bool) : Bool :=
  governmentLed && publicParticipation

theorem organizationPrinciplesApplied (publicParticipation : Bool) :
    organizationPrinciples true publicParticipation = publicParticipation := by
  rfl

example : organizationPrinciples true true = true := by decide
example : organizationPrinciples false true = false := by decide

/- 原文
第七条　市、县（区）人民政府其他有关主管部门应当按照下列职责，共同推进农作物秸秆露天禁烧和利用工作：
（一）发展和改革部门负责农作物秸秆利用及收储运体系建设项目等工作；
（二）财政部门负责农作物秸秆露天禁烧和利用的资金保障等工作；
（三）工业和信息化部门负责农作物秸秆饲料化、肥料化、能源化、食用菌基料化、工业原料化利用相关技术推广等工作；
（四）公安机关负责对露天焚烧农作物秸秆人员阻碍执法等违反治安管理的行为进行处罚；
（五）林业和草原部门负责森林区域内农作物秸秆露天禁烧的监督管理工作。
-/

/- 发改部门职责。发改部门负责秸秆利用及收储运体系建设项目等工作 -/
def developmentReformResponsibility (isDevelopmentReformDepartment isCoveredUtilizationOrLogisticsProject : Bool) : Bool :=
  isDevelopmentReformDepartment && isCoveredUtilizationOrLogisticsProject

theorem developmentReformResponsibilityApplied (isCoveredUtilizationOrLogisticsProject : Bool) :
    developmentReformResponsibility true isCoveredUtilizationOrLogisticsProject = isCoveredUtilizationOrLogisticsProject := by
  rfl

example : developmentReformResponsibility true true = true := by decide
example : developmentReformResponsibility false true = false := by decide

/- 原文
第十六条　市、县（区）人民政府应当将下列农作物秸秆利用技术、设备、项目纳入政策优惠和资金补贴的扶持范围：
（一）购置农作物秸秆利用设备；
（二）建设农作物秸秆收贮点（站）；
（三）研发、推广和应用农作物秸秆利用技术；
（四）农作物秸秆饲料化、肥料化、能源化、食用菌基料化、工业原料化利用项目。
前款规定政府扶持的具体目录由市人民政府制定。
-/

/- 具体目录制定。政府扶持的具体目录由市人民政府制定 -/
def catalogAuthority (isCityGovernment isSupportCatalog : Bool) : Bool :=
  isCityGovernment && isSupportCatalog

theorem catalogAuthorityApplied (isSupportCatalog : Bool) :
    catalogAuthority true isSupportCatalog = isSupportCatalog := by
  rfl

example : catalogAuthority true true = true := by decide
example : catalogAuthority false true = false := by decide

/- 原文
第二十一条　违反本条例规定，阻碍国家机关工作人员依法执行职务，构成违反治安管理行为的，由公安机关依法处罚。
-/

/- 阻碍依法执行职务的行政处罚。阻碍国家机关工作人员依法执行职务并构成违反治安管理行为的，由公安机关依法处罚 -/
def policePenaltyApplies (obstructsLawfulOfficialDuties constitutesPublicOrderViolation : Bool) : Bool :=
  obstructsLawfulOfficialDuties && constitutesPublicOrderViolation

theorem policePenaltyAppliesApplied (constitutesPublicOrderViolation : Bool) :
    policePenaltyApplies true constitutesPublicOrderViolation = constitutesPublicOrderViolation := by
  rfl

example : policePenaltyApplies true true = true := by decide
example : policePenaltyApplies false true = false := by decide

end LocalLaw.«甘肃省».«白银市».«白银市农作物秸秆露天禁烧和利用条例»
