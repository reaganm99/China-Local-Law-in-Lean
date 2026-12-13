import Std

/- 《防城港市小广告发布管理条例》
防城港市人民代表大会常务委员会 · 索引公布日 2021-06-10，施行日 2021-08-01
https://flk.npc.gov.cn/detail?id=ff8081817a8ab219017a8e5605d80399
-/

namespace LocalLaw.«广西壮族自治区».«防城港市».«防城港市小广告发布管理条例»

/- 原文
第三条　本条例所称的小广告发布，是指通过张贴、喷涂、刻画、悬挂、摆放、散发等方式，在公共场所、公共设施、城市道路、建（构）筑物、树木等载体上发布图文、卡片等小幅广告的行为,不包括设置大型户外广告、门面招牌、楼宇标识、公益广告等行为。
-/

/- 小广告发布定义及排除项。在所列载体上以所列方式发布小幅广告的行为，排除明确列举的其他广告设置行为。 -/
def smallAdPublication (coveredMethod coveredCarrier smallFormat excludedDisplay : Bool) : Bool :=
  coveredMethod && coveredCarrier && smallFormat && !excludedDisplay

theorem excludedDisplayOutsideScope (method carrier format : Bool) :
    smallAdPublication method carrier format true = false := by
  simp [smallAdPublication]

example : smallAdPublication true true true false = true := by decide
example : smallAdPublication true true true true = false := by decide

/- 原文
第四条　小广告发布管理工作实行统筹协调、属地负责、突出重点、疏堵结合、公众参与的原则。
-/

/- 小广告发布管理原则。管理工作实行统筹协调、属地负责、突出重点、疏堵结合、公众参与。 -/
def managementPrinciplesCompleteCheck (coordinated territorial focused guidanceAndControl publicParticipation : Bool) : Bool :=
  coordinated && territorial && focused && guidanceAndControl && publicParticipation

theorem managementPrinciplesComplete (coordinated territorial focused guidanceAndControl publicParticipation : Bool) :
    managementPrinciplesCompleteCheck coordinated territorial focused guidanceAndControl publicParticipation = true ↔ coordinated = true ∧ territorial = true ∧ focused = true ∧ guidanceAndControl = true ∧ publicParticipation = true := by
  simp [managementPrinciplesCompleteCheck, Bool.and_eq_true, and_assoc]

example : managementPrinciplesCompleteCheck true true true true true = true := by decide
example : managementPrinciplesCompleteCheck true true true true false = false := by decide

/- 原文
第十五条　小广告发布的内容应当真实、合法，表现形式健康，符合社会主义核心价值观。
禁止任何单位和个人发布涉赌、涉黄、涉毒、涉枪、金融诈骗、非法行医等涉嫌违法犯罪的小广告。
违反前款规定，由公安机关、市场监督管理、卫生健康等主管部门依照有关法律、法规规定进行查处。
-/

/- 小广告内容及表现形式。内容真实、合法，形式健康，并符合社会主义核心价值观。 -/
def contentStandardsMetCheck (truthful lawful wholesome consistentWithCoreValues : Bool) : Bool :=
  truthful && lawful && wholesome && consistentWithCoreValues

theorem contentStandardsMet (truthful lawful wholesome consistentWithCoreValues : Bool) :
    contentStandardsMetCheck truthful lawful wholesome consistentWithCoreValues = true ↔ truthful = true ∧ lawful = true ∧ wholesome = true ∧ consistentWithCoreValues = true := by
  simp [contentStandardsMetCheck, Bool.and_eq_true, and_assoc]

example : contentStandardsMetCheck true true true true = true := by decide
example : contentStandardsMetCheck true true true false = false := by decide

/- 原文
第十八条　违反本条例规定，应当受到城市管理主管部门罚款处罚的，违法行为人可以向城市管理主管部门申请参加清理违法小广告等社会服务，经城市管理主管部门同意并完成相应社会服务的，可以减免罚款。
-/

/- 社会服务与罚款减免。对于应受城市管理主管部门罚款处罚的行为人，申请社会服务、经同意并完成后，可以减免罚款。 -/
def fineReliefEligibleCheck (cityFineApplicable requestedService approvedService completedService : Bool) : Bool :=
  cityFineApplicable && requestedService && approvedService && completedService

theorem fineReliefEligible (cityFineApplicable requestedService approvedService completedService : Bool) :
    fineReliefEligibleCheck cityFineApplicable requestedService approvedService completedService = true ↔ cityFineApplicable = true ∧ requestedService = true ∧ approvedService = true ∧ completedService = true := by
  simp [fineReliefEligibleCheck, Bool.and_eq_true, and_assoc]

example : fineReliefEligibleCheck true true true true = true := by decide
example : fineReliefEligibleCheck true true true false = false := by decide

end LocalLaw.«广西壮族自治区».«防城港市».«防城港市小广告发布管理条例»
