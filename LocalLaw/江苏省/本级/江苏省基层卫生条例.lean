import Std

/- 《江苏省基层卫生条例》
江苏省人民代表大会常务委员会 · 索引公布日 2023-05-31，施行日 2023-09-01
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018928ed0c49496a
-/

namespace LocalLaw.«江苏省».«本级».«江苏省基层卫生条例»

/- 原文
第四十五条　县级以上地方人民政府应当根据基层医疗卫生机构发展建设规划，对政府举办的基层医疗卫生机构的基本建设和设备购置等发展建设支出给予足额安排；按照规定落实基本公共卫生服务和基本药物制度财政投入政策，并建立与经济社会发展相适应的调节机制，保障符合规定的人员经费、离退休人员费用以及人员培训和招聘等费用。
县级以上地方人民政府应当对基层医疗卫生机构承担的突发公共卫生事件处置任务，按照服务成本核定后给予补助。
-/

/- 政府举办的基层医疗卫生机构发展建设经费。县级以上地方人民政府根据发展建设规划，对政府举办机构的基本建设和设备购置等发展建设支出给予足额安排。 -/
def FullDevelopmentFundingRequired (countyLevelOrAbove governmentFounded developmentExpenditure : Bool) : Prop :=
  countyLevelOrAbove = true ∧ governmentFounded = true ∧ developmentExpenditure = true

theorem developmentFundingConditions {countyLevelOrAbove governmentFounded developmentExpenditure : Bool}
    (h : FullDevelopmentFundingRequired countyLevelOrAbove governmentFounded developmentExpenditure) :
    governmentFounded = true ∧ developmentExpenditure = true := h.2

example : FullDevelopmentFundingRequired true true true := by
  unfold FullDevelopmentFundingRequired
  decide
example : ¬ FullDevelopmentFundingRequired true false true := by
  unfold FullDevelopmentFundingRequired
  decide

/- 原文
第五十一条　县（市、区）卫生健康部门应当建立健全基层医疗卫生机构绩效评估制度，组织对政府举办的基层医疗卫生机构服务质量、医疗技术、药品和医用设备使用等情况进行评估，评估结果依法向社会公开，并作为核定基层医疗卫生机构绩效工资总量、主要负责人绩效工资或者薪酬的重要依据。
推行社区卫生服务中心和社区卫生服务站、乡镇卫生院和村卫生室的机构、业务、人员、药械、财务、绩效考核等一体化管理。
-/

/- 政府举办机构绩效评估结果的公开和工资核定用途。县（市、区）卫生健康部门组织对政府举办机构的绩效评估，评估结果依法公开，并作为绩效工资总量及主要负责人绩效工资或者薪酬核定的重要依据。 -/
def AssessmentResultHandled
    (publishAccordingToLaw useForPayrollTotal useForPrincipalCompensation : Prop) : Prop :=
  publishAccordingToLaw ∧ useForPayrollTotal ∧ useForPrincipalCompensation

theorem assessmentResultsRequireDisclosureAndUse {publishAccordingToLaw useForPayrollTotal useForPrincipalCompensation : Prop}
    (h : AssessmentResultHandled publishAccordingToLaw useForPayrollTotal useForPrincipalCompensation) :
    publishAccordingToLaw ∧ useForPrincipalCompensation := ⟨h.1, h.2.2⟩

example : AssessmentResultHandled True True True := by
  unfold AssessmentResultHandled
  decide
example : ¬ AssessmentResultHandled True False True := by
  unfold AssessmentResultHandled
  decide

end LocalLaw.«江苏省».«本级».«江苏省基层卫生条例»
