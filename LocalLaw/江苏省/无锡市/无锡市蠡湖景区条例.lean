import Std

/- 《无锡市蠡湖景区条例》
无锡市人民代表大会常务委员会 · 索引公布日 2018-09-21，施行日 2018-11-01
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf3ae22844d4
-/

namespace LocalLaw.«江苏省».«无锡市».«无锡市蠡湖景区条例»

/- 原文
第十八条　蠡湖景区内从事经营性活动的，应当与景区管理机构签订协议，并依法缴纳风景名胜资源有偿使用费，专项用于蠡湖景区保护和管理。
蠡湖景区水域内旅游项目的经营者，由景区管理机构通过公开竞争的方式确定。
-/

/- 景区经营性活动。景区内经营须签协议、缴费用；水域旅游经营者另须经公开竞争确定。 -/
def businessConditions (signed paid : Bool) : Prop := signed = true ∧ paid = true

def waterTourismConditions (signed paid publiclySelected : Bool) : Prop :=
  businessConditions signed paid ∧ publiclySelected = true

theorem waterTourismNeedsPublicSelection (signed paid publiclySelected : Bool)
    (conditions : waterTourismConditions signed paid publiclySelected) :
    publiclySelected = true := conditions.2

example : waterTourismConditions true true true := ⟨⟨rfl, rfl⟩, rfl⟩
example : ¬ waterTourismConditions true true false := by
  intro h
  cases h.2

/- 原文
第二十条　在蠡湖景区内从事下列活动，应当经景区管理机构审核，并依法报有关部门批准：
（一）设置、张贴商业广告，设立指引标识；
（二）砍伐、移植、修剪树木；
（三）占用、挖掘道路或者绿地，埋设管线。
-/

/- 景区内列举活动。商业广告及指引标识、树木处置、占挖道路绿地及埋设管线均须经景区管理机构审核并依法报部门批准。 -/
inductive ReviewedActivity where
  | advertisementsOrSigns
  | treeWork
  | roadsGreenSpaceOrPipelines

def listedActivityClearance (_activity : ReviewedActivity) (reviewed approved : Bool) : Prop :=
  reviewed = true ∧ approved = true

theorem listedActivityNeedsDepartmentApproval (activity : ReviewedActivity) (reviewed : Bool) :
    ¬ listedActivityClearance activity reviewed false := by
  intro h
  cases h.2

example : listedActivityClearance .treeWork true true := ⟨rfl, rfl⟩
example : ¬ listedActivityClearance .advertisementsOrSigns false true := by
  intro h
  cases h.1

end LocalLaw.«江苏省».«无锡市».«无锡市蠡湖景区条例»
