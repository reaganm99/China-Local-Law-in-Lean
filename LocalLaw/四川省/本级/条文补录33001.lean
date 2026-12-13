import Std

/- 地方条文的局部翻译。只核对本条明列条件，不对个人作法律或医学判断。
   确认权利状态、不能行使权利及主管机关决定均取自外部查证。未明不等同否定，不能只看诊断名称或仅凭羁押作结论。
   涉及村民年龄时以原条所定截止日的实足周岁为准。二元组第一项为选举权，第二项为被选举权。
   羁押期间的分支以原条限定的案件、对象及程序阶段均满足为前提，不推及其他羁押情形。 -/
namespace LocalLaw.Supplement

/- 《四川省《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》实施办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd8a122c4f8d
原文节选
第二十五条（节选）　精神病患者不能行使选举权利的，经选举委员会确认，不列入选民名单
选民登记所需的独立确认
-/
def registerExclusion_9dd5f7b353fc_25 (specifiedPerson unable commissionConfirmed : Bool) : Bool :=
  specifiedPerson && unable && commissionConfirmed
theorem rule_9dd5f7b353fc_25 (s u : Bool) :
    registerExclusion_9dd5f7b353fc_25 s u false = false := by simp [registerExclusion_9dd5f7b353fc_25]
example : registerExclusion_9dd5f7b353fc_25 true true true = true := by decide
example : registerExclusion_9dd5f7b353fc_25 true false true = false := by decide
example : registerExclusion_9dd5f7b353fc_25 true false false = false := by decide

end LocalLaw.Supplement
