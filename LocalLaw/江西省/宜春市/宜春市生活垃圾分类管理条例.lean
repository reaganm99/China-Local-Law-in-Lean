import Std

/- 《宜春市生活垃圾分类管理条例》
宜春市人民代表大会常务委员会 · 索引公布日 2023-12-15，施行日 2023-12-15
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce868e9143ff9
-/

namespace LocalLaw.«江西省».«宜春市».«宜春市生活垃圾分类管理条例»

/- 原文
第六条　市、县（市、区）城市管理主管部门是本行政区域内生活垃圾分类管理的主管部门，负责生活垃圾管理工作的督促指导以及生活垃圾分类、投放、收集、运输、处置的监督管理等工作。
其他相关部门按照以下职责，协同做好生活垃圾管理工作：
（一）发展改革主管部门负责生活垃圾分类投放、收集、运输和处置等设施项目的立项审批等工作；
（二）自然资源主管部门负责将生活垃圾分类设施建设内容纳入相关规划，督促相关新建项目建设开发单位配套建设生活垃圾分类设施，保障生活垃圾分类处理设施的建设用地等工作；
（三）住房和城乡建设主管部门负责生活垃圾分类收集、处置设备设施的建设，督促物业服务企业开展生活垃圾分类工作，将生活垃圾分类管理纳入物业服务企业的信用管理体系等工作；
（四）生态环境主管部门负责生活垃圾污染环境防治的监督管理等工作；
（五）商务主管部门负责可回收物回收利用的监督管理和农贸市场、大型商超生活垃圾减量的推进工作；
（六）教育主管部门负责中小学校、幼儿园生活垃圾减量分类知识的普及宣传等工作；
（七）文化广电新闻旅游主管部门负责旅行社、导游等从事旅游行业的单位和个人生活垃圾源头减量和分类的宣传教育工作；
（八）财政、公安、交通运输、农业农村、水利、应急管理、市场监督管理、科技、机关事务管理等部门按照法律、法规、规章以及本级人民政府确定的职责，做好生活垃圾分类管理的相关工作。
-/

/- 生活垃圾分类属地主管部门。市、县级城市管理主管部门负责本行政区域内的生活垃圾分类管理 -/
def classificationAuthority (cityOrCountyUrbanManagement withinJurisdiction : Bool) : Bool :=
  cityOrCountyUrbanManagement && withinJurisdiction

theorem classificationAuthorityIsTerritorial (authority : Bool) : classificationAuthority authority false = false := by
  cases authority <;> decide

example : classificationAuthority true true = true := by decide
example : classificationAuthority true false = false := by decide

/- 原文
第十七条　推行净菜上市、洁净农副产品进城，鼓励农贸市场果皮菜叶就地资源化处置。
-/

/- 农贸市场果皮菜叶的就地资源化鼓励。农贸市场果皮菜叶就地资源化处置属于鼓励事项 -/
def onSiteRecoveryEncouraged (farmersMarket produceScraps onSite : Bool) : Bool :=
  farmersMarket && produceScraps && onSite

theorem encouragementRequiresOnSite (market scraps : Bool) : onSiteRecoveryEncouraged market scraps false = false := by
  cases market <;> cases scraps <;> decide

example : onSiteRecoveryEncouraged true true true = true := by decide
example : onSiteRecoveryEncouraged true true false = false := by decide

/- 原文
第十九条　本市生活垃圾分为以下四类：
（一）可回收物，是指适宜回收和资源化利用的生活垃圾，包括纸类、塑料、玻璃、金属和纺织物等；
（二）厨余垃圾，是指易腐烂的，含有机质的生活垃圾，包含：废弃的食材、剩菜剩饭、过期食品、瓜皮果核、茶渣等，超市、农贸市场、农产品批发市场废弃的蔬菜瓜果、腐肉、肉碎骨、水产品、畜禽内脏等；
（三）有害垃圾，是指对人体健康或者自然环境造成直接或者潜在危害的生活垃圾，包括废电池、废灯管、废油漆、废日用化学品和过期药品等；
（四）其他垃圾，是指除去可回收物、厨余垃圾、有害垃圾之外的生活垃圾，包括厕纸、废弃卫生巾、一次性纸尿布、烟蒂和清扫渣土等。
鼓励有处置条件的区域和场所在前款规定的生活垃圾分类基础上进行更具体的分类。
农村应当分类设置厨余垃圾、其他垃圾的收集容器，根据需要集中设置可回收物、有害垃圾的收集容器。
-/

/- 农村分类收集容器设置。农村分类设置厨余和其他垃圾收集容器，按需要集中设置可回收物、有害垃圾收集容器 -/
inductive RuralWasteCategory where
  | recyclable | food | hazardous | other

def ruralBinRequired (category : RuralWasteCategory) (centralCollectionNeeded : Bool) : Bool :=
  match category with
  | .food | .other => true
  | .recyclable | .hazardous => centralCollectionNeeded

theorem baseRuralBinsRequired (needed : Bool) :
    ruralBinRequired .food needed = true ∧ ruralBinRequired .other needed = true :=
  ⟨rfl, rfl⟩

example : ruralBinRequired .hazardous true = true := by decide
example : ruralBinRequired .recyclable false = false := by decide

/- 原文
第三十一条　生活垃圾应当采取下列方式进行分类处置：
（一）可回收物由再生资源回收利用企业或者资源综合利用企业采用循环利用的方式进行处置；
（二）厨余垃圾由具有经营许可证的处置单位采用生化处置等方式利用或者按规定就近就地自行处置；
（三）有害垃圾由具有危险废物处置经营许可证的单位进行无害化处置，按照国家污染控制标准要求贮存，采取有效污染防治措施，防止产生二次污染；
（四）其他垃圾由具有经营许可证的处置单位进行无害化焚烧，超过无害化焚烧能力或者因紧急情况不能焚烧的，可以进行应急卫生填埋。
前款规定的就近就地自行处置办法由市人民政府制定。
农村生活垃圾中的厨余垃圾，可以由村民自行收集采用沤肥等无害化方式处理；村民无法自行处理的，村民委员会或者乡（镇）人民政府可以根据实际情况，选用符合生态环境保护要求的方式进行处理，减少生活垃圾的外运量。
-/

/- 就近就地自行处置办法制定权。就近就地自行处置办法由市人民政府制定 -/
def nearbyDisposalRulemaker (isMunicipalGovernment withinRuleSubject : Bool) : Bool :=
  isMunicipalGovernment && withinRuleSubject

theorem municipalGovernmentMakesNearbyDisposalRules (subject : Bool) : nearbyDisposalRulemaker false subject = false := by
  cases subject <;> decide

example : nearbyDisposalRulemaker true true = true := by decide
example : nearbyDisposalRulemaker false true = false := by decide

/- 原文
第四十七条　本条例自2019年1月1日起施行。
-/

/- 施行日。条文给定施行起点为2019年1月1日。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def onOrAfterOriginalStart (year month day : Nat) : Bool :=
  decide (20190101 ≤ year * 10000 + month * 100 + day)

theorem originalStartBoundary :
    onOrAfterOriginalStart 2019 1 1 = true ∧ onOrAfterOriginalStart 2018 12 31 = false := by
  decide

example : onOrAfterOriginalStart 2019 1 2 = true := by decide
example : onOrAfterOriginalStart 2018 12 30 = false := by decide

end LocalLaw.«江西省».«宜春市».«宜春市生活垃圾分类管理条例»
