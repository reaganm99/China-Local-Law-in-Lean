import Std

/- 《湘西土家族苗族自治州浦市历史文化名镇保护管理条例》
湘西土家族苗族自治州人民代表大会常务委员会 · 索引公布日 2017-12-12，施行日 2018-03-01
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01685b12284f0ff8
-/

namespace LocalLaw.«湖南省».«湘西土家族苗族自治州».«湘西土家族苗族自治州浦市历史文化名镇保护管理条例»

/- 原文
第十七条　建设控制地带东起沅水，北至护城河，西到浦阳路，南抵陆军监狱，范围内除核心区以外总面积约一百一十二公顷。
在建设控制地带内新建、扩建活动，应当经规划、文物等主管部门批准后才能进行，并且符合以下建设控制要求：
（一）建筑层数不得超过四层，最高建筑檐口高度不得超过十三米；
（二）外观造型采用青瓦坡屋顶，色彩以黑色、白色、灰色为主调；
（三）外墙装饰应当使用与浦市历史文化名镇风貌相协调的建筑装饰材料。
-/

/- 第二款建设控制地带内新建、扩建。以厘米表示檐口高度，同时核对主管部门批准、层数、高度、屋顶、主调与外墙材料。 -/
def meetsConstructionControls (approved : Bool) (storeys eaveHeightCm : Nat)
    (tileRoof requiredMainColors compatibleWallMaterials : Bool) : Prop :=
  approved = true ∧ storeys ≤ 4 ∧ eaveHeightCm ≤ 1300 ∧
    tileRoof = true ∧ requiredMainColors = true ∧ compatibleWallMaterials = true

theorem constructionRejectedAboveEaveLimit {approved tileRoof requiredMainColors
    compatibleWallMaterials : Bool} {storeys eaveHeightCm : Nat}
    (overLimit : 1300 < eaveHeightCm) :
    ¬ meetsConstructionControls approved storeys eaveHeightCm tileRoof
      requiredMainColors compatibleWallMaterials := by
  intro meets
  exact (Nat.not_le_of_gt overLimit) meets.2.2.1

example : meetsConstructionControls true 4 1300 true true true := by
  unfold meetsConstructionControls
  decide

example : ¬ meetsConstructionControls true 4 1301 true true true := by
  unfold meetsConstructionControls
  decide

example : ¬ meetsConstructionControls false 4 1300 true true true := by
  unfold meetsConstructionControls
  decide

/- 原文
第十九条　对文物保护单位和保护规划确定保护的历史建筑进行维修的，应当依法办理相关审批手续。
古民居、古商铺等历史建筑、构筑物由所有权人进行维护。所有权人确实无能力维护的，经浦市历史文化名镇管理机构确认后，泸溪县人政府可以从保护资金中对历史建筑的维护和修缮给予补助，进行维护。
-/

/- 第二款历史建筑维护和修缮补助。在第二款所涉历史建筑范围内，以所有权人确实无能力维护且经管理机构确认为使用保护资金给予补助的前提。 -/
def meetsMaintenanceSubsidyPrerequisites (ownerUnableToMaintain agencyConfirmed : Bool) : Prop :=
  ownerUnableToMaintain = true ∧ agencyConfirmed = true

theorem subsidyPrerequisitesFailWithoutConfirmation (ownerUnableToMaintain : Bool) :
    ¬ meetsMaintenanceSubsidyPrerequisites ownerUnableToMaintain false := by
  intro prerequisites
  cases prerequisites.2

example : meetsMaintenanceSubsidyPrerequisites true true := by
  unfold meetsMaintenanceSubsidyPrerequisites
  decide

example : ¬ meetsMaintenanceSubsidyPrerequisites true false := by
  unfold meetsMaintenanceSubsidyPrerequisites
  decide

end LocalLaw.«湖南省».«湘西土家族苗族自治州».«湘西土家族苗族自治州浦市历史文化名镇保护管理条例»
