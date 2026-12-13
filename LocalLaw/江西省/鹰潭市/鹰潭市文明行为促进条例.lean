import Std

/- 《鹰潭市文明行为促进条例》
鹰潭市人民代表大会常务委员会 · 索引公布日 2021-10-13，施行日 2022-03-01
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e094030dc205a
-/

namespace LocalLaw.«江西省».«鹰潭市».«鹰潭市文明行为促进条例»

/- 原文
第八条　支持和鼓励以下文明行为：
（一）见义勇为；
（二）无偿献血，自愿捐献人体细胞、人体组织、人体器官、遗体；
（三）参与志愿服务、慈善公益活动；
（四）拾金不昧；
（五）践行社会主义核心价值观、弘扬社会正气的其他文明行为。
-/

/- 支持和鼓励的文明行为，第（一）、（三）至（五）项。类型列举见义勇为、志愿服务、慈善公益和拾金不昧。兜底项须同时践行社会主义核心价值观并弘扬社会正气。 -/
inductive CivicConduct where
  | actBravelyForJustice
  | volunteer
  | charitableActivity
  | returnFoundProperty
  | other (practicesCoreValues promotesSocialIntegrity : Bool)

def receivesCivicSupport : CivicConduct → Bool
  | .other practicesCoreValues promotesSocialIntegrity =>
      practicesCoreValues && promotesSocialIntegrity
  | _ => true

theorem article8_volunteer_and_other_conduct (values integrity : Bool) :
    receivesCivicSupport .volunteer = true ∧
      receivesCivicSupport (.other values integrity) = (values && integrity) := by
  exact ⟨rfl, rfl⟩

example : receivesCivicSupport .returnFoundProperty = true := by decide
example : receivesCivicSupport (.other true false) = false := by decide

/- 原文
第三十条　鹰潭高新技术产业开发区管委会、龙虎山风景名胜区管委会、信江新区管委会负责本辖区内的文明行为促进工作。
-/

/- 三个管委会在各自辖区内的文明行为促进职责。按辖区确定负责机关。 -/
inductive NamedJurisdiction where
  | highTechZone
  | longhushan
  | xinjiangNewDistrict
  deriving DecidableEq

def responsibleIn (committeeJurisdiction workJurisdiction : NamedJurisdiction) : Bool :=
  decide (committeeJurisdiction = workJurisdiction)

theorem article30_longhushan_responsibility :
    responsibleIn .longhushan .longhushan = true := by decide

example : responsibleIn .xinjiangNewDistrict .xinjiangNewDistrict = true := by decide
example : responsibleIn .highTechZone .longhushan = false := by decide

end LocalLaw.«江西省».«鹰潭市».«鹰潭市文明行为促进条例»
