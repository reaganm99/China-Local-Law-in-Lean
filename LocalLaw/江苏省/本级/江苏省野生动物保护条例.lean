import Std

/- 《江苏省野生动物保护条例》
江苏省人民代表大会常务委员会 · 索引公布日 2026-07-31，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bc55f8a164b
-/

namespace LocalLaw.«江苏省».«本级».«江苏省野生动物保护条例»

/- 原文
第七条　县级以上地方人民政府林业、渔业渔政主管部门（以下统称野生动物保护主管部门）分别主管本行政区域内陆生、水生野生动物保护工作。
县级以上地方人民政府有关部门按照职责分工，共同做好野生动物保护工作。
乡镇人民政府、街道办事处协助做好本行政区域内野生动物保护工作。
-/

/- 第一款。县级以上地方人民政府林业和渔业渔政主管部门分别主管本行政区域内陆生和水生野生动物保护工作 -/
inductive ProtectionAuthority where
  | forestry
  | fishery
  deriving DecidableEq

def protectionAuthority (countyOrAbove withinJurisdiction terrestrial : Bool) :
    Option ProtectionAuthority :=
  if countyOrAbove && withinJurisdiction then
    some (if terrestrial then .forestry else .fishery)
  else none

theorem forestryForTerrestrialMatters :
    protectionAuthority true true true = some .forestry := rfl

example : protectionAuthority true true false = some .fishery := by decide
example : protectionAuthority true false true = none := by decide
example : protectionAuthority false true false = none := by decide

/- 原文
第八条　任何单位和个人都有保护野生动物及其栖息地的义务，有权制止和举报虐待、伤害、非法利用野生动物以及侵占、破坏野生动物资源等违法行为。
对在野生动物保护、救助、宣传教育、科学研究、人工繁育等工作中做出显著成绩的单位和个人，按照国家和省有关规定予以表彰、奖励。
-/

/- 第二款。在条款所列工作中做出显著成绩的单位和个人，按照国家和省有关规定予以表彰、奖励 -/
def recognitionApplies (organization individual significantAchievement applicableRequirementsMet : Bool) :
    Bool :=
  (organization || individual) && significantAchievement && applicableRequirementsMet

theorem recognitionForOrganizationsOrIndividuals (individual : Bool) :
    recognitionApplies true individual true true = true := by
  cases individual <;> decide

example : recognitionApplies false true true true = true := by decide
example : recognitionApplies false true false true = false := by decide
example : recognitionApplies true false true false = false := by decide

end LocalLaw.«江苏省».«本级».«江苏省野生动物保护条例»
