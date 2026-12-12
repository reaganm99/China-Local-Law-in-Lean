import Std

/- 《宁夏回族自治区爱国卫生工作条例》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2022-11-04，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a90782803c2b
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区爱国卫生工作条例»

/- 原文
第四条　县级以上人民政府应当加强对爱国卫生工作的领导，将爱国卫生工作纳入国民经济和社会发展规划，在部门设置、职能调整、人员配备、经费投入等方面予以保障。
乡镇人民政府、街道办事处负责本辖区的爱国卫生工作，组织动员机关、团体、企事业单位、其他组织和个人参加爱国卫生活动。
村（居）民委员会应当协助乡镇人民政府和街道办事处开展爱国卫生工作。
-/

/- 县级以上人民政府的规划与保障。县级以上政府须将爱国卫生工作纳入发展规划，并在部门设置、职能调整、人员配备和经费投入等方面提供保障。 -/
def countyPlanningAndSupport (inDevelopmentPlan departmentSetup roleAdjustment staffing funding : Bool) : Bool :=
  inDevelopmentPlan && departmentSetup && roleAdjustment && staffing && funding

theorem countyPlanningWithListedSupport (inDevelopmentPlan : Bool) :
    countyPlanningAndSupport inDevelopmentPlan true true true true = inDevelopmentPlan := by
  cases inDevelopmentPlan <;> rfl

example : countyPlanningAndSupport true true true true true = true := rfl
example : countyPlanningAndSupport true true true true false = false := rfl

/- 原文
第四十一条　县级以上人民政府应当建立健全卫生创建制度，组织评审卫生城镇、健康社区、健康单位等创建活动，及时向社会公布创建结果，对达标单位予以命名通报。
-/

/- 县级以上人民政府的卫生创建工作。县级以上政府须健全制度、组织评审、及时公开结果，并对达标单位予以命名通报。 -/
def creationReviewDutiesMet (systemEstablished reviewOrganized resultsPublishedPromptly qualified namedAndAnnounced : Bool) : Bool :=
  systemEstablished && reviewOrganized && resultsPublishedPromptly &&
    (!qualified || namedAndAnnounced)

theorem qualifiedUnitNeedsNamingNotice :
    creationReviewDutiesMet true true true true false = false := rfl

example : creationReviewDutiesMet true true true true true = true := rfl
example : creationReviewDutiesMet true true true false false = true := rfl
example : creationReviewDutiesMet true true false true true = false := rfl

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区爱国卫生工作条例»
