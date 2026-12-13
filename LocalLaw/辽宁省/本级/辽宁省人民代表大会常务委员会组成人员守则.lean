import Std

/- 《辽宁省人民代表大会常务委员会组成人员守则》
辽宁省人民代表大会常务委员会 · 索引公布日 2013-05-30
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802316243c6
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省人民代表大会常务委员会组成人员守则»

/- 原文
第二条　常委会组成人员应当坚持以邓小平理论、"三个代表"重要思想、科学发展观为指导，坚持中国共产党的领导，坚持人民代表大会制度，致力于社会主义民主和法制建设，模范遵守宪法、法律和法规，全心全意为人民服务，保持清正廉洁，保守国家秘密，遵守外事纪律，自觉接受人大代表和人民群众的监督。
-/

/- 遵守法规与接受监督。组成人员须模范遵守宪法、法律和法规，并自觉接受人大代表和人民群众的监督 -/
def meetsSelectedMemberDuties
    (observesConstitution observesLaws observesRegulations
      acceptsRepresentativeOversight acceptsPublicOversight : Bool) : Bool :=
  observesConstitution && observesLaws && observesRegulations &&
    acceptsRepresentativeOversight && acceptsPublicOversight

theorem missingPublicOversightFails (representativeOversight : Bool) :
    meetsSelectedMemberDuties true true true representativeOversight false = false := by
  cases representativeOversight <;> rfl

example : meetsSelectedMemberDuties true true true true true = true := rfl
example : meetsSelectedMemberDuties true true false true true = false := rfl

end LocalLaw.«辽宁省».«本级».«辽宁省人民代表大会常务委员会组成人员守则»
