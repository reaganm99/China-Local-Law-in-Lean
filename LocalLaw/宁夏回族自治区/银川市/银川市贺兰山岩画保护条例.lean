import Std

/- 《银川市贺兰山岩画保护条例》
银川市人民代表大会常务委员会 · 索引公布日 2012-07-06，施行日 2012-07-06
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288395e23c02
-/

namespace LocalLaw.«宁夏回族自治区».«银川市».«银川市贺兰山岩画保护条例»

/- 原文
第十一条　在贺兰山岩画保护范围内不得擅自进行与贺兰山岩画保护无关的建设工程或者爆破、钻探、挖掘等作业。
-/

/- 贺兰山岩画保护范围内的建设工程。保护范围内禁止擅自进行与岩画保护无关的建设工程。 -/
def constructionProhibited (inProtectedArea relatedToProtection authorized : Bool) : Bool :=
  inProtectedArea && !relatedToProtection && !authorized

theorem unrelated_unauthorized_construction_is_prohibited :
    constructionProhibited true false false = true := rfl

example : constructionProhibited true true false = false := rfl
example : constructionProhibited false false false = false := rfl
example : constructionProhibited true false true = false := rfl

end LocalLaw.«宁夏回族自治区».«银川市».«银川市贺兰山岩画保护条例»
