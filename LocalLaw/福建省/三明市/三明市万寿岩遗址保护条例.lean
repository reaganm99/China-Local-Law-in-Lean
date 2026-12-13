import Std

/- 《三明市万寿岩遗址保护条例》
三明市人民代表大会常务委员会 · 索引公布日 2017-09-29，施行日 2017-10-01
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820be686263
-/

namespace LocalLaw.«福建省».«三明市».«三明市万寿岩遗址保护条例»

/- 原文
第十条　在万寿岩遗址保护范围内，除符合万寿岩遗址保护规划并经依法批准外，不得进行工程建设或者爆破、钻探、挖掘等作业。
在遗址建设控制地带内进行工程建设，工程设计方案应当符合万寿岩遗址保护规划并经依法批准，建设工程的体量、风格、高度、色彩等应当与遗址景观相协调，不得破坏遗址历史风貌。
-/

/- 第一款工程建设的规划和批准程序。遗址保护范围内工程建设须符合保护规划并依法获批 -/
def constructionMeetsProcedure (planCompliant authorized : Bool) : Bool :=
  planCompliant && authorized

theorem constructionRequiresApproval (planCompliant : Bool) :
    constructionMeetsProcedure planCompliant false = false := by
  cases planCompliant <;> rfl

example : constructionMeetsProcedure true true = true := by decide
example : constructionMeetsProcedure false true = false := by decide

end LocalLaw.«福建省».«三明市».«三明市万寿岩遗址保护条例»
