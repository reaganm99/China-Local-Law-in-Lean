import Std

/- 《漳州市城市公共停车管理规定》
漳州市人民代表大会常务委员会 · 索引公布日 2018-11-30，施行日 2019-01-01
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c5910835306f
-/

namespace LocalLaw.«福建省».«漳州市».«漳州市城市公共停车管理规定»

/- 原文
第六条　市、县（市）城乡规划主管部门应当会同同级公安机关交通管理、发展和改革、住房和城乡建设、交通运输等部门，根据城市总体规划、城市综合交通规划，结合城市建设发展和道路交通安全管理的需要，编制城市公共停车设施专项规划，经同级人民政府批准后实施。
-/

/- 专项规划的编制和实施条件。城乡规划主管部门会同所列同级部门编制专项规划，依据总体规划和综合交通规划并结合城市发展与道路交通安全需要，经同级政府批准后实施。 -/
def parkingPlanReady (jointlyPrepared basedOnPlans addressedNeeds approvedByPeerGovernment : Bool) :
    Prop :=
  jointlyPrepared = true ∧ basedOnPlans = true ∧ addressedNeeds = true ∧
    approvedByPeerGovernment = true

theorem approvalNeededForImplementation (j b n a : Bool)
    (ready : parkingPlanReady j b n a) : a = true := ready.2.2.2

example : parkingPlanReady true true true true := by unfold parkingPlanReady; decide
example : ¬ parkingPlanReady true true true false := by unfold parkingPlanReady; decide

/- 原文
第十三条　停车设施经营管理者应当遵守下列规定：
（一）在停车设施出入口公示机动车停放规则、收费依据、收费标准和监督电话；
（二）维护停车设施内机动车停放秩序和行驶秩序，保持停车设施环境整洁，秩序良好；
（三）按照国家标准和设计规范设置消防、监控等相关设备，并确保其完整和正常运行；
（四）定期清理场内机动车，发现长期停放的或者可疑的机动车，应当及时向公安机关报告，并配合公安机关调查处理;
（五）法律法规规定的其他职责。
-/

/- 第一项出入口公示义务。停车设施经营管理者在出入口公示停放规则、收费依据、收费标准和监督电话。 -/
def parkingEntranceDisclosure (atEntrances rules feeBasis feeRates oversightPhone : Bool) : Prop :=
  atEntrances = true ∧ rules = true ∧ feeBasis = true ∧ feeRates = true ∧ oversightPhone = true

theorem missingFeeBasisFails (e r b f p : Bool) (missing : b = false) :
    ¬ parkingEntranceDisclosure e r b f p := by
  intro compliant
  have posted := compliant.2.2.1
  rw [missing] at posted
  cases posted

example : parkingEntranceDisclosure true true true true true := by
  unfold parkingEntranceDisclosure
  decide
example : ¬ parkingEntranceDisclosure true true false true true := by
  unfold parkingEntranceDisclosure
  decide

end LocalLaw.«福建省».«漳州市».«漳州市城市公共停车管理规定»
