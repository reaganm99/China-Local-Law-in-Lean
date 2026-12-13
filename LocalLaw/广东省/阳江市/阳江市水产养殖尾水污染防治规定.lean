import Std

/- 《阳江市水产养殖尾水污染防治规定》
阳江市人民代表大会常务委员会 · 索引公布日 2025-01-23，施行日 2025-03-01
https://flk.npc.gov.cn/detail?id=ff808181927f12760194ded876aa037b
-/

namespace LocalLaw.«广东省».«阳江市».«阳江市水产养殖尾水污染防治规定»

/- 原文
第八条　水产养殖生产者应当合理使用水产养殖用兽药、饲料、饵料、添加剂等水产养殖投入品，并做好使用记录，不得使用含有毒有害物质的水产养殖用兽药、饲料、饵料、添加剂等，从源头防止水产养殖尾水污染。
县级以上人民政府渔业主管部门应当加强水产养殖投入品监督管理。将水环境改良剂等制品依法纳入管理，加强水产养殖用药指导，严格落实兽药安全使用管理规定、兽用处方药管理制度以及饲料使用管理制度，加强对水产养殖投入品使用的执法检查。
县级以上人民政府渔业主管部门应当推广疫苗免疫、生态防控措施，推进水产养殖用兽药减量。
-/

/- 第一款投入品使用记录义务。生产者使用养殖投入品时须做好使用记录。 -/
def inputRecordRequirement (used documented : Bool) : Bool :=
  !used || documented

theorem undocumentedUseFails : inputRecordRequirement true false = false := by decide

example : inputRecordRequirement true true = true := by decide
example : inputRecordRequirement true false = false := by decide

/- 原文
第二十六条　符合条件的镇人民政府、街道办事处可以依照《中华人民共和国行政处罚法》和省人民政府的决定，行使本法规规定的由县级人民政府部门行使的行政处罚权。
-/

/- 行政处罚权下放。符合条件的镇政府或街道办须依行政处罚法和省政府决定行使所涉县级行政处罚权。 -/
def delegatedPenaltyPower (townOrStreet eligible lawBasis provincialBasis : Bool) : Bool :=
  townOrStreet && eligible && lawBasis && provincialBasis

theorem provincialDecisionRequired (townOrStreet eligible lawBasis : Bool) :
    delegatedPenaltyPower townOrStreet eligible lawBasis false = false := by
  cases townOrStreet <;> cases eligible <;> cases lawBasis <;> decide

example : delegatedPenaltyPower true true true true = true := by decide
example : delegatedPenaltyPower true false true true = false := by decide

end LocalLaw.«广东省».«阳江市».«阳江市水产养殖尾水污染防治规定»
