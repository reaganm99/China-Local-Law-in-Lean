import Std

/-
《北京市基本农田保护条例》 · 1994年5月21日通过，2016年11月25日修正
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d854f1174c
-/

namespace LocalLaw.«北京市».«基本农田保护»

/- 原文
第八条　市人民政府对基本农田面积实行指标控制。全市基本农田划定方案由市土地、农业行政主管部门制定，报市人民政府批准。

区人民政府根据全市基本农田划定方案，结合当地实际情况，制定具体方案，报市人民政府批准后组织实施。

任何单位和个人不得擅自改变基本农田划定方案。确需改变的，必须报经原批准机关批准。
-/

-- 仅建模第三款对基本农田划定方案变更的要求。
@[reducible]
def designationChangeMeetsArticle (necessary approvedByOriginalAuthority : Bool) : Prop :=
  necessary = true ∧ approvedByOriginalAuthority = true

theorem changeNeedsOriginalApproval (approved : Bool) :
    designationChangeMeetsArticle true approved ↔ approved = true := by
  simp [designationChangeMeetsArticle]

example : designationChangeMeetsArticle true true := by decide
example : ¬ designationChangeMeetsArticle true false := by decide
example : ¬ designationChangeMeetsArticle false true := by decide

/- 原文
第十条　基本农田的划定，由乡、镇人民政府负责。划定的基本农田面积不得低于上级人民政府下达的指标，并应当绘图、登记、造册，建立档案。

划定的基本农田，由区人民政府批准，并予以公布。
-/

-- 限于乡镇人民政府负责的划定，两项面积使用同一计量单位。
@[reducible]
def designationMeetsArticle
    (target area : Nat) (mapped registered listed archived districtApproved published : Bool) :
    Prop :=
  target ≤ area ∧ mapped = true ∧ registered = true ∧ listed = true ∧
    archived = true ∧ districtApproved = true ∧ published = true

theorem designationMeetsTargetAndPublication {target area : Nat}
    {mapped registered listed archived districtApproved published : Bool}
    (h : designationMeetsArticle target area mapped registered listed archived districtApproved
      published) : target ≤ area ∧ districtApproved = true ∧ published = true := by
  obtain ⟨minimum, _, _, _, _, approval, publication⟩ := h
  exact ⟨minimum, approval, publication⟩

example : designationMeetsArticle 100 100 true true true true true true := by decide
example : ¬ designationMeetsArticle 100 99 true true true true true true := by decide
example : ¬ designationMeetsArticle 100 100 true true true true true false := by decide

end LocalLaw.«北京市».«基本农田保护»


/- 《北京市基本农田保护条例》
北京市人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016127d854f1174c
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d854f1174c
-/

namespace LocalLaw.«北京市».«本级».«北京市基本农田保护条例».Extra13

/- 原文
第十三条　严格控制征收、占用基本农田。除国务院批准的国家重点工程外，其他建设项目禁止征收、占用基本农田。
-/

/- 基本农田征占限制与批准例外。建设项目禁止征收占用基本农田，国务院批准国家重点工程除外 -/
def basicFarmlandOccupationBan (constructionProject takesOrOccupiesBasicFarmland nationalPriorityProject stateCouncilApproved : Bool) : Bool :=
  constructionProject && takesOrOccupiesBasicFarmland && !(nationalPriorityProject && stateCouncilApproved)

theorem basicFarmlandOccupationBanBoundary :
    basicFarmlandOccupationBan true true true false = true ∧ basicFarmlandOccupationBan true true true true = false := by decide

example : basicFarmlandOccupationBan true true true false = true := by decide
example : basicFarmlandOccupationBan true true true true = false := by decide

end LocalLaw.«北京市».«本级».«北京市基本农田保护条例».Extra13
