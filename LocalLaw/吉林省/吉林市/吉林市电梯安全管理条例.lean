import Std

/-!
《吉林市电梯安全管理条例》 · 2025年11月18日通过，2026年3月24日吉林省人大常委会批准，2026年3月27日公布
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d89a893ad50f2

第12条　电梯及其部件应符合安全技术规范及相关标准，相关技术资料和文件应齐全。

模型适用于电梯销售单位销售的电梯和电梯部件。是否符合规范及标准、相关资料与文件是否齐全由外部核定。
-/

namespace LocalLaw.«吉林省».«吉林市».«电梯安全管理»

/- 原文 · 第十二条（全文）
第十二条　电梯销售单位销售的电梯和电梯部件，应当符合安全技术规范及相关标准的要求；其设计文件、产品质量合格证明、安装及使用维护保养说明等相关技术资料和文件应当齐全。
-/
def meetsSaleRequirements (safetyStandardsMet documentsComplete : Bool) : Prop :=
  safetyStandardsMet = true ∧ documentsComplete = true

theorem incomplete_documents_preclude_compliance (safetyStandardsMet : Bool) :
    ¬ meetsSaleRequirements safetyStandardsMet false := by
  intro meets
  cases meets.2

example : meetsSaleRequirements true true := by unfold meetsSaleRequirements; decide
example : ¬ meetsSaleRequirements true false := by unfold meetsSaleRequirements; decide
example : ¬ meetsSaleRequirements false true := by unfold meetsSaleRequirements; decide

end LocalLaw.«吉林省».«吉林市».«电梯安全管理»
