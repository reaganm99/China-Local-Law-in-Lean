import Std

/- 《滁州市高标准农田建设和保护条例》
滁州市人民代表大会常务委员会 · 索引公布日 2026-01-12，施行日 2026-02-01
https://flk.npc.gov.cn/detail?id=ff8081819c230ff2019c4552fa917ddc
-/

namespace LocalLaw.«安徽省».«滁州市».«滁州市高标准农田建设和保护条例»

/- 原文
第五条　县（市、区）人民政府应当优先把具备条件的永久基本农田和灌溉条件好、粮食产量高、增产潜力大的耕地规划建设成高标准农田。
禁止在25度以上坡耕地、严格管控类耕地、生态保护红线（红线内集中连片梯田或与保护对象共生的连片耕地除外）、退耕还林还草还湖还牧区域、城镇规划区范围内等开展高标准农田建设。
-/

/- 规划优先对象。具备条件的永久基本农田，或者同时具有三项所列条件的耕地属于本条优先规划对象。 -/
def qualifiedPermanentFarmlandPriorityRule (qualifiedPermanent goodIrrigation highYield growthPotential : Bool) : Bool :=
  qualifiedPermanent || (goodIrrigation && highYield && growthPotential)

theorem qualifiedPermanentFarmlandPriority (a b c : Bool) :
    qualifiedPermanentFarmlandPriorityRule true a b c = true := by
  simp [qualifiedPermanentFarmlandPriorityRule]

example : qualifiedPermanentFarmlandPriorityRule false true true true = true := by decide
example : qualifiedPermanentFarmlandPriorityRule false true true false = false := by decide

/- 原文
第六条　市、县（市、区）人民政府农业农村主管部门应当会同发展改革、自然资源、水行政、文物、林业等部门，遵循国土空间规划，衔接耕地保护、生态保护、水利资源利用等有关规划，广泛征求社会意见，组织编制本行政区域高标准农田建设方案，经本级人民政府批准后组织实施。
-/

/- 实施前批准。以本级政府批准作为建设方案组织实施的程序条件。 -/
def sameLevelApprovalRequiredRule (jointPreparation planningCoordination publicConsultation sameLevelApproval : Bool) : Bool :=
  jointPreparation && planningCoordination && publicConsultation && sameLevelApproval

theorem sameLevelApprovalRequired (a b c : Bool) :
    sameLevelApprovalRequiredRule a b c false = false := by
  simp [sameLevelApprovalRequiredRule]

example : sameLevelApprovalRequiredRule true true true true = true := by decide
example : sameLevelApprovalRequiredRule true true false true = false := by decide

end LocalLaw.«安徽省».«滁州市».«滁州市高标准农田建设和保护条例»
