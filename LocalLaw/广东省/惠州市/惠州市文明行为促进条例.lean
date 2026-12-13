import Std

/- 《惠州市文明行为促进条例》
惠州市人民代表大会常务委员会 · 索引公布日 2022-10-12，施行日 2022-10-20
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d6278545b1e61
-/

namespace LocalLaw.«广东省».«惠州市».«惠州市文明行为促进条例»

/- 原文
第三条　文明行为促进工作应当与惠州经济社会发展相适应、与“惠民之州”城市形象相契合，坚持法治和德治相结合、治理和倡导相结合、自律和他律相结合，构建党委统一领导、政府组织实施、部门各负其责、社会共同参与的工作机制，推动城市文明共建、共治、共享。
-/

/- 文明行为促进工作机制。分别检查统一领导、组织实施、部门履责和社会参与。 -/
def CoordinationMechanism (party government departments society : Prop) : Prop :=
  party ∧ government ∧ departments ∧ society

theorem coordination_mechanism_of_roles {p g d s : Prop}
    (hp : p) (hg : g) (hd : d) (hs : s) : CoordinationMechanism p g d s :=
  ⟨hp, hg, hd, hs⟩

example : CoordinationMechanism True True True True := by
  unfold CoordinationMechanism
  decide

example : ¬ CoordinationMechanism True True True False := by
  unfold CoordinationMechanism
  decide

end LocalLaw.«广东省».«惠州市».«惠州市文明行为促进条例»


/- 《惠州市文明行为促进条例》
惠州市人民代表大会常务委员会 · 索引公布日 2022-10-12，施行日 2022-10-20
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d6278545b1e61
-/

namespace LocalLaw.«广东省».«惠州市».«惠州市文明行为促进条例».Extra16

/- 原文
第十六条　在行政执法和公共服务方面，自觉遵守下列文明行为规范：
（一）行政执法部门制定文明执法规范，加强执法人员培训和管理，提升执法人员文明执法能力和水平；行政执法人员工作时间着装规范、仪容整洁、言行文明，执法时主动出示证件，杜绝暴力执法；
（二）政务服务单位制定文明服务规范，公开服务承诺，公示办事流程和指南，推广网上预约、网上办理等信息化、大数据技术应用，为老年人、残障人士等特殊群体提供便利服务，建立高效的政务服务和投诉处理机制；
（三）供水、供电、供气、金融、通信、交通、旅游、物业、网络电商交易平台等经营者和从业人员遵守行业规范，文明服务，诚信履约，保障消费者合法权益；
（四）其他行政执法和公共服务文明行为规范。
-/

/- 第一项行政执法部门职责、第二项政务服务单位及第三项经营者和从业人员文明服务义务。执法部门制定规范、加强培训管理并提升能力水平；政务服务单位承担规范制定、承诺及流程公开、信息化推广、便利服务及机制建设职责；所列行业经营者和从业人员须遵守行业规范、文明服务、诚信履约并保障消费者合法权益。 -/
def enforcementDepartmentStandards (standards training management capability : Bool) : Bool :=
  standards && training && management && capability

def publicServiceStandards (standards promises procedures digitalServices accessibility
    efficientServiceAndComplaintHandling : Bool) : Bool :=
  standards && promises && procedures && digitalServices && accessibility &&
    efficientServiceAndComplaintHandling

def industryServiceStandards (industryRules courteousService faithfulPerformance
    consumerProtection : Bool) : Bool :=
  industryRules && courteousService && faithfulPerformance && consumerProtection

theorem publicServiceRequiresPublishedProcedures
    (standards promises digitalServices accessibility mechanisms : Bool) :
    publicServiceStandards standards promises false digitalServices accessibility mechanisms =
      false := by
  cases standards <;> cases promises <;> rfl

example : enforcementDepartmentStandards true true true true = true := by decide
example : enforcementDepartmentStandards true false true true = false := by decide
example : publicServiceStandards true true true true true true = true := by decide
example : publicServiceStandards true true false true true true = false := by decide
example : industryServiceStandards true true true true = true := by decide
example : industryServiceStandards true true true false = false := by decide

end LocalLaw.«广东省».«惠州市».«惠州市文明行为促进条例».Extra16
