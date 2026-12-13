import Std

/- 《沈阳市政务数据资源共享开放条例》
沈阳市人民代表大会常务委员会 · 索引公布日 2020-08-14，施行日 2020-10-01
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747aee1d6309f8
-/

namespace LocalLaw.«辽宁省».«沈阳市».«沈阳市政务数据资源共享开放条例»

/- 原文
第二十五条　无条件开放类政务数据资源，政务部门应当按照政务数据资源开放目录，通过开放平台，以可机读标准格式主动向社会开放，公民、法人和其他组织无需申请即可以通过开放平台在线访问、获取。
-/

/- 限已经归类为无条件开放的政务数据资源。依目录主动经开放平台以可机读标准格式开放，并使公众无需申请即可在线访问和获取。资源分类及格式是否符合标准由外部认定 -/
def Article25 (unconditional followsCatalog viaOpenPlatform machineReadable proactive
    onlineAccessAndAcquisition noApplicationRequired : Prop) : Prop :=
  unconditional →
    followsCatalog ∧ viaOpenPlatform ∧ machineReadable ∧ proactive ∧
      onlineAccessAndAcquisition ∧ noApplicationRequired

theorem article25_requires_application_free_access
    {unconditional followsCatalog viaOpenPlatform machineReadable proactive
      onlineAccessAndAcquisition noApplicationRequired : Prop}
    (complies : Article25 unconditional followsCatalog viaOpenPlatform machineReadable proactive
      onlineAccessAndAcquisition noApplicationRequired)
    (openCategory : unconditional) : noApplicationRequired :=
  (complies openCategory).2.2.2.2.2

example : Article25 True True True True True True True := by unfold Article25; decide
example : ¬ Article25 True True True True True True False := by unfold Article25; decide

/- 原文
第二十七条　不予开放和依申请开放的政务数据资源，政务部门应当将不予开放和限制开放的相关依据向社会公开。
-/

/- 限政务部门对不予开放和依申请开放数据资源的依据公开。相应开放分类由外部认定，所公开对象为不予开放或限制开放的相关依据 -/
def Article27 (closed onApplication closedBasisPublic restrictedBasisPublic : Prop) : Prop :=
  (closed → closedBasisPublic) ∧ (onApplication → restrictedBasisPublic)

theorem article27_application_category_requires_public_basis
    {closed onApplication closedBasisPublic restrictedBasisPublic : Prop}
    (complies : Article27 closed onApplication closedBasisPublic restrictedBasisPublic)
    (category : onApplication) : restrictedBasisPublic :=
  complies.2 category

example : Article27 False True False True := by unfold Article27; decide
example : ¬ Article27 False True True False := by unfold Article27; decide

end LocalLaw.«辽宁省».«沈阳市».«沈阳市政务数据资源共享开放条例»
