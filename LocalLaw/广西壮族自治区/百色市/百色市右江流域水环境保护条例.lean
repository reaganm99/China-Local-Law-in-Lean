import Std

/- 《百色市右江流域水环境保护条例》
百色市人民代表大会常务委员会 · 索引公布日 2025-12-09，施行日 2025-12-09
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b69091de434df
-/

namespace LocalLaw.«广西壮族自治区».«百色市».«百色市右江流域水环境保护条例»

/- 原文
第三条　右江流域水环境保护坚持保护优先、预防为主、防治结合、属地管理、分级负责、公众参与、损害担责的原则。
-/

/- 流域水环境保护原则。保护优先、预防为主、防治结合、属地管理、分级负责、公众参与、损害担责共同构成原则 -/
def youjiangPrinciples (priority prevention combined territorial tiered participation accountability : Bool) : Bool :=
  priority && prevention && combined && territorial && tiered && participation && accountability

theorem youjiangPrinciplesRule (a b c d e f : Bool) : youjiangPrinciples a b c d e f false = false := by
  simp_all [youjiangPrinciples]

example : youjiangPrinciples true true true true true true true = true := by decide
example : youjiangPrinciples true true true true true true false = false := by decide

/- 原文
第五条　市、流域内县（市、区）人民政府相关部门在水环境保护工作中履行下列职责：
（一）生态环境主管部门负责水环境保护统一监督管理工作。
（二）水行政主管部门负责水域岸线管理、河道综合治理等监督管理工作。
（三）农业农村主管部门负责农业面源污染防治、畜禽养殖废弃物综合利用的技术指导和服务工作。
市、流域内县（市、区）人民政府发展改革、工业和信息化、公安、财政、自然资源、住房城乡建设、交通运输、文化广电体育和旅游、卫生健康、审计、市场监管、林业、城市管理等部门以及海事管理机构在各自职责范围内，做好右江流域水环境保护监督管理工作。
-/

/- 水行政主管部门监督职责。市及流域内县级水行政主管部门监督水域岸线管理、河道综合治理 -/
def youjiangWaterAdministration (competentWaterAuthority shoreline riverManagement : Bool) : Bool :=
  competentWaterAuthority && (shoreline || riverManagement)

theorem youjiangWaterAdministrationRule (s : Bool) : youjiangWaterAdministration true s true = true := by
  simp_all [youjiangWaterAdministration]

example : youjiangWaterAdministration true false true = true := by decide
example : youjiangWaterAdministration false true true = false := by decide

/- 原文
第十六条　市、流域内县（市、区）人民政府应当结合地表水功能区划、环境容量、重点水污染物排放总量控制等因素，组织编制右江流域产业发展规划。
市、流域内县（市、区）人民政府应当根据右江流域产业发展规划和国家产业结构调整指导目录以及市场准入负面清单等产业政策，严格控制高污染物排放、产生有毒有害水污染物的建设项目。
-/

/- 产业规划的编制依据。市及流域县级政府组织编制产业规划，结合地表水功能区划、环境容量、重点水污染物排放总量控制 -/
def youjiangIndustryPlan (competentGovernment surfaceZoning capacity totalDischargeControl : Bool) : Bool :=
  competentGovernment && surfaceZoning && capacity && totalDischargeControl

theorem youjiangIndustryPlanRule (g z d : Bool) : youjiangIndustryPlan g z false d = false := by
  simp_all [youjiangIndustryPlan]

example : youjiangIndustryPlan true true true true = true := by decide
example : youjiangIndustryPlan true true false true = false := by decide

/- 原文
第十八条　流域内工业集聚区未按要求完成污水集中处理设施和配套管网建设的，由市人民政府或者委托生态环境主管部门约谈该县（市、区）人民政府的主要负责人，并由生态环境主管部门依法暂停审批该工业集聚区新增重点水污染物排放总量的建设项目的环境影响评价文件。约谈情况向社会公开。
被暂停审批环境影响评价文件的工业集聚区整改后，经市人民政府生态环境主管部门查验合格的，解除暂停审批措施。
-/

