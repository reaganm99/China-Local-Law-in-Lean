import Std

/- 《伊犁河谷生态环境保护条例》
伊犁哈萨克自治州人民代表大会常务委员会 · 索引公布日 2022-07-16，施行日 2022-07-16
https://flk.npc.gov.cn/detail?id=ff80818182257d3201823348a1131a48
-/

namespace LocalLaw.«新疆维吾尔自治区».«伊犁哈萨克自治州».«伊犁河谷生态环境保护条例»

/- 原文
第九条　自治州、河谷内县（市）人民政府、兵团四师（可克达拉市人民政府）应当将河谷生态环境保护纳入国土空间规划、国民经济和社会发展规划。
自治州人民政府生态环境保护主管部门会同有关部门，根据国家、自治区生态环境保护规划的要求，编制河谷生态环境保护规划，报同级人民政府批准并公布实施。河谷生态环境保护规划应当与其他各类规划相衔接 。
河谷生态环境保护规划一经批准，不得擅自修改；确需修改的，应当报原审批机关批准。
-/

/- 已批准的河谷生态环境保护规划修改。规划一经批准，不得擅自修改，确需修改的应报原审批机关批准。 -/
def Article9RevisionAllowed (genuineNeed approvedByOriginalAuthority : Bool) : Prop :=
  genuineNeed = true ∧ approvedByOriginalAuthority = true

theorem article9_revision_requires_original_approval (genuineNeed : Bool) :
    ¬ Article9RevisionAllowed genuineNeed false := by
  intro h
  cases h.2

example : Article9RevisionAllowed true true := by unfold Article9RevisionAllowed; decide
example : ¬ Article9RevisionAllowed true false := by unfold Article9RevisionAllowed; decide
example : ¬ Article9RevisionAllowed false true := by unfold Article9RevisionAllowed; decide

/- 原文
第五十四条　旅游景区（景点）应当公布主管部门核定的最大承载量，制定和实施旅游流量控制方案，接待游客不得超过核定的最大承载量。
-/

/- 旅游景区（景点）承载量管理。景区公布主管部门核定的最大承载量，制定并实施旅游流量控制方案，游客接待量不得超过核定上限。 -/
def Article54Compliant (publishedLimit planDrawnUp planImplemented : Bool)
    (visitors approvedCapacity : Nat) : Prop :=
  publishedLimit = true ∧ planDrawnUp = true ∧ planImplemented = true ∧
  visitors ≤ approvedCapacity

theorem article54_excess_visitors_violate_limit (visitors approvedCapacity : Nat)
    (hExceeds : approvedCapacity < visitors) :
    ¬ Article54Compliant true true true visitors approvedCapacity := by
  intro h
  exact (Nat.not_lt_of_ge h.2.2.2) hExceeds

example : Article54Compliant true true true 100 100 := by unfold Article54Compliant; decide
example : ¬ Article54Compliant true true true 101 100 := by unfold Article54Compliant; decide
example : ¬ Article54Compliant true true false 99 100 := by unfold Article54Compliant; decide

end LocalLaw.«新疆维吾尔自治区».«伊犁哈萨克自治州».«伊犁河谷生态环境保护条例»
