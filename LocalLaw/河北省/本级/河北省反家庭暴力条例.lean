import Std

/- 《河北省反家庭暴力条例》
河北省人民代表大会常务委员会 · 索引公布日 2022-11-29，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff808181844230ec01857622869d1410
-/

namespace LocalLaw.«河北省».«本级».«河北省反家庭暴力条例»

/- 原文
第三十五条　设区的市或者县级人民政府应当单独或者依托救助管理机构、福利机构设立临时庇护场所，或者通过购买服务等方式为家庭暴力受害人提供临时生活帮助。
临时庇护场所，应当有必要的经费、固定场所、设施、专业人员和安全保障措施。
-/

/- 设区的市或县级政府提供临时生活帮助的方式。可以单独设立庇护场所、依托救助管理机构或福利机构设立，或以购买服务等方式提供帮助 -/
def temporaryHelpDelivery (standalone hosted otherService : Bool) : Bool :=
  standalone || hosted || otherService

theorem shelterSatisfiesDeliveryMode (standalone hosted otherService : Bool)
    (h : standalone = true ∨ hosted = true) :
    temporaryHelpDelivery standalone hosted otherService = true := by
  rcases h with h | h <;> simp [temporaryHelpDelivery, h]

example : temporaryHelpDelivery false false true = true := by decide
example : temporaryHelpDelivery false false false = false := by decide

/- 原文
第四十一条　县级以上人民政府负责妇女儿童工作的机构在组织、协调、指导、督促有关部门做好反家庭暴力工作的过程中，发现有关部门未依法履行反家庭暴力职责的，可以向其提出督促处理意见，必要时可以提请同级人民政府开展督查。
-/

/- 妇女儿童工作机构提请同级政府督查。该机构在履职过程中发现有关部门未依法履责，必要时可以提请同级人民政府督查 -/
def mayRequestInspection (foundNonperformanceInDuties necessary : Bool) : Bool :=
  foundNonperformanceInDuties && necessary

theorem inspectionRequestRequiresNecessity (found : Bool) :
    mayRequestInspection found false = false := by
  simp [mayRequestInspection]

example : mayRequestInspection true true = true := by decide
example : mayRequestInspection false true = false := by decide

end LocalLaw.«河北省».«本级».«河北省反家庭暴力条例»
