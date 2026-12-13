import Std

/- 《甘南藏族自治州合作城区面山绿化条例》
甘南藏族自治州人民代表大会常务委员会 · 索引公布日 2023-08-30，施行日 2023-10-01
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a874b1e8630f4
-/

namespace LocalLaw.«甘肃省».«甘南藏族自治州».«甘南藏族自治州合作城区面山绿化条例»

/- 原文
第十八条　任何单位和个人不得擅自占用面山区域绿化用地。
国家、省、州列重大项目及公益性民生项目，确需占用林地的，用地单位应当按照相关法律法规规定办理用地及其他相关手续。
林权所有人在不破坏生态和不影响林木生长的前提下，经合作市人民政府林业和草原主管部门审核同意，可适度在面山绿化区域内发展生态旅游。占用人应当按照占一补一、占补平衡原则补植树木，确保面山绿化保有量不减少。
-/

/- 面山绿化区域内林权所有人适度发展生态旅游。生态和林木生长均须不受损害，并经合作市林业和草原主管部门审核同意 -/
def hillsideTourismPermitted
    (owner inHillsideArea moderate ecologyIntact growthUnaffected approved : Bool) : Bool :=
  owner && inHillsideArea && moderate && ecologyIntact && growthUnaffected && approved

theorem growthImpactDefeatsTourismPermission :
    hillsideTourismPermitted true true true true false true = false := by
  rfl

example : hillsideTourismPermitted true true true true true true = true := by decide
example : hillsideTourismPermitted true true true true true false = false := by decide

/- 原文
第二十九条　违反本条例规定，损毁绿化设施的，由合作市人民政府林业和草原主管部门责令停止侵害，恢复原状，可以并处五百元以上一千元以下罚款；造成损失的，应当负赔偿责任；应当给予治安管理处罚的，依照《中华人民共和国治安管理处罚法》的有关规定处罚；构成犯罪的，依法追究刑事责任。
-/

/- 损毁绿化设施的并处罚款。损毁绿化设施时可以并处五百元以上一千元以下罚款 -/
def facilityFineAvailable (damagedFacility : Bool) (yuan : Nat) : Prop :=
  damagedFacility = true ∧ 500 ≤ yuan ∧ yuan ≤ 1000

theorem facilityFineEndpoints :
    facilityFineAvailable true 500 ∧ facilityFineAvailable true 1000 := by
  unfold facilityFineAvailable
  decide

example : facilityFineAvailable true 800 := by
  unfold facilityFineAvailable
  decide
example : ¬ facilityFineAvailable true 1001 := by
  unfold facilityFineAvailable
  decide

end LocalLaw.«甘肃省».«甘南藏族自治州».«甘南藏族自治州合作城区面山绿化条例»


/- 《甘南藏族自治州合作城区面山绿化条例》
甘南藏族自治州人民代表大会常务委员会 · 索引公布日 2023-08-30，施行日 2023-10-01
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a874b1e8630f4
-/

namespace LocalLaw.«甘肃省».«甘南藏族自治州».«甘南藏族自治州合作城区面山绿化条例».Extra3

/- 原文
第三条　合作城区面山区域绿化工作坚持尊重自然、科学规划，生态优先、合理利用，政府主导、公众参与，分级负责、以市为主的原则。
-/

/- 面山绿化工作的组织原则。合作城区面山绿化坚持政府主导、公众参与、分级负责、以市为主，并重视科学规划及生态优先 -/
def hezuoGreeningGovernancePrinciples (governmentLed publicParticipation tieredResponsibility cityPrimary scientificPlanning ecologyPriority : Bool) : Bool :=
  governmentLed && publicParticipation && tieredResponsibility && cityPrimary && scientificPlanning && ecologyPriority

theorem hezuoGreeningGovernancePrinciplesBoundary :
    hezuoGreeningGovernancePrinciples true true true true true true = true ∧ hezuoGreeningGovernancePrinciples true true true true true false = false := by decide

example : hezuoGreeningGovernancePrinciples true true true true true true = true := by decide
example : hezuoGreeningGovernancePrinciples true true true true true false = false := by decide

end LocalLaw.«甘肃省».«甘南藏族自治州».«甘南藏族自治州合作城区面山绿化条例».Extra3
