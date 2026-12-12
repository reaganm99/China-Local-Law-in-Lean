import Std

/- 《广西壮族自治区职业教育条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2011-03-31
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d74487163e
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区职业教育条例»

/- 原文
第二十三条　取得职业学校学历证书的毕业生，参加与所学专业相关的中级及其以下职业技能鉴定时，免除理论考核，操作技能考核合格者可以获得相应的职业资格证书。
职业学校可以依照国家规定建立职业技能鉴定机构，并开展职业技能鉴定工作。
-/

/- 职业技能鉴定的理论考核免除及获证条件。取得职业学校学历证书的毕业生参加与所学专业相关的中级及以下鉴定时免理论考核，通过操作技能考核后可以获证。 -/
def theoryExempt (vocationalDiplomaHolder relatedMajor intermediateOrBelow : Bool) : Bool :=
  vocationalDiplomaHolder && relatedMajor && intermediateOrBelow

def mayReceiveQualification (vocationalDiplomaHolder relatedMajor intermediateOrBelow practicalPass : Bool) : Bool :=
  theoryExempt vocationalDiplomaHolder relatedMajor intermediateOrBelow && practicalPass

theorem certificateRequiresPracticalPass (practicalPass : Bool) :
    mayReceiveQualification true true true practicalPass = practicalPass := by
  rfl

example : mayReceiveQualification true true true true = true := by decide
example : mayReceiveQualification true false true true = false := by decide
example : mayReceiveQualification true true true false = false := by decide

/- 原文
第二十六条　县级以上人民政府用于举办职业学校和职业培训机构的财政性经费应当逐步增长。
教育费附加、地方教育附加安排用于职业教育的比例，不得低于国家和自治区规定的标准。
财政扶贫资金应当适当安排用于贫困村贫困农户实用技术培训、劳动力转移就业培训以及贫困家庭子女职业教育。
-/

/- 教育附加资金用于职业教育的最低比例。教育费附加、地方教育附加用于职业教育的安排比例须达到国家和自治区规定的标准，三个比例用同一标度。 -/
def meetsEducationSurchargeStandards (allocation nationalStandard regionalStandard : Nat) : Prop :=
  nationalStandard ≤ allocation ∧ regionalStandard ≤ allocation

theorem higherRegionalStandardSuffices (allocation nationalStandard regionalStandard : Nat)
    (standardsOrdered : nationalStandard ≤ regionalStandard)
    (meetsRegional : regionalStandard ≤ allocation) :
    meetsEducationSurchargeStandards allocation nationalStandard regionalStandard :=
  ⟨Nat.le_trans standardsOrdered meetsRegional, meetsRegional⟩

example : meetsEducationSurchargeStandards 30 25 30 := by
  unfold meetsEducationSurchargeStandards
  decide

example : ¬ meetsEducationSurchargeStandards 29 25 30 := by
  unfold meetsEducationSurchargeStandards
  decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区职业教育条例»
