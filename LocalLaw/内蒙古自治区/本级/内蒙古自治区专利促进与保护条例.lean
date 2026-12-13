import Std

/- 《内蒙古自治区专利促进与保护条例》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2023-09-27，施行日 2023-12-01
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b50bf9bf977e4
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区专利促进与保护条例»

/- 原文
第三十五条　除当事人达成调解协议或者撤回行政裁决申请以外，管理专利工作的部门应当在规定期限内对专利侵权行为是否成立作出行政裁决。
专利侵权纠纷涉及实用新型或者外观设计专利的，管理专利工作的部门可以要求请求人出具由国家专利行政部门作出的专利权评价报告。
行政裁决的具体程序和要求，按照国家和自治区有关规定执行。
-/

/- 第一款裁决义务。达成调解协议或者撤回行政裁决申请均排除本款规定的限期裁决义务。 -/
def timelyRuling (settled withdrawn : Bool) : Bool :=
  !settled && !withdrawn

theorem timelyRulingIff (settled withdrawn : Bool) :
    timelyRuling settled withdrawn = true ↔ settled = false ∧ withdrawn = false := by
  cases settled <;> cases withdrawn <;> decide

example : timelyRuling false false = true := by decide
example : timelyRuling true false = false ∧ timelyRuling false true = false := by decide

/- 原文
第四十六条　违反本条例规定的行为，《中华人民共和国专利法》等国家有关法律、法规已经作出具体处罚规定的，从其规定。
-/

/- 国家具体处罚规定的适用。违反本条例且国家有关法律、法规已作出具体处罚规定的，从其规定。 -/
def nationalRuleApplies (violatesLocalRegulation hasSpecificNationalPenalty : Bool) : Bool :=
  violatesLocalRegulation && hasSpecificNationalPenalty

theorem nationalRuleAppliesIff (violation specificPenalty : Bool) :
    nationalRuleApplies violation specificPenalty = true ↔
      violation = true ∧ specificPenalty = true := by
  cases violation <;> cases specificPenalty <;> decide

example : nationalRuleApplies true true = true := by decide
example : nationalRuleApplies true false = false ∧ nationalRuleApplies false true = false := by decide

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区专利促进与保护条例»
