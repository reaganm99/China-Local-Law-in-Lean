import Std

/- 《伊犁哈萨克自治州全域旅游促进条例》
伊犁哈萨克自治州人民代表大会常务委员会 · 索引公布日 2020-12-29，施行日 2021-03-01
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176cccebae3546b
-/

namespace LocalLaw.«新疆维吾尔自治区».«伊犁哈萨克自治州».«伊犁哈萨克自治州全域旅游促进条例»

/- 原文
第十七条　州、地区、县(市)人民政府（行政公署）应当每年对全域旅游发展规划的实施情况组织评估，向本级人民代表大会常务委员会或者地区人大工作委员会报告，并向社会公布。
-/

/- 年度规划实施评估。州、地区、县市有关政府机关每年组织评估，向对应人大机构报告并向社会公布。 -/
def annualReviewComplete (assessed reported published : Bool) : Bool :=
  assessed && reported && published

theorem annualReviewRequiresReport (reported : Bool) :
    annualReviewComplete true reported true = reported := by
  cases reported <;> decide

example : annualReviewComplete true true true = true := by decide
example : annualReviewComplete true false true = false := by decide

/- 原文
第四十九条　利用公共资源建设的旅游景区应当按照法律、法规和有关规定对残疾人、老年人、军人、学生等特定对象实行门票免费或者优惠。
鼓励具备条件的旅游景区对前款规定的特定对象实行门票免费或者优惠。
提倡旅游景区对居民实行通票、年票或者淡季免票。
-/

/- 公共资源景区的门票优待。以适用法律法规及有关规定确定对象范围，公共资源建设的景区须对适用对象实行免票或优惠。 -/
def ticketDutyMet (publicResources eligible free discounted : Bool) : Bool :=
  !(publicResources && eligible) || free || discounted

theorem eligiblePublicTicketAlternatives (free discounted : Bool) :
    ticketDutyMet true true free discounted = (free || discounted) := by
  cases free <;> cases discounted <;> decide

example : ticketDutyMet true true false true = true := by decide
example : ticketDutyMet true true false false = false := by decide

end LocalLaw.«新疆维吾尔自治区».«伊犁哈萨克自治州».«伊犁哈萨克自治州全域旅游促进条例»


/- 《伊犁哈萨克自治州全域旅游促进条例》
伊犁哈萨克自治州人民代表大会常务委员会 · 索引公布日 2020-12-29，施行日 2021-03-01
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176cccebae3546b
-/

namespace LocalLaw.«新疆维吾尔自治区».«伊犁哈萨克自治州».«伊犁哈萨克自治州全域旅游促进条例».Extra11

/- 原文
第十一条　州、地区、县(市)发展和改革、财政、公安、应急管理、农业农村、交通运输、自然资源、住房和城乡建设、林业和草原、畜牧兽医、水利、生态环境保护、市场监督、卫生健康、体育、气象等有关行政部门按照各自职责，负责全域旅游发展的相关管理和服务工作。
-/

/- 全文。州地县市相关行政部门按各自职能管理及服务全域旅游。 -/
def tourismDepartmentResponsibilities11 (prefectureRegionCounty listedDepartment assignedResponsibility tourismManagementOrService : Bool) : Bool := prefectureRegionCounty && listedDepartment && assignedResponsibility && tourismManagementOrService
theorem tourismDepartmentResponsibilities11Positive : tourismDepartmentResponsibilities11 true true true true = true := rfl
example : tourismDepartmentResponsibilities11 true true true true = true := rfl
example : tourismDepartmentResponsibilities11 true true false true = false := rfl

/- 原文
第四十条　州、地区、县(市)人民政府（行政公署）提倡利用边境旅游区（点）、文物古迹、革命纪念馆、博物馆、文化馆等旅游资源开展边境游、红色游、研学游等活动。
-/

/- 全文。所列政府或行署提倡利用列举资源开展边境、红色及研学旅游。 -/
def thematicTourismEncouragement40 (prefectureRegionCountyGovernment qualifyingTourismResource borderTourism revolutionaryHeritageTourism educationalTourism : Bool) : Bool := prefectureRegionCountyGovernment && qualifyingTourismResource && (borderTourism || revolutionaryHeritageTourism || educationalTourism)
theorem thematicTourismEncouragement40Positive : thematicTourismEncouragement40 true true false false true = true := rfl
example : thematicTourismEncouragement40 true true false false true = true := rfl
example : thematicTourismEncouragement40 false true false false true = false := rfl

/- 原文
第四十一条　州、地区、县(市)人民政府（行政公署）支持利用温泉、气泉、森林、草原和少数民族医疗卫生资源，建设集气热特色疗养、民族医药养生保健、文化体验于一体的康养旅游基地，开发高端民族医疗、养老、康养、休闲养生等健康旅游。
-/

/- 行政扶持范围。所列政府和行署支持利用地方资源发展康养旅游基地和项目。 -/
def wellnessTourismSupport41 (prefectureRegionCountyGovernment qualifyingLocalResource wellnessBase healthTourismProgram : Bool) : Bool := prefectureRegionCountyGovernment && qualifyingLocalResource && (wellnessBase || healthTourismProgram)
theorem wellnessTourismSupport41Positive : wellnessTourismSupport41 true true false true = true := rfl
example : wellnessTourismSupport41 true true false true = true := rfl
example : wellnessTourismSupport41 false true false true = false := rfl

end LocalLaw.«新疆维吾尔自治区».«伊犁哈萨克自治州».«伊犁哈萨克自治州全域旅游促进条例».Extra11
