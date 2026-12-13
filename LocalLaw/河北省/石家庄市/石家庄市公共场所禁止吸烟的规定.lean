import Std

/- 《石家庄市公共场所禁止吸烟的规定》
石家庄市人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161287c2e313801
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287c2e313801
-/

namespace LocalLaw.«河北省».«石家庄市».«石家庄市公共场所禁止吸烟的规定»

/- 原文
第七条　进入禁止吸烟的公共场所的公民享有下列权利：
（一）要求吸烟者停止吸烟；
（二）要求公共场所的所在单位履行禁烟的职责；
（三）向各级爱国卫生运动委员会办公室举报违反本规定的行为。
-/

/- 禁烟场所举报权。抽取进入禁烟公共场所的公民对违反本规定行为的举报权。 -/
def articleSevenReporting (citizen enteredNoSmokingPublicPlace violation : Bool)
    (_priorStopRequest : Bool) : Bool :=
  citizen && enteredNoSmokingPublicPlace && violation

theorem priorStopRequestDoesNotConditionReporting :
    articleSevenReporting true true true false = true ∧
      articleSevenReporting true true true true = true := by decide

example : articleSevenReporting true true true false = true := by decide
example : articleSevenReporting true false true true = false := by decide

/- 原文
第九条　市、县（市）区爱国卫生运动委员会对在公共场所禁止吸烟工作中做出显著成绩的单位和个人，应当给予表彰和奖励。
-/

/- 禁烟工作表彰奖励。抽取单位或个人在公共场所禁烟工作中取得显著成绩的条件。 -/
def recognitionRequired (isUnit isIndividual significantContribution : Bool) : Bool :=
  (isUnit || isIndividual) && significantContribution

theorem qualifyingUnitsAndIndividualsBothReceiveRecognition :
    recognitionRequired true false true = true ∧
      recognitionRequired false true true = true := by decide

example : recognitionRequired true false true = true := by decide
example : recognitionRequired false true false = false := by decide

end LocalLaw.«河北省».«石家庄市».«石家庄市公共场所禁止吸烟的规定»
