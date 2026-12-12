import Std

/- 《楚雄彝族自治州元谋人遗址保护条例》
楚雄彝族自治州人民代表大会常务委员会 · 索引公布日 2026-08-10，施行日 2026-09-01
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01df22a3a5107
-/

namespace LocalLaw.«云南省».«楚雄彝族自治州».«楚雄彝族自治州元谋人遗址保护条例»

/- 原文
第十三条　在元谋人遗址保护范围和建设控制地带内进行建设工程，依照法律、法规和国家有关规定执行。
在元谋人遗址建设控制地带外，考古遗址公园规划范围内进行建设工程等活动的，应当符合考古遗址公园总体规划要求。
-/

/- 建设控制地带外的公园规划范围内建设活动。在建设控制地带外、考古遗址公园规划范围内进行建设工程等活动，应当符合公园总体规划。 -/
def parkPlanningRequirement (insideControlZone insideParkPlan conformsToMasterPlan : Bool) :
    Bool :=
  insideControlZone || !insideParkPlan || conformsToMasterPlan

theorem park_requirements_outside_control_zone (conformsToMasterPlan : Bool) :
    parkPlanningRequirement false true conformsToMasterPlan = conformsToMasterPlan := by
  rfl

example : parkPlanningRequirement false true true = true := by decide
example : parkPlanningRequirement false true false = false := by decide

/- 原文
第二十条　因违反本条例规定造成元谋人遗址严重损害或者存在严重损害风险，致使社会公共利益受到侵害的，人民检察院可以依法提起公益诉讼。
-/

/- 检察机关依法提起公益诉讼的本条条件。违反条例造成遗址严重损害或严重损害风险，并致使社会公共利益受侵害时，人民检察院可以依法提起公益诉讼。 -/
def publicInterestSuitGround (ordinanceViolation seriousDamage seriousDamageRisk
    publicInterestHarmed : Bool) : Bool :=
  ordinanceViolation && (seriousDamage || seriousDamageRisk) && publicInterestHarmed

theorem serious_risk_can_satisfy_site_harm_condition
    (ordinanceViolation publicInterestHarmed : Bool) :
    publicInterestSuitGround ordinanceViolation false true publicInterestHarmed =
      (ordinanceViolation && publicInterestHarmed) := by
  simp [publicInterestSuitGround]

example : publicInterestSuitGround true false true true = true := by decide
example : publicInterestSuitGround true true false false = false := by decide

end LocalLaw.«云南省».«楚雄彝族自治州».«楚雄彝族自治州元谋人遗址保护条例»
