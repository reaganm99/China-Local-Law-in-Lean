import Std

/- 《江门市出租屋治安和消防安全管理条例》
江门市人民代表大会常务委员会 · 索引公布日 2026-04-02，施行日 2026-05-01
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd2e29d0e15c5
-/

namespace LocalLaw.«广东省».«江门市».«江门市出租屋治安和消防安全管理条例»

/- 原文
第二条　本条例适用于本市行政区域内的出租屋治安和消防安全管理活动。
本条例所称的出租屋，是指出租用于居住或者兼用于居住的房屋，不包括旅馆业客房、民宿、公共租赁住房、保障性租赁住房。
本条例所称出租人，包括房屋所有权人、有权的转租人、实际管理人。
-/

/- 第二款。居住或兼用且不落入四类排除 -/
def art2Rule (residential mixed hotel homestay publicRental subsidized : Bool) : Bool := (residential || mixed) && !(hotel || homestay || publicRental || subsidized)

theorem excluded_lodging_is_outside (residential mixed hotel homestay publicRental subsidized : Bool) : art2Rule residential mixed hotel homestay publicRental subsidized = ((residential || mixed) && !(hotel || homestay || publicRental || subsidized)) := by rfl

example : art2Rule false true false false false false = true := by decide
example : art2Rule true false false true false false = false := by decide

/- 原文
第十一条　在出租屋治安和消防安全管理过程中获悉相关信息的单位和个人，应当依法做好保密工作，不得非法使用、加工、传输，不得非法买卖、公开或者提供给他人。
-/

/- 保密义务。管理中获悉相关信息且违法处理或披露时触及禁止 -/
def art11Rule (learned unlawfulProcessing unlawfulDisclosure : Bool) : Bool := learned && (unlawfulProcessing || unlawfulDisclosure)

theorem unlawful_information_handling (learned unlawfulProcessing unlawfulDisclosure : Bool) : art11Rule learned unlawfulProcessing unlawfulDisclosure = (learned && (unlawfulProcessing || unlawfulDisclosure)) := by rfl

example : art11Rule true false true = true := by decide
example : art11Rule true false false = false := by decide

/- 原文
第十四条　出租屋治安信息可以通过以下途径报送：
（一）省租赁房屋治安管理信息系统；
（二）出租屋所在地派出所、社区警务室或者受公安机关委托的镇人民政府、街道办事处。
公安机关应当在其办事窗口、网站公布有关出租屋治安信息报送指南，简化办事程序，免费办理出租屋治安信息登记。
-/

/- 第一款报送途径。省系统、所在地派出所或警务室、受委托镇街为列明途径 -/
def art14Rule (system police policeOffice townOrStreet delegated : Bool) : Bool := system || police || policeOffice || (townOrStreet && delegated)

theorem reporting_channel_conditions (system police policeOffice townOrStreet delegated : Bool) : art14Rule system police policeOffice townOrStreet delegated = (system || police || policeOffice || (townOrStreet && delegated)) := by rfl

example : art14Rule false false false true true = true := by decide
example : art14Rule false false false true false = false := by decide

/- 原文
第十七条　承租人应当遵守以下规定：
（一）提供姓名、身份证件的种类和号码、联系方式，不得提供虚假个人信息；承租人为单位的，还应当提供单位名称、统一社会信用代码、联系人以及联系方式；
（二）配合公安机关、消防救援部门、镇人民政府、街道办事处等有关单位的监督、检查；
（三）不得留宿无合法有效身份证件的人员；
（四）不得利用出租屋从事违法犯罪和违背公序良俗的活动；
（五）发现共同居住人有违法犯罪嫌疑的，及时向所在地公安机关报告；
（六）不得擅自改变出租屋的使用性质、房屋结构；
（七）规范使用电器、燃气，配合燃气入户安全检查；
（八）发现出租屋存在火灾隐患的，应当及时消除或者通知出租人及时消除；
（九）法律、法规规定的其他义务。
实际居住人应当参照前款规定履行相关义务。
-/

/- 第一款第一项。身份信息真实齐全且单位另提供单位资料 -/
def art17Rule (basic truthful organization organizationDetails : Bool) : Bool := basic && truthful && (!organization || organizationDetails)

theorem tenant_information_requirements (basic truthful organization organizationDetails : Bool) : art17Rule basic truthful organization organizationDetails = (basic && truthful && (!organization || organizationDetails)) := by rfl

example : art17Rule true true false false = true := by decide
example : art17Rule true true true false = false := by decide

/- 原文
第二十一条　镇人民政府、街道办事处应当落实网格化管理措施，加强日常监督；协助公安机关做好出租屋以及租赁当事人信息采集、登记和动态更新工作；建立消防安全检查制度，定期开展出租屋消防安全检查；组织开展治安和消防安全宣传教育。
-/

/- 镇街职责。网格管理和日常监督、信息工作协助、检查制度与定期检查以及宣传教育均为镇街职责 -/
def townshipAdministrationComplete
    (grid supervision records system periodic education : Bool) : Bool :=
  grid && supervision && records && system && periodic && education

theorem periodic_checks_do_not_replace_system :
    townshipAdministrationComplete true true true false true true = false := by decide

example : townshipAdministrationComplete true true true true true true = true := by decide
example : townshipAdministrationComplete true true true true false true = false := by decide

/- 原文
第二十二条　公安机关、消防救援部门应当指导镇人民政府、街道办事处制定出租屋应急处置预案，出租屋发生涉及治安或者消防安全突发事件时，应当及时出警，联合镇人民政府、街道办事处依法处置。
-/

/- 突发事件处置义务。出租屋发生治安或消防安全突发事件时触发及时出警和联合处置 -/
def art22Rule (rental publicOrder fireSafety : Bool) : Bool := rental && (publicOrder || fireSafety)

theorem incident_response_trigger (rental publicOrder fireSafety : Bool) : art22Rule rental publicOrder fireSafety = (rental && (publicOrder || fireSafety)) := by rfl

example : art22Rule true false true = true := by decide
example : art22Rule false true true = false := by decide

/- 原文
第二十三条　出租屋实行分类分级管理。公安机关应当根据租期长短进行分类，按照居住人员、经营规模和方式、案件警情发生量、治安环境等要素标准实行动态分级管理。
-/

/- 分类分级。以租期分类，并依据居住人员、经营、案件警情和治安环境等动态分级 -/
def rentalClassificationAndGrading
    (durationClassification dynamicGrading residents operations incidents environment : Bool) : Bool :=
  durationClassification && dynamicGrading && residents && operations && incidents && environment

theorem duration_classification_requires_dynamic_grading :
    rentalClassificationAndGrading true false true true true true = false := by decide

example : rentalClassificationAndGrading true true true true true true = true := by decide
example : rentalClassificationAndGrading false true true true true true = false := by decide

end LocalLaw.«广东省».«江门市».«江门市出租屋治安和消防安全管理条例»
