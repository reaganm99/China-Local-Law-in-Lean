import Std

/- 《邯郸市城市更新条例》
邯郸市人民代表大会常务委员会 · 索引公布日 2026-06-06，施行日 2026-07-01
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eca42d3f97403
-/

namespace LocalLaw.«河北省».«邯郸市».«邯郸市城市更新条例»

/- 原文
第十一条　市住房城乡建设部门会同市自然资源和规划等有关部门组织开展市级城市体检评估工作。市级城市体检评估范围包括丛台区、复兴区、邯山区、邯郸经济技术开发区、冀南新区。峰峰矿区、永年区、肥乡区和其他县（市）住房城乡建设部门会同同级自然资源和规划等有关部门组织开展本辖区的城市体检评估工作。城市体检评估成果报本级人民政府批准后应用。
城市体检评估成果是市、县（市、区）编制城市更新专项规划和片区策划方案、制定年度实施计划、优化调整城市更新项目库等城市更新工作的重要依据。
-/

/- 第一款市级评估地域及成果应用批准条件。列举的五区纳入市级评估，成果应用前须获本级人民政府批准。 -/
inductive AssessmentArea where
  | congtai | fuxing | hanshan | economicDevelopment | jinanNewArea | other
  deriving DecidableEq

def municipalAssessmentArea : AssessmentArea → Bool
  | .congtai | .fuxing | .hanshan | .economicDevelopment | .jinanNewArea => true
  | .other => false

def municipalResultsApplicable (area : AssessmentArea) (cityApproved : Bool) : Bool :=
  municipalAssessmentArea area && cityApproved

theorem municipal_use_requires_city_approval {area approved}
    (h : municipalResultsApplicable area approved = true) :
    municipalAssessmentArea area = true ∧ approved = true := by
  unfold municipalResultsApplicable at h
  cases ha : municipalAssessmentArea area <;> cases approved <;> simp_all

example : municipalResultsApplicable .economicDevelopment true = true := rfl

example : municipalResultsApplicable .jinanNewArea false = false := rfl

example : municipalResultsApplicable .other true = false := rfl

/- 原文
第十三条　县级人民政府确定的城市更新主管部门组织划定本辖区城市更新片区的具体范围，会同有关部门组织编制城市更新片区策划方案。丛台区、复兴区、邯山区、邯郸经济技术开发区、冀南新区的城市更新片区策划方案经市城市更新专家委员会论证及市人民政府批准后实施。峰峰矿区、永年区、肥乡区和其他县（市）的城市更新片区策划方案经同级城市更新专家委员会论证及本级人民政府批准后实施。
城市更新片区策划方案应当综合考虑区域发展目标、群众意愿、公共利益、区域现状、社会稳定风险、资金筹措等方面因素，合理确定更新项目、更新总量、规划调整建议、资金测算等有关内容。
城市更新片区策划方案可以包含一个或者多个城市更新项目。
-/

/- 第一款专家论证和政府批准程序。列举五区采用市级专家委员会论证和市政府批准；其他条文所列地区采用同级专家委员会论证和本级政府批准。 -/
def renewalPlanProcedure (listedArea cityReview cityApproval
    localReview localApproval : Bool) : Bool :=
  if listedArea then cityReview && cityApproval else localReview && localApproval

theorem listed_area_needs_both_city_steps {cityReview cityApproval localReview localApproval}
    (h : renewalPlanProcedure true cityReview cityApproval localReview localApproval = true) :
    cityReview = true ∧ cityApproval = true := by
  cases cityReview <;> cases cityApproval <;> simp_all [renewalPlanProcedure]

example : renewalPlanProcedure true true true false false = true := rfl

example : renewalPlanProcedure true false true true true = false := rfl

example : renewalPlanProcedure false true true true false = false := rfl

end LocalLaw.«河北省».«邯郸市».«邯郸市城市更新条例»
