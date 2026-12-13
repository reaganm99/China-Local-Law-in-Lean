import Std

/- 《内蒙古自治区爱国卫生条例》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2025-07-24，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1997b972e33
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区爱国卫生条例»

/- 原文
第三条　爱国卫生工作应当坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线，坚持以人民健康为中心，遵循政府主导、部门协作、全民参与、预防为主、科学治理、社会监督的原则。
-/

/- 爱国卫生工作的治理原则。对政府主导、部门协作、全民参与、预防为主、科学治理、社会监督六项原则作并列检查。 -/
def governancePrinciples (governmentLead coordination publicParticipation prevention science oversight : Bool) : Bool :=
  governmentLead && coordination && publicParticipation && prevention && science && oversight

theorem coordinationAndOversightOfPrinciples
    (governmentLead coordination publicParticipation prevention science oversight : Bool)
    (h : governancePrinciples governmentLead coordination publicParticipation prevention science oversight = true) :
    coordination = true ∧ oversight = true := by
  cases governmentLead <;> cases coordination <;> cases publicParticipation <;>
    cases prevention <;> cases science <;> cases oversight <;> simp [governancePrinciples] at h ⊢

example : governancePrinciples true true true true true true = true := by decide
example : governancePrinciples true false true true true true = false := by decide

/- 原文
第三十条　公民是自己健康的第一责任人，树立和践行对自己健康负责的健康管理理念，主动学习健康知识，提高健康素养，加强健康管理。
各级人民政府以及有关部门应当积极开展全民营养周、“5·20”中国学生营养日、全国食品安全宣传周等宣传教育活动，倡导公民树立全面、均衡、适量、科学的饮食习惯，科学管理体重，控烟限酒，推行分餐，使用公勺公筷，践行光盘行动。
-/

/- 宣传教育活动的举办职责。各级政府及有关部门应积极开展条款列举的全民营养周、中国学生营养日、全国食品安全宣传周等宣传教育活动。 -/
def listedCampaignDuty (government relevantDepartment nutritionWeek studentNutritionDay foodSafetyWeek : Bool) : Bool :=
  (government || relevantDepartment) && (nutritionWeek || studentNutritionDay || foodSafetyWeek)

theorem departmentDutyForListedCampaigns :
    listedCampaignDuty false true true false false = true ∧
    listedCampaignDuty false true false true false = true ∧
    listedCampaignDuty false true false false true = true := by decide

example : listedCampaignDuty true false false true false = true := by decide
example : listedCampaignDuty false false true true true = false := by decide

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区爱国卫生条例»
