import Std

/- 《江苏省精神卫生条例》
江苏省人民代表大会常务委员会 · 索引公布日 2022-05-31，施行日 2022-09-01
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01818f69ba6e0058
-/

namespace LocalLaw.«江苏省».«本级».«江苏省精神卫生条例»

/- 原文
第十条　县级以上地方人民政府和省有关部门对在精神卫生工作中做出突出贡献的组织和个人，按照国家和省有关规定给予表彰、奖励。
-/

/- 突出贡献表彰、奖励。组织或个人在精神卫生工作中作出突出贡献，且依国家和省有关规定符合要求时，适用表彰、奖励。 -/
inductive Contributor where
  | organization
  | individual

def qualifiesForRecognition (_ : Contributor)
    (outstandingContribution meetsApplicableRules : Bool) : Bool :=
  outstandingContribution && meetsApplicableRules

theorem noAwardWithoutOutstandingContribution (contributor : Contributor) :
    qualifiesForRecognition contributor false true = false := by
  rfl

example : qualifiesForRecognition .organization true true = true := by decide
example : qualifiesForRecognition .individual true false = false := by decide

/- 原文
第三十二条　经法定程序鉴定依法不负刑事责任的精神障碍患者，有继续危害社会可能、需要强制医疗的，依照法律规定执行。
公安机关根据人民法院强制医疗决定书，依法做好送交执行、协助转诊等工作，指导医疗机构加强安全防范。
对解除强制医疗的人员，任何组织和个人不得歧视，有关部门和单位应当按照规定给予帮扶。
-/

/- 第三款解除强制医疗后的权益。对解除强制医疗的人员，有关部门和单位应按规定给予帮扶，任何组织和个人均不得歧视。 -/
inductive ReleaseActor where
  | relevantDepartmentOrUnit
  | otherOrganizationOrIndividual

def mustProvideSupport (released : Bool) (actor : ReleaseActor) : Bool :=
  match actor with
  | .relevantDepartmentOrUnit => released
  | .otherOrganizationOrIndividual => false

def discriminationProhibitedByParagraph (released : Bool) (_ : ReleaseActor) : Bool :=
  released

theorem supportAndNonDiscriminationAfterRelease :
    mustProvideSupport true .relevantDepartmentOrUnit = true ∧
    discriminationProhibitedByParagraph true .relevantDepartmentOrUnit = true := by
  decide

example : discriminationProhibitedByParagraph true .otherOrganizationOrIndividual = true := by
  decide
example : mustProvideSupport true .otherOrganizationOrIndividual = false := by
  decide

end LocalLaw.«江苏省».«本级».«江苏省精神卫生条例»
