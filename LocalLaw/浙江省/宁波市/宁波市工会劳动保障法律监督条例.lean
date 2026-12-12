import Std

/- 《宁波市工会劳动保障法律监督条例》
宁波市人民代表大会常务委员会 · 索引公布日 2006-12-11
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d7b384ded
-/

namespace LocalLaw.«浙江省».«宁波市».«宁波市工会劳动保障法律监督条例»

/- 原文
第十一条　工会劳动保障法律监督员应当熟悉劳动保障法律法规，具有履行职责所需的政策水平和工作能力，奉公守法，清正廉洁，热心为职工群众服务，并接受必要的培训。
-/

/- 监督员资格与培训。将法律知识、履职能力、行为要求、服务意愿和培训分别记录。 -/
def qualified (lawKnowledge policyLevel workAbility lawful integrity service training : Bool) : Bool :=
  lawKnowledge && policyLevel && workAbility && lawful && integrity && service && training

theorem trainingRequired (knowledge policy ability lawful integrity service : Bool) :
    qualified knowledge policy ability lawful integrity service false = false := by
  simp [qualified]

example : qualified true true true true true true true = true := by decide
example : qualified true true true true true true false = false := by decide

/- 原文
第二十五条　工会及其劳动保障法律监督委员会对有违反劳动保障法律、法规、规章行为，又拒不改正的用人单位，可以通过新闻媒体进行披露、批评，有关新闻单位应当予以支持。
-/

/- 新闻媒体披露与支持。工会及其监督委员会对违法且拒不改正的用人单位有权通过媒体披露、批评，有关新闻单位应予支持。 -/
def mayDisclose (unionOrCommittee employerViolates refusesCorrection : Bool) : Bool :=
  unionOrCommittee && employerViolates && refusesCorrection

def mediaMustSupport (relevantMedia permittedDisclosure : Bool) : Bool :=
  relevantMedia && permittedDisclosure

theorem refusalRequired (supervisor violation : Bool) :
    mayDisclose supervisor violation false = false := by
  simp [mayDisclose]

example : mediaMustSupport true (mayDisclose true true true) = true := by decide
example : mediaMustSupport true (mayDisclose true true false) = false := by decide

end LocalLaw.«浙江省».«宁波市».«宁波市工会劳动保障法律监督条例»
