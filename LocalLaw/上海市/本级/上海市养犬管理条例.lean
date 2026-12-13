import Std

/- 《上海市养犬管理条例》
上海市人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161285ce97d1c24
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ce97d1c24
-/

namespace LocalLaw.«上海市».«本级».«上海市养犬管理条例»

/- 原文
第三十二条　本市设立的犬只收容所，负责收容下列犬只：
（一）走失犬只；
（二）流浪犬只；
（三）养犬人送交的犬只；
（四）因养犬人违反本条例规定被收容的犬只。
-/

/- 全条。本市设立的犬只收容所负责收容走失、流浪、养犬人送交或因养犬人违反本条例规定被收容的犬只。 -/
def cityShelterScope (lost stray surrendered takenForViolation : Bool) : Bool :=
  lost || stray || surrendered || takenForViolation

theorem violationIntakeWithinShelterScope (lost stray surrendered violation : Bool)
    (h : violation = true) : cityShelterScope lost stray surrendered violation = true := by
  simp [cityShelterScope, h]

example : cityShelterScope false true false false = true := by decide
example : cityShelterScope false false false false = false := by decide

/- 原文
第三十六条　相关行业协会、动物保护组织等社会团体经市公安部门认可，可以开展犬只的收容、领养工作，收容、领养的犬只不得用于经营活动。公安部门可以通过购买服务等形式予以支持，并履行监督职责。
-/

/- 第一句。相关社会团体须经市公安部门认可方可开展收容、领养，收容、领养的犬只不得用于经营活动。 -/
def organizationIntakeComplies (recognized usedForBusiness : Bool) : Prop :=
  recognized = true ∧ usedForBusiness = false

theorem recognizedOrganizationCannotUseDogsForBusiness (recognized business : Bool)
    (hbusiness : business = true) : ¬ organizationIntakeComplies recognized business := by
  intro h
  rw [hbusiness] at h
  cases h.2

example : organizationIntakeComplies true false := ⟨rfl, rfl⟩
example : ¬ organizationIntakeComplies true true :=
  recognizedOrganizationCannotUseDogsForBusiness true true rfl

end LocalLaw.«上海市».«本级».«上海市养犬管理条例»
