import Std

/- 《苏州市非物质文化遗产保护条例》
苏州市人民代表大会常务委员会 · 索引公布日 2013-09-30
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8c229099a
-/

namespace LocalLaw.«江苏省».«苏州市».«苏州市非物质文化遗产保护条例»

/- 原文
第四条　非物质文化遗产保护工作应当贯彻保护为主、抢救第一、合理利用、传承发展的方针，处理好政府和社会、事业和产业、保护和利用的关系。
-/

/- 非物质文化遗产保护工作的方针。保护工作贯彻保护为主、抢救第一、合理利用、传承发展，并处理好政府和社会、事业和产业、保护和利用三组关系。 -/
def heritageProtectionWork (protectionFirst rescueFirst reasonableUse transmission
    governmentSociety publicServiceIndustry protectionUse : Bool) : Bool :=
  protectionFirst && rescueFirst && reasonableUse && transmission &&
    governmentSociety && publicServiceIndustry && protectionUse

theorem heritageWorkRequiresRescueAndBalance
    (protectionFirst rescueFirst reasonableUse transmission governmentSociety publicServiceIndustry protectionUse : Bool)
    (h : heritageProtectionWork protectionFirst rescueFirst reasonableUse transmission
      governmentSociety publicServiceIndustry protectionUse = true) :
    rescueFirst = true ∧ protectionUse = true := by
  cases rescueFirst <;> cases protectionUse <;> simp [heritageProtectionWork] at h ⊢

example : heritageProtectionWork true true true true true true true = true := by decide
example : heritageProtectionWork true false true true true true true = false := by decide
example : heritageProtectionWork true true true true true true false = false := by decide

/- 原文
第二十三条　在有效保护的基础上，公民、法人和其他组织可以合理利用非物质文化遗产资源，开发具有地方特色的传统文化产品、服务和旅游项目。
市、县级市（区）和镇人民政府应当对符合本地文化传统特色的民俗节庆加强保护，鼓励、支持单位和个人结合民俗节庆开展非物质文化遗产代表性项目的展示、展演等活动。
-/

/- 非遗资源合理利用和民俗节庆保护。公民、法人和其他组织可在有效保护基础上合理利用非遗资源，开发具地方特色的传统文化产品、服务和旅游项目。市、县级市（区）和镇政府应加强保护具有本地传统特色的民俗节庆，并鼓励支持结合节庆展示、展演代表性项目。 -/
def heritageDevelopmentPermitted
    (eligibleDeveloper effectiveProtection reasonableUse localTraditionalProject : Bool) : Bool :=
  eligibleDeveloper && effectiveProtection && reasonableUse && localTraditionalProject

def folkFestivalProtectionApplies (coveredLocalGovernment localTraditionalFestival : Bool) : Bool :=
  coveredLocalGovernment && localTraditionalFestival

theorem heritageDevelopmentRequiresProtection
    (eligibleDeveloper effectiveProtection reasonableUse localTraditionalProject : Bool)
    (h : heritageDevelopmentPermitted eligibleDeveloper effectiveProtection reasonableUse localTraditionalProject = true) :
    effectiveProtection = true := by
  cases effectiveProtection <;> simp [heritageDevelopmentPermitted] at h ⊢

example : heritageDevelopmentPermitted true true true true = true := by decide
example : heritageDevelopmentPermitted true false true true = false := by decide
example : folkFestivalProtectionApplies true true = true := by decide
example : folkFestivalProtectionApplies true false = false := by decide

end LocalLaw.«江苏省».«苏州市».«苏州市非物质文化遗产保护条例»
