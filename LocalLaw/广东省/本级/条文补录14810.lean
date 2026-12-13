import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《广东省水产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4bd27202430
原文节选
第四十九条（节选）　违反本条例第三十三条规定，销售的水产品有该条所列情形之一的，由县级以上人民政府农业农村行政主管部门或者渔政监督管理机构、市场监督管理部门按照各自职责分工，依法予以处罚。
同版引条前件
-/
def check_60ca16bfb4cf_49 : Rule :=
  ⟨⟨"60ca16bfb4cf", 33, 0, 0⟩, "销售的水产品有该条所列情形之一的，由县级以上人民政府农业农村行政主管部门或者渔政监督管理机构、市场监督管理部门按照各自职责分工，依法予以处罚"⟩
theorem rule_60ca16bfb4cf_49 (e : Evidence) :
    review check_60ca16bfb4cf_49 e = .triggerMatched ↔
      e.basis = check_60ca16bfb4cf_49.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_60ca16bfb4cf_49.remainder = .yes :=
  trigger_iff check_60ca16bfb4cf_49 e
example : tests check_60ca16bfb4cf_49 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
