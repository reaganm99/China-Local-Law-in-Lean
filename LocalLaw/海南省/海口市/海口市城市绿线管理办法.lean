import Std

/- 《海口市城市绿线管理办法》
海口市人民代表大会常务委员会 · 索引公布日 2011-08-15
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fd8095042
-/

namespace LocalLaw.«海南省».«海口市».«海口市城市绿线管理办法»

/- 原文
第十一条　道路绿地、海岸带防护绿地、江河两岸绿地和水库周边绿地等划定绿线的具体标准，按照国家及省、市相关规定执行。
-/

/- 道路、海岸带防护、江河两岸、水库周边等绿地。具体划线标准依照国家、省、市各层级相关规定执行。 -/
def satisfiesApplicableRule (applicable followed : Bool) : Bool :=
  !applicable || followed

def greenLineStandardsMet
    (nationalApplies nationalFollowed provincialApplies provincialFollowed
      municipalApplies municipalFollowed : Bool) : Bool :=
  satisfiesApplicableRule nationalApplies nationalFollowed &&
  satisfiesApplicableRule provincialApplies provincialFollowed &&
  satisfiesApplicableRule municipalApplies municipalFollowed

theorem green_line_requires_applicable_provincial_rules
    (nationalApplies nationalFollowed municipalApplies municipalFollowed : Bool) :
    greenLineStandardsMet nationalApplies nationalFollowed true false
      municipalApplies municipalFollowed = false := by
  simp [greenLineStandardsMet, satisfiesApplicableRule]

example : greenLineStandardsMet true true false false true true = true := rfl
example : greenLineStandardsMet true true true false true true = false := rfl

end LocalLaw.«海南省».«海口市».«海口市城市绿线管理办法»
