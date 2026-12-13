import Std

/- 《合肥市公共资源交易管理条例》
合肥市人民代表大会常务委员会 · 索引公布日 2019-10-16，施行日 2020-01-01
https://flk.npc.gov.cn/detail?id=2c90e5b96e213d25016e24d29280002b
-/

namespace LocalLaw.«安徽省».«合肥市».«合肥市公共资源交易管理条例»

/- 原文
第十八条　公共资源交易项目单位可以根据项目需要和公平合理原则，提出竞争主体资格条件,不得以不合理的条件排斥、限制、歧视潜在公共资源交易竞争主体。
-/

/- 全文。项目单位依项目需要和公平合理原则提出资格条件，不得借不合理条件排斥、限制或歧视潜在主体。 -/
def qualificationConditionPermitted18 (publicResourceProject projectNeed fair reasonable excludes restricts discriminates : Bool) : Bool := publicResourceProject && projectNeed && fair && reasonable && !(excludes || restricts || discriminates)
theorem qualificationConditionPermitted18Positive : qualificationConditionPermitted18 true true true true false false false = true := rfl
example : qualificationConditionPermitted18 true true true true false false false = true := rfl
example : qualificationConditionPermitted18 true true true false true false false = false := rfl

end LocalLaw.«安徽省».«合肥市».«合肥市公共资源交易管理条例»