/- 工业集聚区环评暂停与整改解除。流域内工业集聚区未按要求配建处理设施及管网时，对新增重点污染物排放量项目暂停审批，整改经市生态环境部门查验合格后解除 -/
def youjiangReviewSuspension (inBasin industrialZone deficient addsKeyDischarge corrected cityVerified : Bool) : Bool :=
  inBasin && industrialZone && deficient && addsKeyDischarge && !(corrected && cityVerified)

theorem youjiangReviewSuspensionRule (b i d a : Bool) : youjiangReviewSuspension b i d a true true = false := by
  simp_all [youjiangReviewSuspension]

example : youjiangReviewSuspension true true true true true false = true := by decide
example : youjiangReviewSuspension true true true true true true = false := by decide

/- 原文
第二十一条　市、流域内县（市、区）人民政府应当划定流域内水产养殖禁养区、限养区和养殖区，并向社会公布。
限养区内不得擅自新增水产养殖项目或者扩大养殖规模。
流域内县（市、区）人民政府农业农村主管部门应当指导水产养殖企业和个人科学确定养殖规模、品种、密度和方式，推广生态健康养殖和标准化养殖技术，防止水产养殖对水环境造成污染。
-/

/- 限养区新增或扩大项目。限养区内未经许可，不得新增水产养殖项目或扩大养殖规模 -/
def youjiangRestrictedAquaculture (restricted newProject expansion authorized : Bool) : Bool :=
  restricted && (newProject || expansion) && !authorized

theorem youjiangRestrictedAquacultureRule : youjiangRestrictedAquaculture true false true false = true := by
  simp_all [youjiangRestrictedAquaculture]

example : youjiangRestrictedAquaculture true false true false = true := by decide
example : youjiangRestrictedAquaculture true false true true = false := by decide

/- 原文
第三十三条　市、流域内县（市、区）人民政府可以因地制宜营造水源涵养林，实施天然林保护、退耕还林、封山育林、珠江防护林、石漠化综合治理等工程，划定沿河植被缓冲带，增强水源涵养，防治水土流失，改善流域生态环境。
流域内饮用水水源保护区、自然保护区、风景名胜区、自治区级以上公益林区等重要生态功能区禁止新种植轮伐期不足十年的用材林，现有属于商品林的速生桉应当在主伐期后限期改造，恢复为有利于涵养水源、保持水土的其他树种。
-/

/- 重要生态功能区用材林限制。流域内重要生态功能区禁止新种轮伐期不足十年的用材林 -/
def youjiangNewTimberBan (inBasin ecologicalArea newlyPlanted timber : Bool) (rotationYears : Nat) : Bool :=
  inBasin && ecologicalArea && newlyPlanted && timber && decide (rotationYears < 10)

theorem youjiangNewTimberBanRule (b e n t : Bool) : youjiangNewTimberBan b e n t 10 = false := by
  simp_all [youjiangNewTimberBan]

example : youjiangNewTimberBan true true true true 9 = true := by decide
example : youjiangNewTimberBan true true true true 10 = false := by decide

/- 原文
第四十三条　本条例自2021年1月1日起施行。
-/

/- 施行日期。以通过校验的公历日期编码为年月日整数，归档末条载明自2021年1月1日起施行 -/
def youjiangEffectiveDate (calendarDate : Nat) : Bool :=
  decide (20210101 ≤ calendarDate)

theorem youjiangEffectiveDateRule : youjiangEffectiveDate 20210101 = true := by
  simp_all [youjiangEffectiveDate]

example : youjiangEffectiveDate 20210101 = true := by decide
example : youjiangEffectiveDate 20201231 = false := by decide

end LocalLaw.«广西壮族自治区».«百色市».«百色市右江流域水环境保护条例»
