import Std

/- 《三门峡市红色资源保护利用条例》
三门峡市人民代表大会常务委员会 · 索引公布日 2022-11-15，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ec4d1d3f5a5f
-/

namespace LocalLaw.«河南省».«三门峡市».«三门峡市红色资源保护利用条例»

/- 原文
第三条　本条例所称红色资源，是指中国共产党领导人民在新民主主义革命时期、社会主义革命和建设时期、改革开放和社会主义现代化建设新时期、中国特色社会主义新时代所形成的具有重要历史价值、教育意义、纪念意义的下列物质资源和精神资源：
（一）与重要事件、重要机构、重要会议、重要人物等有关的重要旧址、遗址、纪念设施或者场所等；
（二）烈士陵园、纪念堂馆、纪念碑亭、纪念塑像、烈士墓等纪念设施；
（三）重要档案、文献、手稿、图片、声像资料和实物等；
（四）其他具有代表性的红色资源。
-/

/- 红色资源形成背景及法定价值。列明时期内在中国共产党领导人民过程中形成的资源须具备条文规定的价值意义并落入法定类别。 -/
def qualifiesAsRedResource (coveredPeriod partyLed statedValue coveredCategory : Bool) : Bool :=
  coveredPeriod && partyLed && statedValue && coveredCategory
theorem redResourceRequiresCategory (period led value : Bool) :
    qualifiesAsRedResource period led value false = false := by
  simp [qualifiesAsRedResource]
example : qualifiesAsRedResource true true true true = true := by decide
example : qualifiesAsRedResource true true false true = false := by decide

end LocalLaw.«河南省».«三门峡市».«三门峡市红色资源保护利用条例»
