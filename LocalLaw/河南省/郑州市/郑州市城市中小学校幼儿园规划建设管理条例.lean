import Std

/- 《郑州市城市中小学校幼儿园规划建设管理条例》
郑州市人民代表大会常务委员会 · 索引公布日 2020-08-05，施行日 2020-08-05
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174c34a4fcb014a
-/

namespace LocalLaw.«河南省».«郑州市».«郑州市城市中小学校幼儿园规划建设管理条例»

/- 原文
第二条　本条例所称中小学校、幼儿园，是指全日制小学、初中、普通高中、中等职业学校、特殊教育学校及幼儿园。
-/

/- 学校和幼儿园定义。幼儿园属于定义范围。小学、初中、普通高中、中等职业学校和特殊教育学校按全日制条件判断。 -/
inductive Institution where
  | primary | juniorHigh | generalSeniorHigh | secondaryVocational
  | specialEducation | kindergarten | other

def coveredInstitution (institution : Institution) (fullTime : Bool) : Bool :=
  match institution with
  | .primary | .juniorHigh | .generalSeniorHigh | .secondaryVocational
  | .specialEducation => fullTime
  | .kindergarten => true
  | .other => false

theorem partTimeVocationalSchoolExcluded :
    coveredInstitution .secondaryVocational false = false := rfl

example : coveredInstitution .kindergarten false = true := rfl
example : coveredInstitution .other true = false := rfl

end LocalLaw.«河南省».«郑州市».«郑州市城市中小学校幼儿园规划建设管理条例»
