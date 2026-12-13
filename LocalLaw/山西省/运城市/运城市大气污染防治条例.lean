import Std

/- 《运城市大气污染防治条例》
运城市人民代表大会常务委员会 · 索引公布日 2019-12-10，施行日 2020-03-01
https://flk.npc.gov.cn/detail?id=ff808081713927d1017180bbec2656b2
-/

namespace LocalLaw.«山西省».«运城市».«运城市大气污染防治条例»

/- 原文
第二十九条　违反本条例第十五条第二款规定，机动车向大气排放污染物超过规定的排放标准，或者正常状态下排放黑烟等明显可视大气污染物的机动车上道路行驶的，由市、县（市、区）人民政府公安机关交通管理部门依法予以处罚。
-/

/- 机动车排放违法的处罚触发情形。机动车排放超标，或正常状态下排放明显可视污染物的机动车上道路行驶，由市或县级公安机关交通管理部门依法处罚 -/
def triggersArticle29 (aboveStandard normalState visiblyPolluting onRoad : Bool) : Bool :=
  aboveStandard || (normalState && visiblyPolluting && onRoad)

theorem visibleEmissionBranchRequiresAllConditions
    (normalState visiblyPolluting onRoad : Bool) :
    triggersArticle29 false normalState visiblyPolluting onRoad = true ↔
      normalState = true ∧ visiblyPolluting = true ∧ onRoad = true := by
  cases normalState <;> cases visiblyPolluting <;> cases onRoad <;> decide

example : triggersArticle29 true false false false = true := by decide
example : triggersArticle29 false true true true = true := by decide
example : triggersArticle29 false true true false = false := by decide
example : triggersArticle29 false false true true = false := by decide

end LocalLaw.«山西省».«运城市».«运城市大气污染防治条例»
