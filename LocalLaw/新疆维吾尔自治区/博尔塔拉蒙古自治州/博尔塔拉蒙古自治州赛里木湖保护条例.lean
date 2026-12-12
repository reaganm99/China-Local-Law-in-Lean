import Std

/- 《博尔塔拉蒙古自治州赛里木湖保护条例》
博尔塔拉蒙古自治州人民代表大会常务委员会 · 索引公布日 2019-11-30，施行日 2019-11-30
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc6d79fe212d
-/

namespace LocalLaw.«新疆维吾尔自治区».«博尔塔拉蒙古自治州».«博尔塔拉蒙古自治州赛里木湖保护条例»

/- 原文
第十条　经批准的总体规划、控制性详细规划、修建性详细规划和各类专项规划不得擅自修改，确需修改的应当依法进行。
在赛里木湖范围内进行保护、建设、利用、管理等活动，应当符合赛里木湖总体规划、控制性规划、修建性详细规划和各类专项规划。
-/

/- 第二款规划符合要求。赛里木湖范围内的有关活动应当符合总体、控制性、修建性详细和各类专项规划。 -/
def Art10PlanCompliance (inLake general regulatory constructionDetailed special : Bool) : Prop :=
  inLake = true → general = true ∧ regulatory = true ∧ constructionDetailed = true ∧ special = true

theorem inScopeRequiresSpecialPlans (general regulatory constructionDetailed special : Bool)
    (compliant : Art10PlanCompliance true general regulatory constructionDetailed special) :
    special = true :=
  (compliant rfl).2.2.2

example : Art10PlanCompliance true true true true true := by
  intro _
  decide
example : ¬ Art10PlanCompliance true true true true false := by
  intro compliant
  cases inScopeRequiresSpecialPlans true true true false compliant

/- 原文
第三十三条　赛里木湖管理机构应当对保护范围内的商业网点统一规划，统筹管理。
从事商业、餐饮、住宿、娱乐、旅游、交通运输等经营活动的单位和个人，应当依法办理相关手续后，在指定的区域、地点、许可范围内从事经营活动。
-/

/- 第二款经营活动手续和范围。列明经营活动须先依法办理相关手续，并在指定区域、地点及许可范围内进行。 -/
def Art33BusinessCompliance (formalitiesBefore designatedArea designatedLocation permitScope : Bool) : Bool :=
  formalitiesBefore && designatedArea && designatedLocation && permitScope

theorem wrongLocationFailsBusinessRule (designatedArea permitScope : Bool) :
    Art33BusinessCompliance true designatedArea false permitScope = false := by
  simp [Art33BusinessCompliance]

example : Art33BusinessCompliance true true true true = true := by decide
example : Art33BusinessCompliance true true false true = false := by decide

end LocalLaw.«新疆维吾尔自治区».«博尔塔拉蒙古自治州».«博尔塔拉蒙古自治州赛里木湖保护条例»
