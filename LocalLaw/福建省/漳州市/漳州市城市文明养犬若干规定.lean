import Std

/- 《漳州市城市文明养犬若干规定》
漳州市人民代表大会常务委员会 · 索引公布日 2025-06-04，施行日 2025-10-01
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197a057984c0ba2
-/

namespace LocalLaw.«福建省».«漳州市».«漳州市城市文明养犬若干规定»

/- 原文
第三条　市、县（区）人民政府应当加强对城市养犬管理工作的领导，建立养犬管理工作协调机制，并将养犬管理工作经费纳入财政预算。
城市管理部门是养犬管理工作的主管部门，负责养犬登记和收容遗弃犬、无主犬，查处养犬相关违法行为。
公安机关负责查处犬吠扰民、犬只伤人等侵犯他人权益和影响社会治安的行为。
农业农村部门负责犬只免疫、检疫、诊疗以及死亡犬只无害化处理等防疫活动的监督管理。
财政、卫生健康、市场监督管理等其他有关部门按照各自职责做好养犬管理相关工作。
-/

/- 第一款政府统筹。市县区政府应建立协调机制并将管理经费纳入财政预算 -/
def article3 (hasCoordinationMechanism budgetIncludesCosts : Bool) : Bool :=
  hasCoordinationMechanism && budgetIncludesCosts

theorem coordinationRequiresBudgetProvision (hasCoordinationMechanism budgetIncludesCosts : Bool)
    (h : article3 hasCoordinationMechanism budgetIncludesCosts = true) : budgetIncludesCosts = true := by
  cases budgetIncludesCosts <;> simp_all [article3]

example : article3 true true  = true := by decide
example : article3 true false  = false := by decide

/- 原文
第四条　城市管理部门会同公安、农业农村等部门，建立养犬管理服务信息系统，实行免疫、登记、无害化处理和监管信息共享，接受处理群众投诉、举报。
-/

/- 管理服务与投诉举报。建立养犬管理服务信息系统并接受处理投诉举报 -/
def article4 (serviceSystemEstablished handlesComplaintsAndReports : Bool) : Bool :=
  serviceSystemEstablished && handlesComplaintsAndReports

theorem serviceIncludesComplaintHandling (serviceSystemEstablished handlesComplaintsAndReports : Bool)
    (h : article4 serviceSystemEstablished handlesComplaintsAndReports = true) : handlesComplaintsAndReports = true := by
  cases handlesComplaintsAndReports <;> simp_all [article4]

example : article4 true true  = true := by decide
example : article4 true false  = false := by decide

/- 原文
第十条　禁止携带犬只出入国家机关、中小学校、幼儿园、托儿所、儿童活动场所、公共交通工具、候车（船、机）厅、医疗机构、博物馆、图书馆、文化馆、科技馆、体育馆、展览馆等公共场所，残疾人携带的导盲犬、导听犬、辅助犬除外。
除前款规定禁止携带犬只出入的场所外，其他单位、组织可以自行确定允许、限制或者禁止携带犬只进入本单位、组织经营管理的场所，并在显著位置明示。
-/

/- 第二款其他经营管理场所。其他场所由经营管理单位或组织自行确定规则，并在显著位置明示 -/
def article10 (outsideStatutoryBan conspicuouslyPosted operatorDetermined : Bool) : Bool :=
  outsideStatutoryBan && conspicuouslyPosted && operatorDetermined

theorem venuePolicyRequiresVisibleNotice (outsideStatutoryBan conspicuouslyPosted operatorDetermined : Bool)
    (h : article10 outsideStatutoryBan conspicuouslyPosted operatorDetermined = true) : conspicuouslyPosted = true := by
  cases conspicuouslyPosted <;> simp_all [article10, Bool.and_eq_true]

example : article10 true true true = true := by decide
example : article10 true false true = false := by decide

/- 原文
第十四条　市属各开发区（投资区）可根据本地实际情况，参照适用本规定。
-/

/- 开发区和投资区。市属开发区或投资区可根据本地实际参照适用 -/
def article14 (municipalZone takesLocalConditionsIntoAccount : Bool) : Bool :=
  municipalZone && takesLocalConditionsIntoAccount

theorem referenceApplicationConsidersLocalConditions (municipalZone takesLocalConditionsIntoAccount : Bool)
    (h : article14 municipalZone takesLocalConditionsIntoAccount = true) : takesLocalConditionsIntoAccount = true := by
  cases takesLocalConditionsIntoAccount <;> simp_all [article14]

example : article14 true true  = true := by decide
example : article14 true false  = false := by decide

end LocalLaw.«福建省».«漳州市».«漳州市城市文明养犬若干规定»
