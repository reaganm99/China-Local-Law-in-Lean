import Std

/- 《惠州市西枝江水系水质保护条例》
惠州市人民代表大会 · 索引公布日 2026-10-09，施行日 2026-10-09
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b18305163e8
-/

namespace LocalLaw.«广东省».«惠州市».«惠州市西枝江水系水质保护条例»

/- 原文
第四条　西枝江流域县级以上人民政府生态环境主管部门对本行政区域的水质保护工作实行统一监督管理。
发展改革、水利、林业、农业农村、自然资源、住房城乡建设、城乡管理、公用事业、卫生健康、公安、民政、市政园林、港务、海事等其他负有生态环境监督管理职责的部门在各自职责范围内，做好水质保护工作。
-/

/- 统一监督管理的机关和地域。西枝江流域县级以上人民政府生态环境主管部门统一监督管理本行政区域内水质保护工作。 -/
def isUnifiedWaterQualitySupervisor (withinOwnJurisdiction isCountyOrHigherEcologyDepartmentInBasin : Bool) : Bool :=
  withinOwnJurisdiction && isCountyOrHigherEcologyDepartmentInBasin

theorem isUnifiedWaterQualitySupervisor_requires_withinOwnJurisdiction (isCountyOrHigherEcologyDepartmentInBasin : Bool) : isUnifiedWaterQualitySupervisor false isCountyOrHigherEcologyDepartmentInBasin = false := rfl

example : isUnifiedWaterQualitySupervisor true true = true := rfl
example : isUnifiedWaterQualitySupervisor true false = false := rfl

/- 原文
第六条　建立西枝江流域生态保护补偿制度，促进生态环境保护与保障和改善民生、增强基本公共服务能力相协调。
-/

/- 生态保护补偿制度的协调目标。制度协调生态环境保护与民生保障改善及基本公共服务能力增强。 -/
def compensationAddressesSocialGoals (addressesLivelihoods addressesBasicPublicServices : Bool) : Bool :=
  addressesLivelihoods && addressesBasicPublicServices

theorem compensationAddressesSocialGoals_requires_addressesLivelihoods (addressesBasicPublicServices : Bool) : compensationAddressesSocialGoals false addressesBasicPublicServices = false := rfl

example : compensationAddressesSocialGoals true true = true := rfl
example : compensationAddressesSocialGoals true false = false := rfl

/- 原文
第十九条　禁止在西枝江流域使用高毒、高残留农药，各级人民政府及其农村农业等有关部门和机构应当指导农业生产者科学使用化肥、农药、农用薄膜和饲料添加剂，开展农作物病虫害绿色防控和统防统治。
-/

/- 农业生产者的用肥指导。流域各级人民政府及农业等有关部门和机构应当指导农业生产者科学使用化肥。 -/
def requiresFertilizerUseGuidance (inBasin isGovernmentOrRelevantAgency : Bool) : Bool :=
  inBasin && isGovernmentOrRelevantAgency

theorem requiresFertilizerUseGuidance_requires_inBasin (isGovernmentOrRelevantAgency : Bool) : requiresFertilizerUseGuidance false isGovernmentOrRelevantAgency = false := rfl

example : requiresFertilizerUseGuidance true true = true := rfl
example : requiresFertilizerUseGuidance true false = false := rfl

/- 原文
第二十八条　违反本条例第二十条规定，有下列行为之一的，由县级以上人民政府生态环境主管部门按照以下规定处罚：
（一）在禁养区建设畜禽养殖场的，责令停止违法行为；拒不停止违法行为的，处五万元以上十万元以下罚款，并报县级以上人民政府责令拆除或者关闭。
（二）畜禽养殖场未配套建设污染防治设施或者污染防治设施未正常运行的，责令停止生产或者使用，处五万元以上十万元以下罚款。
-/

/- 罚款共同区间。两项规定在各自罚款条件成就时均适用五万元以上十万元以下的区间。 -/
def fineWithinRange (yuan : Nat) : Bool :=
  decide (50000 ≤ yuan ∧ yuan ≤ 100000)

theorem fineIncludesLowerBound : fineWithinRange 50000 = true := by decide

example : fineWithinRange 100000 = true := by decide
example : fineWithinRange 100001 = false := by decide
example : fineWithinRange 49999 = false := by decide

end LocalLaw.«广东省».«惠州市».«惠州市西枝江水系水质保护条例»
