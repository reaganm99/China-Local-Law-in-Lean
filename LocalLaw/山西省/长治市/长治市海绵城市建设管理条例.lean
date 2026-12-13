import Std

/- 《长治市海绵城市建设管理条例》
长治市人民代表大会常务委员会 · 索引公布日 2023-04-06，施行日 2023-05-01
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831b96aa22434
-/

namespace LocalLaw.«山西省».«长治市».«长治市海绵城市建设管理条例»

/- 原文
第十六条　市住房和城乡建设主管部门应当会同有关部门，结合本地实际确定可以不进行海绵城市建设的建设工程项目类别，并向社会公布。
-/

/- 可不进行海绵城市建设的工程项目类别。市住房和城乡建设主管部门会同有关部门，结合本地实际确定类别并向社会公布。 -/
def exemptionCategoryProcedure (jointlyDetermined reflectsLocalConditions publiclyAnnounced : Bool) : Bool :=
  jointlyDetermined && reflectsLocalConditions && publiclyAnnounced

theorem undisclosedCategoryProcedureIncomplete (jointlyDetermined reflectsLocalConditions : Bool) :
    exemptionCategoryProcedure jointlyDetermined reflectsLocalConditions false = false := by
  cases jointlyDetermined <;> cases reflectsLocalConditions <;> rfl

example : exemptionCategoryProcedure true true true = true := rfl
example : exemptionCategoryProcedure false true true = false := rfl

end LocalLaw.«山西省».«长治市».«长治市海绵城市建设管理条例»
