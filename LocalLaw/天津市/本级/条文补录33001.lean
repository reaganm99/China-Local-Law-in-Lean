import Std

/- 地方条文的局部翻译。只核对本条明列条件，不对个人作法律或医学判断。
   确认权利状态、不能行使权利及主管机关决定均取自外部查证。未明不等同否定，不能只看诊断名称或仅凭羁押作结论。
   涉及村民年龄时以原条所定截止日的实足周岁为准。二元组第一项为选举权，第二项为被选举权。
   羁押期间的分支以原条限定的案件、对象及程序阶段均满足为前提，不推及其他羁押情形。 -/
namespace LocalLaw.Supplement

/- 《天津市区级以下人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d7647694e4f1d
原文节选
第二十五条（节选）　依照法律被剥夺政治权利的人，没有选举权和被选举权
剥夺政治权利与两项选举权能
-/
def rightsLoss_6c08b68ed8d9_25 (legallyDeprived : Option Bool) : Option (Bool × Bool) :=
  if legallyDeprived = some true then some (false, false) else none
theorem rule_6c08b68ed8d9_25 (d : Option Bool) :
    rightsLoss_6c08b68ed8d9_25 d = some (false, false) ↔ d = some true := by simp [rightsLoss_6c08b68ed8d9_25]
example : rightsLoss_6c08b68ed8d9_25 (some true) = some (false, false) := by decide
example : rightsLoss_6c08b68ed8d9_25 (some false) = none := by decide
example : rightsLoss_6c08b68ed8d9_25 none = none := by decide

end LocalLaw.Supplement
