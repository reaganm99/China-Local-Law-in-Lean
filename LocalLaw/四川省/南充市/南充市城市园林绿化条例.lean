import Std

/- 《南充市城市园林绿化条例》
南充市人民代表大会常务委员会 · 索引公布日 2024-08-01，施行日 2024-08-01
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191def79cfd1d3c
-/

namespace LocalLaw.«四川省».«南充市».«南充市城市园林绿化条例»

/- 原文
第二十四条　任何单位和个人不得擅自移植、砍伐城市树木，因建设或者其他特殊情况需要移植、砍伐胸径六厘米以上树木的，应当按照下列规定办理：
（一）一处移植或者砍伐树木不足三十株的，应当经城市园林绿化主管部门同意；
（二）一处移植或者砍伐树木三十株以上的，经城市园林绿化主管部门同意后，报同级人民政府批准。
移植或者砍伐前款规定树木的，同一建设项目及其附属工程为一处，应当按照规划确定的范围一次性报批；必要时应当组织专家进行论证，或者召开听证会听取社会公众意见。
-/

/- 建设或其他特殊情形下胸径六厘米以上城市树木的分级报批。同一建设项目及其附属工程按一处汇总，三十株以下需绿化主管部门同意，三十株起还需同级政府批准。 -/
def art24HasRequiredApprovals (treesAtSite : Nat) (departmentConsent governmentApproval : Bool) : Prop :=
  departmentConsent = true ∧ (30 ≤ treesAtSite → governmentApproval = true)

theorem art24_thirty_trees_require_government_approval {treesAtSite : Nat}
    {departmentConsent governmentApproval : Bool}
    (hCount : 30 ≤ treesAtSite)
    (h : art24HasRequiredApprovals treesAtSite departmentConsent governmentApproval) :
    governmentApproval = true :=
  h.2 hCount

example : art24HasRequiredApprovals 29 true false := by
  unfold art24HasRequiredApprovals
  decide

example : ¬ art24HasRequiredApprovals 30 true false := by
  unfold art24HasRequiredApprovals
  decide

end LocalLaw.«四川省».«南充市».«南充市城市园林绿化条例»
