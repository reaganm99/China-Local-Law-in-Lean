import Std

/- 《邢台市传统村落保护条例》
邢台市人民代表大会常务委员会 · 索引公布日 2021-06-08，施行日 2021-07-01
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a61162c782b73
-/

namespace LocalLaw.«河北省».«邢台市».«邢台市传统村落保护条例»

/- 原文
第八条　传统村落所在地村民委员会应当做好下列工作:
（一）宣传传统村落保护的相关法律法规和保护知识，参与编制和实施传统村落保护发展规划；
（二）依法组织村民会议或者村民代表会议，按照民主参与、民主决策、民主管理、民主监督的原则，将传统村落保护事项纳入村规民约，指导、督促村民按照保护要求合理使用传统建筑；
（三）参与搜集、整理传统村落、传统建筑的数量、种类、分布、现状等基本信息；
（四）收集、保护已经坍塌、散落的传统建筑构件，对有毁损危险的传统建筑进行登记，并及时向乡（镇）人民政府报告；
（五）成立志愿保护队伍，加强日常保护和消防安全巡查，对违反传统村落保护规定的行为进行劝阻、制止，并及时向乡（镇）人民政府报告；
（六）及时公示传统村落保护项目信息，包括项目规模、内容、实施方、合同和投资额等信息；
（七）法律法规规定的其他工作。
-/

/- 第六项。所在地村民委员会须及时公示项目规模、内容、实施方、合同和投资额等项目信息 -/
def timelyProjectDisclosure
    (timely scale content implementer contract investment : Bool) : Prop :=
  timely = true ∧ scale = true ∧ content = true ∧ implementer = true ∧
    contract = true ∧ investment = true

theorem timelyDisclosureIncludesContractAndInvestment
    {timely scale content implementer contract investment : Bool}
    (disclosed : timelyProjectDisclosure timely scale content implementer contract investment) :
    contract = true ∧ investment = true :=
  disclosed.2.2.2.2

example : timelyProjectDisclosure true true true true true true := by
  unfold timelyProjectDisclosure
  decide

example : ¬ timelyProjectDisclosure true true true true false true := by
  unfold timelyProjectDisclosure
  decide

/- 原文
第二十条　传统建筑的所有权人和使用权人应当按照保护发展规划的要求，对传统建筑进行维护和修缮。
传统建筑的所有权人或者使用权人自筹资金修缮传统建筑的，市、县级人民政府可以给予财政补助、贷款贴息或奖励。
-/

/- 第二款。传统建筑所有权人或使用权人为修缮自筹资金时，市、县级人民政府可给予财政补助、贷款贴息或奖励 -/
def eligibleForDiscretionaryRepairSupport
    (owner user repairsTraditionalBuilding selfFunded : Bool) : Prop :=
  (owner = true ∨ user = true) ∧ repairsTraditionalBuilding = true ∧ selfFunded = true

theorem eligibleRepairMayQualifyForSupport {owner user : Bool}
    (hasRight : owner = true ∨ user = true) :
    eligibleForDiscretionaryRepairSupport owner user true true :=
  ⟨hasRight, rfl, rfl⟩

example : eligibleForDiscretionaryRepairSupport false true true true := by
  unfold eligibleForDiscretionaryRepairSupport
  decide

example : ¬ eligibleForDiscretionaryRepairSupport true false true false := by
  unfold eligibleForDiscretionaryRepairSupport
  decide

end LocalLaw.«河北省».«邢台市».«邢台市传统村落保护条例»
