import Std

/- 《安徽省全民国防教育条例（试行）》
安徽省人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016127d012870fde
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d012870fde
-/

namespace LocalLaw.«安徽省».«本级».«安徽省全民国防教育条例（试行）»

/- 原文
第九条　新闻出版、广播电视及其他文化宣传部门，应在国防教育委员会的统一组织、指导下，开展各种形式的国防教育宣传活动。
-/

/- 新闻出版、广播电视等文化宣传部门的教育宣传活动。相关部门应在委员会的统一组织和指导下开展教育宣传。 -/
def followsPublicityRequirements (conducted coordinated guided : Bool) : Bool :=
  conducted && coordinated && guided

theorem educationPublicityRequiresBoth (conducted coordinated guided : Bool)
    (h : followsPublicityRequirements conducted coordinated guided = true) :
    coordinated = true ∧ guided = true := by
  cases conducted <;> cases coordinated <;> cases guided <;> simp_all [followsPublicityRequirements]

example : followsPublicityRequirements true true true = true := by decide
example : followsPublicityRequirements true true false = false := by decide

/- 原文
第二十一条　任何单位或个人不得扰乱国防教育秩序、破坏国防教育场所和设备，不得克扣、挪用、侵吞国防教育经费。违者，依法给予行政处罚；构成犯罪者，依法追究刑事责任。
-/

/- 教育经费的使用。任何单位或者个人均不得克扣、挪用或侵吞教育经费。 -/
def followsFundingRule (withheld diverted appropriated : Bool) : Bool :=
  !(withheld || diverted || appropriated)

theorem withholdingOrMisuseViolatesFundingRule (withheld diverted appropriated : Bool)
    (h : withheld = true ∨ diverted = true ∨ appropriated = true) :
    followsFundingRule withheld diverted appropriated = false := by
  cases withheld <;> cases diverted <;> cases appropriated <;> simp_all [followsFundingRule]

example : followsFundingRule false false false = true := by decide
example : followsFundingRule false true false = false := by decide

end LocalLaw.«安徽省».«本级».«安徽省全民国防教育条例（试行）»
