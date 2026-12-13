import Std

/- 《绍兴古城保护利用条例》
绍兴市人民代表大会常务委员会 · 索引公布日 2018-11-15，施行日 2019-01-01
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685adc47650fea
-/

namespace LocalLaw.«浙江省».«绍兴市».«绍兴古城保护利用条例»

/- 原文
第七条　市人民政府设立古城保护利用专家咨询委员会。编制古城保护相关规划和保护名录、实施改造利用等重大事项应当听取专家咨询委员会意见或者委托其进行评估论证。
-/

/- 古城保护利用重大事项的专家咨询程序。编制相关规划、保护名录、实施改造利用等重大事项须听取专家咨询委员会意见或者委托其进行评估论证。 -/
def expertConsultationMet (majorMatter opinionsHeard assessmentEntrusted : Bool) : Bool :=
  !majorMatter || (opinionsHeard || assessmentEntrusted)

theorem expertAssessmentSuffices (majorMatter opinionsHeard : Bool) :
    expertConsultationMet majorMatter opinionsHeard true = true := by
  simp [expertConsultationMet]

example : expertConsultationMet true true false = true := by decide
example : expertConsultationMet true false false = false := by decide

/- 原文
第二十五条　列入保护名录的传统民居，其所有权人、使用人应当合法、安全使用传统民居，维护传统民居完好，防止传统民居毁损，不得擅自拆卸、转让构件。
列入保护名录的传统民居需修缮的，所有权人应当及时修缮，所有权人和使用人就修缮另有约定的从其约定。越城区人民政府可以与公有传统民居使用人、非公有传统民居所有权人签订协议，对传统民居的保护义务和享受补助等事项作出约定。补助办法由越城区人民政府另行制定。
-/

/- 第二款列入保护名录的传统民居的修缮责任。列入保护名录的传统民居需要修缮时，默认由所有权人及时修缮，所有权人与使用人另有约定的从其约定。 -/
inductive RepairArrangement where
  | outsideScope
  | ownerRepairsPromptly
  | followAgreement
  deriving DecidableEq

def repairArrangement (listed needsRepair hasAgreement : Bool) : RepairArrangement :=
  if listed && needsRepair then
    if hasAgreement then .followAgreement else .ownerRepairsPromptly
  else .outsideScope

theorem repairAgreementGoverns :
    repairArrangement true true true = .followAgreement := by decide

example : repairArrangement true true false = .ownerRepairsPromptly := by decide
example : repairArrangement false true true = .outsideScope := by decide
example : repairArrangement true false false = .outsideScope := by decide

end LocalLaw.«浙江省».«绍兴市».«绍兴古城保护利用条例»


/- 《绍兴古城保护利用条例》
绍兴市人民代表大会常务委员会 · 索引公布日 2018-11-15，施行日 2019-01-01
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685adc47650fea
-/

namespace LocalLaw.«浙江省».«绍兴市».«绍兴古城保护利用条例».Extra22

/- 原文
第二十二条　除依法批准的基础设施和公共服务设施建设外，不得在府山、塔山、蕺山等山体范围内进行与古城保护无关的生产和开发活动，不得侵占、破坏山体，不得擅自砍伐林木，不得倾倒、堆放污染物。
-/

/- 古城山体活动限制。在所列山体范围内，禁止与古城保护无关的生产开发，但依法批准的基础设施或公共服务设施建设除外。禁止侵占破坏、擅伐林木及倾倒堆放污染物。 -/
def hillActivityProhibited (inHill unrelatedDevelopment approved facility encroachmentOrDamage unauthorizedFelling pollutionDeposit : Bool) : Bool :=
  inHill && ((unrelatedDevelopment && !(approved && facility)) || encroachmentOrDamage || unauthorizedFelling || pollutionDeposit)

theorem damageStillProhibited (felling deposit : Bool) : hillActivityProhibited true true true true true felling deposit = true := by
  rfl

example : hillActivityProhibited true true false true false false false = true := by decide
example : hillActivityProhibited true true true true false false false = false := by decide

end LocalLaw.«浙江省».«绍兴市».«绍兴古城保护利用条例».Extra22
