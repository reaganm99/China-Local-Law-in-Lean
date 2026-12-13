import Std

/- 《辽宁省宗教事务条例》
辽宁省人民代表大会常务委员会 · 索引公布日 2023-11-17，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1fe96b7364be
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省宗教事务条例»

/- 原文
第二十一条　宗教活动场所应当加强内部管理，依照有关法律、法规、规章的规定，建立健全人员、财务、资产、会计、档案、治安、消防、文物保护、食品安全、卫生防疫等管理制度，接受当地人民政府有关部门的指导、监督、检查。
-/

/- 当地有关部门的一般行政管理。区分当地政府有关部门的指导、监督、检查，并仅建模场所对这些活动的接受义务 -/
def acceptsLocalOversight (guidance supervision inspection : Bool) : Bool :=
  guidance && supervision && inspection

theorem article21_inspectionRequired :
    acceptsLocalOversight true true false = false := by
  decide

example : acceptsLocalOversight true true true = true := by decide
example : acceptsLocalOversight false true true = false := by decide

/- 原文
第三十六条　违反本条例规定的行为，由宗教事务部门及有关部门依照有关法律、法规予以处罚。
-/

/- 行政处罚的依据和部门。以违反条例、具有相关法律法规依据和经确认属法定部门职权作为处罚路径的共同条件 -/
def scopeForAdministrativePenalty (violation legalBasis competentDepartment : Bool) : Bool :=
  violation && legalBasis && competentDepartment

theorem article36_requiresLegalBasis (competentDepartment : Bool) :
    scopeForAdministrativePenalty true false competentDepartment = false := by
  rfl

example : scopeForAdministrativePenalty true true true = true := by decide
example : scopeForAdministrativePenalty true true false = false := by decide
example : scopeForAdministrativePenalty false true true = false := by decide

end LocalLaw.«辽宁省».«本级».«辽宁省宗教事务条例»
