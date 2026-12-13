import Std

/- 《营口市物业管理条例》
营口市人民代表大会常务委员会 · 索引公布日 2021-08-04，施行日 2021-08-04
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c5906adf841bc
-/

namespace LocalLaw.«辽宁省».«营口市».«营口市物业管理条例»

/- 原文
第二十二条　建设单位、业主委员会、物业管理委员会可以与物业服务人约定，由物业服务人向其交纳物业服务保证金，并约定保证金的收取、保管、使用与退还等。
-/

/- 物业服务保证金的约定主体及列举事项。主体资格和约定内容据外部事实认定，模型核对条文列举的收取、保管、使用、退还四项 -/
inductive DepositCounterparty where
  | developer
  | ownersCommittee
  | propertyManagementCommittee
  | other
  deriving DecidableEq

def listedDepositTerms (party : DepositCounterparty)
    (collection custody useOfFunds returnOfFunds : Prop) : Prop :=
  party ≠ .other ∧ collection ∧ custody ∧ useOfFunds ∧ returnOfFunds

theorem listedDepositTermsIncludeReturn {party : DepositCounterparty} {c k u r : Prop}
    (terms : listedDepositTerms party c k u r) : r :=
  terms.2.2.2.2

example : listedDepositTerms .ownersCommittee True True True True :=
  ⟨by decide, trivial, trivial, trivial, trivial⟩
example : ¬ listedDepositTerms .developer True True True False := listedDepositTermsIncludeReturn

/- 原文
第四十条　物业保修期满后，发生危及安全情形，需要立即使用住宅专项维修资金的，由业主委员会或者物业管理委员会、居（村）民委员会、相关业主提出应急处置方案，或者由物业服务人提出建议，经业主委员会或者物业管理委员会、居（村）民委员会、相关业主同意，报送辖区物业行政主管部门或者街道办事处，辖区物业行政主管部门或者街道办事处收到应急维修资金使用申请后，应当依法审核，经现场勘察确认无误后，组织抢修或者通知申请人组织抢修，并按规定划转住宅专项维修资金。
-/

/- 有管辖权的部门或街道办收到应急维修资金使用申请后的抢修安排环节。假定已届保修期满且出现危及安全并须立即使用资金的情形，申请、依法审核、现场勘察结果均由外部认定，资金划转及前置申请流程另依规定 -/
def repairArrangement (received reviewed siteConfirmed : Prop) : Prop :=
  received ∧ reviewed ∧ siteConfirmed

theorem repairArrangementRequiresSiteConfirmation {r a s : Prop}
    (pending : ¬ s) : ¬ repairArrangement r a s :=
  fun arrangement => pending arrangement.2.2

example : repairArrangement True True True := ⟨trivial, trivial, trivial⟩
example : ¬ repairArrangement True True False := repairArrangementRequiresSiteConfirmation id

end LocalLaw.«辽宁省».«营口市».«营口市物业管理条例»


/- 《营口市物业管理条例》
营口市人民代表大会常务委员会 · 索引公布日 2021-08-04，施行日 2021-08-04
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c5906adf841bc
-/

namespace LocalLaw.«辽宁省».«营口市».«营口市物业管理条例».Extra20

/- 原文
第二十条　鼓励住宅小区智能化系统建设，推进物业管理、安全防范、信息通讯和设备监控智能化，提高物业管理品质和服务质量。
-/

/- 住宅小区智能化建设的鼓励性规定。建模住宅小区智能化系统建设及物业管理、信息通讯的智能化方向，以提高管理品质和服务质量为目的。 -/
inductive SmartProject where
  | systemConstruction | propertyManagement | communications | equipmentMonitoring | unrelated

def encouragedProject (residentialCommunity : Bool) (project : SmartProject) : Bool :=
  residentialCommunity && match project with
  | .systemConstruction | .propertyManagement | .communications | .equipmentMonitoring => true
  | .unrelated => false

theorem residentialCommunicationsAreEncouraged :
    encouragedProject true .communications = true := by decide

example : encouragedProject true .systemConstruction = true := by decide
example : encouragedProject false .propertyManagement = false := by decide
example : encouragedProject true .unrelated = false := by decide

end LocalLaw.«辽宁省».«营口市».«营口市物业管理条例».Extra20
