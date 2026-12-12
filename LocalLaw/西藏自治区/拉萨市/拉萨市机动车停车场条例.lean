import Std

/-!
《拉萨市机动车停车场条例》 · 2024年7月24日通过，2024年7月31日西藏自治区人大常委会批准
https://flk.npc.gov.cn/detail?id=ff808181907351a5019149acc64b11a6

第7条　确需变更机动车停车场专项规划的，应报市人民政府批准，且不得减少停车泊位总数。

以确需变更的机动车停车场专项规划为对象，输入为变更前后各自的泊位总数及是否经市人民政府批准。
-/

namespace LocalLaw.«西藏自治区».«拉萨市».«机动车停车场»

/- 原文 · 第七条（全文）
第七条　市城市管理主管部门应当会同公安机关交通管理、交通运输、住房和城乡建设、发展改革和自然资源等主管部门组织编制机动车停车场专项规划，报市人民政府批准后实施。
任何单位和个人不得随意变更机动车停车场专项规划。确需变更的，应当报市人民政府批准，但不得减少停车泊位总数。
-/
def amendmentMeetsRule (beforeSpaces afterSpaces : Nat) (approved : Bool) : Prop :=
  approved = true ∧ beforeSpaces ≤ afterSpaces

theorem unchanged_total_iff (spaces : Nat) (approved : Bool) :
    amendmentMeetsRule spaces spaces approved ↔ approved = true := by
  simp [amendmentMeetsRule]

example : amendmentMeetsRule 80 80 true := by unfold amendmentMeetsRule; decide
example : ¬ amendmentMeetsRule 80 79 true := by unfold amendmentMeetsRule; decide
example : ¬ amendmentMeetsRule 80 81 false := by unfold amendmentMeetsRule; decide

end LocalLaw.«西藏自治区».«拉萨市».«机动车停车场»
