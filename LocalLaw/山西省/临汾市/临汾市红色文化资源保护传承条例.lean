import Std

/- 《临汾市红色文化资源保护传承条例》
临汾市人民代表大会常务委员会 · 索引公布日 2023-01-11，施行日 2023-03-01
https://flk.npc.gov.cn/detail?id=ff80818186024df301860adbb58631d8
-/

namespace LocalLaw.«山西省».«临汾市».«临汾市红色文化资源保护传承条例»

/- 原文
第十三条　建设工程选址，应当避开不可移动红色文化资源；因特殊情况不能避开的，对不可移动红色文化资源应当实施原址保护。
不可移动红色文化资源无法实施原址保护，必须迁移异地保护或者拆除的，应当依照有关法律、法规执行。
-/

/- 建设工程选址与不可移动红色文化资源原址保护。以已选定的工程地址与资源发生重叠为前提，区分特殊情况确实不能避开、可原址保护及必须异地保护或拆除的情形。 -/
inductive ResourceSitingResult where
  | avoidResource
  | preserveOnSite
  | followRelocationOrRemovalLaw
  | requirementsUnmet
  deriving DecidableEq

def resourceSiting (overlap specialUnavoidable onsiteFeasible relocationOrRemovalNecessary : Bool) :
    ResourceSitingResult :=
  if !overlap then .avoidResource
  else if !specialUnavoidable then .requirementsUnmet
  else if onsiteFeasible then .preserveOnSite
  else if relocationOrRemovalNecessary then .followRelocationOrRemovalLaw
  else .requirementsUnmet

theorem preserveOnSiteWhenFeasible (necessary : Bool) :
    resourceSiting true true true necessary = .preserveOnSite := rfl

example : resourceSiting true true false true = .followRelocationOrRemovalLaw := by decide
example : resourceSiting true false true false = .requirementsUnmet := by decide

/- 原文
第十八条　鼓励向社会公众开放红色文化资源。不具备开放条件的，应当在重点区域开辟宣传展示空间，或者在合适位置设置铭牌说明。
具备条件的国有红色文化资源应当免费向社会公众开放。
除法律规定不宜公开的外，红色文化资源档案和相关数据信息应当向社会公开，便于公众查询。
-/

/- 红色文化资源开放与不具备开放条件时的宣传展示。具备开放条件的国有资源须免费开放。不具备开放条件时，可在重点区域开辟宣传展示空间，或在合适位置设置铭牌。 -/
def resourceAccessMet (openable stateOwned freePublicAccess displaySpace plaque : Bool) : Bool :=
  if openable then !stateOwned || freePublicAccess else displaySpace || plaque

theorem plaqueSatisfiesDisplay (stateOwned freePublicAccess : Bool) :
    resourceAccessMet false stateOwned freePublicAccess false true = true := rfl

example : resourceAccessMet false true false true false = true := rfl
example : resourceAccessMet false true true false false = false := rfl
example : resourceAccessMet true true false true true = false := rfl

end LocalLaw.«山西省».«临汾市».«临汾市红色文化资源保护传承条例»
