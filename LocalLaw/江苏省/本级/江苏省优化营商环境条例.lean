import Std

/- 《江苏省优化营商环境条例》
江苏省人民代表大会常务委员会 · 索引公布日 2020-11-27，施行日 2021-01-01
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d06319b1472d
-/

namespace LocalLaw.«江苏省».«本级».«江苏省优化营商环境条例»

/- 原文
第六十四条　建立健全跨部门、跨区域行政执法联动响应、协作机制和专业支撑机制，实现违法线索互联、监管标准互通、处理结果互认。同一部门的日常监督检查原则上应当合并进行；不同部门的日常监督检查能够合并进行的，由本级人民政府组织有关部门实施联合检查。
在相关领域实行综合行政执法，按照国家和省有关规定整合精简现有执法队伍，推进行政执法权限和力量向基层延伸和下沉，减少执法主体和执法层级，防止多头多层重复执法。
-/

/- 第一款不同部门日常监督检查。不同部门的日常监督检查能够合并时，由本级人民政府组织有关部门实施联合检查。 -/
def requiresGovernmentOrganizedJointInspection (differentDepartments mergeable : Bool) : Bool :=
  differentDepartments && mergeable

theorem mergeableCrossDepartmentInspectionsRequireJointInspection
    (differentDepartments mergeable : Bool) :
    requiresGovernmentOrganizedJointInspection differentDepartments mergeable = true ↔
      differentDepartments = true ∧ mergeable = true := by
  cases differentDepartments <;> cases mergeable <;> decide

example : requiresGovernmentOrganizedJointInspection true true = true := by decide
example : requiresGovernmentOrganizedJointInspection true false = false := by decide
example : requiresGovernmentOrganizedJointInspection false true = false := by decide

/- 原文
第六十五条　除涉及国家秘密、商业秘密、个人隐私等依法不予公开的信息外，地方各级人民政府和有关部门应当将行政执法职责、依据、程序、结果等信息依法及时向社会公开。
对行政执法的启动、调查取证、审核决定、送达执行等全过程通过文字或者音像进行记录，做到执法全过程留痕和可回溯管理。
重大行政执法决定应当经过法制审核，未经法制审核或者审核未通过的，不得作出决定。
-/

/- 第三款重大行政执法决定法制审核。重大行政执法决定未经法制审核或者审核未通过，不得作出。 -/
def meetsLegalReviewRequirement (major reviewed passed : Bool) : Bool :=
  !major || (reviewed && passed)

theorem majorDecisionRequiresCompletedAndPassedReview (reviewed passed : Bool) :
    meetsLegalReviewRequirement true reviewed passed = true ↔
      reviewed = true ∧ passed = true := by
  cases reviewed <;> cases passed <;> decide

example : meetsLegalReviewRequirement true true true = true := by decide
example : meetsLegalReviewRequirement true false false = false := by decide
example : meetsLegalReviewRequirement true true false = false := by decide

end LocalLaw.«江苏省».«本级».«江苏省优化营商环境条例»
