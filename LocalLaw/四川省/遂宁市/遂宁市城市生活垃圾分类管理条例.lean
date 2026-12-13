import Std

/- 《遂宁市城市生活垃圾分类管理条例》
遂宁市人民代表大会常务委员会 · 索引公布日 2026-07-31，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0427d73be0e9a
-/

namespace LocalLaw.«四川省».«遂宁市».«遂宁市城市生活垃圾分类管理条例»

/- 原文
第三条　本条例所称生活垃圾，是指在日常生活中或者为日常生活提供服务的活动中产生的固体废物，以及法律、行政法规规定视为生活垃圾的固体废物。
城市工业固体废物、医疗废物、危险废物、建筑垃圾、园林绿化垃圾、动物尸骸、市政污泥等，不属于生活垃圾，按照法律法规和其他有关规定进行管理。
-/

/- 生活垃圾定义。日常生活或其服务活动产生的固体废物，或依法视为生活垃圾的固体废物，排除另行管理的类别 -/
def excludedWasteRule (solid dailyLife dailyService deemed separate : Bool) : Bool :=
  solid && (dailyLife || dailyService || deemed) && !separate

theorem excludedWaste (solid dailyLife dailyService deemed : Bool) : excludedWasteRule solid dailyLife dailyService deemed true = false := by
  simp [excludedWasteRule]

example : excludedWasteRule true false false true false = true := by decide
example : excludedWasteRule true true false true true = false := by decide

/- 原文
第四条　本市生活垃圾分为以下四类：
（一）可回收物，是指适宜回收和资源化利用的生活垃圾，包括废弃的塑料、金属、玻璃、织物、家具、电器电子产品等；
（二）厨余垃圾，是指家庭、餐饮服务、农贸市场、超市等产生的易腐烂、含有有机质的生活垃圾，包括剩菜剩饭、食材废料、废弃油脂、瓜皮果核、腐肉和废弃的肉碎骨、畜禽内脏等；
（三）有害垃圾，是指可能对生态环境或者人体健康造成有害影响、应当专门管理的生活垃圾，包括废弃的药品、消毒剂、荧光灯管、镍镉电池、氧化汞电池等；
（四）其他垃圾，是指除可回收物、厨余垃圾和有害垃圾以外的其他生活垃圾，包括受污染的纸张、纸尿裤、餐巾纸和废弃的普通无汞电池及烟蒂、宠物粪便等。
市人民政府市容环境卫生部门应当发布生活垃圾的具体分类目录。
-/

/- 生活垃圾分类目录。市人民政府市容环境卫生部门应发布生活垃圾具体分类目录 -/
def publishWasteCatalogueRule (citySanitationDepartment specificCatalogue published : Bool) : Bool :=
  citySanitationDepartment && specificCatalogue && published

theorem publishWasteCatalogue (citySanitationDepartment specificCatalogue published : Bool) : publishWasteCatalogueRule citySanitationDepartment specificCatalogue published = true ↔ citySanitationDepartment = true ∧ specificCatalogue = true ∧ published = true := by
  cases citySanitationDepartment <;> cases specificCatalogue <;> cases published <;> decide

example : publishWasteCatalogueRule true true true = true := by decide
example : publishWasteCatalogueRule true true false = false := by decide

/- 原文
第十七条　产生生活垃圾的单位和个人（以下简称投放人），应当按照管理责任人公示的时间、地点和方式分类投放生活垃圾，并遵守下列规定：
（一）可回收物投放至可回收物收集容器、收集场所，或者交售给再生资源回收经营者。投放时尽量保持清洁干燥；
（二）厨余垃圾投放至厨余垃圾收集容器。投放时不得混入餐具、塑料、木竹、玻璃、金属等不利于后续处理的杂物，家庭产生的厨余垃圾应当沥除液体；
（三）有害垃圾投放至有害垃圾收集容器，或者交给有害垃圾回收站点。投放时保持完整，已破碎、易碎或者含有液体的有害垃圾，应当包裹封装后投放；
（四）其他垃圾投放至其他垃圾收集容器；
（五）废旧家具等大件生活垃圾和电器电子产品等，可以预约再生资源回收经营者上门回收，或者投放至指定的收集场所；
（六）法律法规的其他规定。
-/

/- 单位和个人投放生活垃圾。产生生活垃圾的投放人依管理责任人公示的时间、地点、方式分类投放 -/
def sortedDisposalRule (atPostedTime atPostedPlace followsPostedMethod sorted : Bool) : Bool :=
  atPostedTime && atPostedPlace && followsPostedMethod && sorted

theorem sortedDisposal (atPostedTime atPostedPlace followsPostedMethod sorted : Bool) : sortedDisposalRule atPostedTime atPostedPlace followsPostedMethod sorted = true ↔ atPostedTime = true ∧ atPostedPlace = true ∧ followsPostedMethod = true ∧ sorted = true := by
  cases atPostedTime <;> cases atPostedPlace <;> cases followsPostedMethod <;> cases sorted <;> decide

example : sortedDisposalRule true true true true = true := by decide
example : sortedDisposalRule true true true false = false := by decide

/- 原文
第二十二条　生活垃圾应当按照下列规定分类处理：
（一）不得将已分类的生活垃圾混合处理；
（二）可回收物交由再生资源回收利用企业处理；
（三）厨余垃圾、有害垃圾按照规定进行资源化利用或者无害化处理；
（四）其他垃圾采用焚烧发电等方式进行无害化处理；
（五）处理单位及时治理生活垃圾处置设施排放的废气、残渣、污水、渗滤液、粉尘等污染物，定期向社会公开主要污染物排放数据及环境影响监测结果；
（六）处理单位在管理台账中，如实记录每日处理的生活垃圾来源、类别、数量等情况；
（七）法律法规的其他规定。
-/

/- 分类处理与处理台账。已分类生活垃圾不得混合处理；处理单位每日如实记录来源、类别、数量 -/
def sortedWasteTreatmentRule (keptSeparate dailyOriginRecorded dailyCategoryRecorded dailyQuantityRecorded : Bool) : Bool :=
  keptSeparate && dailyOriginRecorded && dailyCategoryRecorded && dailyQuantityRecorded

theorem sortedWasteTreatment (keptSeparate dailyOriginRecorded dailyCategoryRecorded dailyQuantityRecorded : Bool) : sortedWasteTreatmentRule keptSeparate dailyOriginRecorded dailyCategoryRecorded dailyQuantityRecorded = true ↔ keptSeparate = true ∧ dailyOriginRecorded = true ∧ dailyCategoryRecorded = true ∧ dailyQuantityRecorded = true := by
  cases keptSeparate <;> cases dailyOriginRecorded <;> cases dailyCategoryRecorded <;> cases dailyQuantityRecorded <;> decide

example : sortedWasteTreatmentRule true true true true = true := by decide
example : sortedWasteTreatmentRule true true true false = false := by decide

/- 原文
第三十四条　单位和个人发现违反生活垃圾分类规定的行为，有权劝阻和投诉举报。
-/

/- 单位和个人劝阻及投诉举报。单位、个人发现违反分类规定的行为，有权劝阻和投诉举报 -/
def wasteReportingRightRule (observedViolation asksToDissuade asksToReport : Bool) : Bool :=
  observedViolation && (asksToDissuade || asksToReport)

theorem wasteReportingRight (report : Bool) : wasteReportingRightRule true true report = true := by
  decide +revert

example : wasteReportingRightRule true false true = true := by decide
example : wasteReportingRightRule false true true = false := by decide

end LocalLaw.«四川省».«遂宁市».«遂宁市城市生活垃圾分类管理条例»
