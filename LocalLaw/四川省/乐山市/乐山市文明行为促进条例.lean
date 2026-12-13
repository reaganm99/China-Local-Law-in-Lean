import Std

/- 《乐山市文明行为促进条例》
乐山市人民代表大会常务委员会 · 索引公布日 2026-08-07，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13eb1db2e3eab
-/

namespace LocalLaw.«四川省».«乐山市».«乐山市文明行为促进条例»

/- 原文
第十一条　在历史文化保护方面，遵守下列行为规范：
（一）保护峨眉山—乐山大佛世界文化和自然遗产、夹江东风堰世界灌溉工程遗产，遵守《峨眉山世界文化和自然遗产保护条例》、《乐山大佛世界文化和自然遗产保护条例》以及相关法律法规，维护世界遗产的原真性和完整性；
（二）保护嘉州古城、清溪古镇、箭板镇顺河古街等乐山历史文化名城、名镇和传统村落，保护郭沫若故居等文物古迹；
（三）保护和传承竹纸制作技艺、峨眉武术、沐川草龙和夹江年画等非物质文化遗产；
（四）挖掘、整理和合理利用历史文化资源，开展文化展示、非遗传承、爱国教育和民俗活动；
（五）其他历史文化保护的行为规范。
-/

/- 第一项世界遗产保护。同时维护世界遗产原真性和完整性。 -/
def worldHeritagePreservationRule (authenticityPreserved : Bool) (integrityPreserved : Bool) : Bool :=
  authenticityPreserved && integrityPreserved

theorem worldHeritagePreservation (authenticityPreserved : Bool) (integrityPreserved : Bool) :
    worldHeritagePreservationRule authenticityPreserved integrityPreserved = true ↔ authenticityPreserved = true ∧ integrityPreserved = true := by
  cases authenticityPreserved <;> cases integrityPreserved <;> decide

example : worldHeritagePreservationRule true true = true := by decide
example : worldHeritagePreservationRule true false = false := by decide

/- 原文
第十二条　在生态文明方面，遵守下列行为规范：
（一）保护峨眉山—乐山大佛、黑竹沟、大风顶、绿心等生态环境，维护生态系统多样性和生物多样性，保持动植物基因库的原始特性；
（二）保护岷江、大渡河、青衣江干流、支流以及湖泊、湿地原生态自然山水格局和原真性地域人文资源，遵守《乐山市三江岸线保护条例》以及相关法律法规，不违规占用水域、滩涂、岸线，不违规倾倒排泄物、污染物和废弃物；
（三）保护野生动物，不破坏野生动物栖息地，不非法捕捉、猎杀、买卖、食用野生动物，不非法买卖、食用野生动物制品；
（四）不违法违规垂钓、捕捞水生生物，不放流不符合生态要求的水生生物；
（五）科学开展国土绿化，保护和培育森林植被，保护珙桐、桫椤等珍稀野生植物，保护野生中药材资源，严格执行政府禁火令，严防森林火灾；
（六）不违规露天焚烧垃圾、秸秆、落叶等产生烟尘污染的物质，控制化学洗涤剂、化肥、农药的过量使用，防止环境污染；
（七）爱护绿地、公园，不攀折花草树木，不侵占或者损毁草坪；
（八）其他维护生态文明的行为规范。
-/

/- 第二项三江等水域岸线维护。不得违规占用水域、滩涂、岸线。 -/
def unlawfulWaterfrontOccupationRule (occupiesProtectedArea : Bool) (occupationViolatesRules : Bool) : Bool :=
  occupiesProtectedArea && occupationViolatesRules

theorem unlawfulWaterfrontOccupation (occupiesProtectedArea : Bool) (occupationViolatesRules : Bool) :
    unlawfulWaterfrontOccupationRule occupiesProtectedArea occupationViolatesRules = true ↔ occupiesProtectedArea = true ∧ occupationViolatesRules = true := by
  cases occupiesProtectedArea <;> cases occupationViolatesRules <;> decide

example : unlawfulWaterfrontOccupationRule true true = true := by decide
example : unlawfulWaterfrontOccupationRule false true = false := by decide

/- 原文
第十四条　在公共场所文明方面，遵守下列行为规范：
（一）遵循公共礼仪，言行举止得体，礼貌待人，着装整洁；
（二）讲究公共卫生，保持公共场所干净整洁，文明如厕，不乱扔垃圾，咳嗽、打喷嚏时遮掩口鼻，患有传染性疾病时遵守医疗卫生防疫规定；
（三）不在禁止吸烟的场所吸烟或者使用产生烟雾的香烟替代品；
（四）控制噪声污染，公共场所轻声接打电话，依照规定使用外放音响设施、设备，控制外放音量，不影响他人正常的工作和生活；
（五）娱乐、健身时合理使用场地、设施、设备，不以噪音或者其他方式影响他人；
（六）维护公共秩序，遵从公共场所“一米线”等文明标识的引导，等候服务有序排队，乘坐电梯先出后进，上下楼梯靠右侧通行；
（七）爱护公共设施，合理使用和保护园林绿化、文化娱乐、道路照明、城乡绿道等设施，不在公共设施设备上乱涂乱画或者张贴小广告；
（八）不违规摆摊设点、占道经营；
（九）集贸市场管理人应当加强市场环境卫生管理，保持市场及周边环境整洁有序；
（十）设置门店牌匾应当符合城市管理有关要求，遵循公序良俗，体现城市人文特色和业态特点，并与区域环境、建筑风格相协调；
（十一）其他维护公共场所文明的行为规范。
-/

/- 第三项公共场所吸烟。禁烟场所不得吸烟或使用产生烟雾的香烟替代品。 -/
def publicSmokingProhibitionRule (smokeFreeVenue : Bool) (smokingOrSmokeProducingSubstitute : Bool) : Bool :=
  smokeFreeVenue && smokingOrSmokeProducingSubstitute

theorem publicSmokingProhibition (smokeFreeVenue : Bool) (smokingOrSmokeProducingSubstitute : Bool) :
    publicSmokingProhibitionRule smokeFreeVenue smokingOrSmokeProducingSubstitute = true ↔ smokeFreeVenue = true ∧ smokingOrSmokeProducingSubstitute = true := by
  cases smokeFreeVenue <;> cases smokingOrSmokeProducingSubstitute <;> decide

example : publicSmokingProhibitionRule true true = true := by decide
example : publicSmokingProhibitionRule false true = false := by decide

/- 原文
第十五条　在交通文明方面，遵守下列行为规范：
（一）文明驾驶，行经斑马线礼让行人，不随意鸣笛，在出入口和拥堵缓行路段等道路互相礼让、有序通行，通过积水路段防止积水溅起妨碍他人；
（二）文明停车，在划定的停车位内按规定的朝向规范停放车辆，不占用无障碍停车位、盲道等无障碍设施；
（三）文明营运，营运车辆驾驶人不得实施甩客、欺客和拒载等行为，做到用语文明、服务规范；
（四）文明乘车，公共交通工具乘坐人不得实施滋扰其他乘客、占座等行为，遵从引导、自觉排队、先下后上，主动为老弱病残孕等有需要的乘客让座；
（五）文明骑行，骑行摩托车、电动自行车不实施乱穿道路、违规载人载物等违反交通规则的行为，不加装遮阳伞、雨棚等妨碍行车安全的装置，规范佩戴头盔，注意避让行人和其他车辆；
（六）文明行路，行人不实施违反交通信号指示乱穿道路等行为，通过路口或者横过道路时不嬉闹、不攀爬道路隔离设施；
（七）爱护共享交通工具，规范有序使用和停放；
（八）机动车驾乘人员不得向外抛掷物品；
（九）其他维护交通文明的行为规范。
-/

/- 第三项文明营运。营运车辆驾驶人不得甩客、欺客或拒载。 -/
def commercialDriverMisconductRule (commercialVehicleDriver : Bool) (abandonsDeceivesOrRefusesPassenger : Bool) : Bool :=
  commercialVehicleDriver && abandonsDeceivesOrRefusesPassenger

theorem commercialDriverMisconduct (commercialVehicleDriver : Bool) (abandonsDeceivesOrRefusesPassenger : Bool) :
    commercialDriverMisconductRule commercialVehicleDriver abandonsDeceivesOrRefusesPassenger = true ↔ commercialVehicleDriver = true ∧ abandonsDeceivesOrRefusesPassenger = true := by
  cases commercialVehicleDriver <;> cases abandonsDeceivesOrRefusesPassenger <;> decide

example : commercialDriverMisconductRule true true = true := by decide
example : commercialDriverMisconductRule false true = false := by decide

/- 原文
第十六条　在网络文明方面，遵守下列行为规范：
（一）尊重他人合法权益，不得利用网络进行侵犯他人名誉、隐私、知识产权和其他合法权益等活动；
（二）文明互动，理性表达，抵制谩骂、侮辱、诽谤、恐吓等网络暴力行为；
（三）传播先进文化，抵制恐怖、暴力、迷信、色情、低俗等不良信息；
（四）不传播含有丑化民族形象、破坏国家统一和诋毁英模烈士的言论、图片等信息；
（五）抵制网络谣言，不造谣、不信谣、不传谣；
（六）互联网上网服务营业场所的经营者不得接纳未成年人进入营业场所，应当在营业场所入口处的显著位置悬挂未成年人禁入标志；
（七）网络信息内容服务平台应当加强本平台网络信息内容生态治理，培育积极健康、向上向善的网络文化；
（八）其他维护网络文明的行为规范。
-/

/- 第六项禁入标志。上网服务营业场所经营者应在入口处显著位置悬挂未成年人禁入标志。 -/
def internetVenueSignRule (minorEntryBanSignAtEntrance : Bool) (signConspicuous : Bool) : Bool :=
  minorEntryBanSignAtEntrance && signConspicuous

theorem internetVenueSign (minorEntryBanSignAtEntrance : Bool) (signConspicuous : Bool) :
    internetVenueSignRule minorEntryBanSignAtEntrance signConspicuous = true ↔ minorEntryBanSignAtEntrance = true ∧ signConspicuous = true := by
  cases minorEntryBanSignAtEntrance <;> cases signConspicuous <;> decide

example : internetVenueSignRule true true = true := by decide
example : internetVenueSignRule true false = false := by decide

/- 原文
第十八条　在医疗文明方面，遵守下列行为规范：
（一）医务人员应当恪守医德，关心爱护、平等对待患者，尊重患者的知情权和隐私权，维护患者合法权益；
（二）医务人员应当遵守临床诊疗技术规范以及医学伦理规范，不对患者实施过度医疗；
（三）遵守诊疗制度和医疗卫生服务秩序，不影响医务人员的诊疗活动；
（四）尊重和理解医务人员，通过合法途径处理医疗纠纷，不扰乱医疗秩序；
（五）其他维护医疗文明的行为规范。
-/

/- 第四项医疗纠纷处理。通过合法途径处理医疗纠纷，并且不得扰乱医疗秩序。 -/
def medicalDisputeConductRule (usesLawfulChannel : Bool) (maintainsMedicalOrder : Bool) : Bool :=
  usesLawfulChannel && maintainsMedicalOrder

theorem medicalDisputeConduct (usesLawfulChannel : Bool) (maintainsMedicalOrder : Bool) :
    medicalDisputeConductRule usesLawfulChannel maintainsMedicalOrder = true ↔ usesLawfulChannel = true ∧ maintainsMedicalOrder = true := by
  cases usesLawfulChannel <;> cases maintainsMedicalOrder <;> decide

example : medicalDisputeConductRule true true = true := by decide
example : medicalDisputeConductRule true false = false := by decide

/- 原文
第十九条　在社区文明方面，遵守下列行为规范：
（一）不违法违规将住宅改变为经营性用房；
（二）不私搭乱建，不擅自改变、破坏建筑物结构和外观；
（三）不占用共有楼梯间、楼道、巷道，不占用、堵塞、封闭疏散通道、消防通道、安全出口，不侵占公共绿地、物业共用部位及共用设施设备；
（四）不从建筑物内向外抛掷物品；
（五）不私拉乱接电源，不在楼梯间、公共门厅、安全出口泊车充电；
（六）控制室内活动噪音，避免干扰他人正常生活；
（七）文明饲养宠物，采取控制宠物牵引绳等必要措施，避免伤害、惊扰他人，及时清理宠物粪便；
（八）不在城镇建成区内饲养家禽家畜，不占用公共区域种植蔬果；
（九）其他维护社区文明的行为规范。
-/

/- 第一项住宅用途变更。不得违法违规将住宅改为经营性用房。 -/
def unlawfulResidentialConversionRule (convertsResidenceToBusinessUse : Bool) (conversionViolatesRules : Bool) : Bool :=
  convertsResidenceToBusinessUse && conversionViolatesRules

theorem unlawfulResidentialConversion (convertsResidenceToBusinessUse : Bool) (conversionViolatesRules : Bool) :
    unlawfulResidentialConversionRule convertsResidenceToBusinessUse conversionViolatesRules = true ↔ convertsResidenceToBusinessUse = true ∧ conversionViolatesRules = true := by
  cases convertsResidenceToBusinessUse <;> cases conversionViolatesRules <;> decide

example : unlawfulResidentialConversionRule true true = true := by decide
example : unlawfulResidentialConversionRule false true = false := by decide

/- 原文
第二十二条　在家庭文明方面，遵守下列行为规范：
（一）尊老爱幼、男女平等、夫妻和睦、勤俭持家、邻里团结，树立优良家风，弘扬家庭美德；
（二）家庭成员之间互相扶持，不得遗弃、虐待，不得实施家庭暴力；
（三）成年子女对父母履行赡养、扶助和保护的义务，关心照料和看望问候父母；
（四）监护人对未成年人不溺爱、不放任、不纵容，正确履行监护职责和抚养、家庭教育义务；
（五）其他维护家庭文明的行为规范。
-/

/- 第三项成年子女对父母的义务。成年子女应履行赡养、扶助和保护义务，并关心照料、看望问候父母。 -/
def adultChildDutiesRule (supportsAssistsAndProtects : Bool) (caresForAndVisitsParents : Bool) : Bool :=
  supportsAssistsAndProtects && caresForAndVisitsParents

theorem adultChildDuties (supportsAssistsAndProtects : Bool) (caresForAndVisitsParents : Bool) :
    adultChildDutiesRule supportsAssistsAndProtects caresForAndVisitsParents = true ↔ supportsAssistsAndProtects = true ∧ caresForAndVisitsParents = true := by
  cases supportsAssistsAndProtects <;> cases caresForAndVisitsParents <;> decide

example : adultChildDutiesRule true true = true := by decide
example : adultChildDutiesRule true false = false := by decide

/- 原文
第二十八条　市、县级人民政府应当按照全国文明城市创建标准，科学规划、合理布局，建设完善下列设施：
（一）道路、桥梁、隔离带和交通标志标线等交通设施；
（二）人行横道、过街天桥、地下通道、绿化照明和停车场及充电桩等市政设施；
（三）盲道、无障碍坡道、残疾人专用停车泊位和电梯等设施以及公共聚集场所的急救设施；
（四）行政区划、住宅小区、街道、楼栋和门牌等地名标志设施；
（五）景区、景点的指示标志，界碑、世界遗产徽志、标志说明等旅游服务设施；
（六）未成年人活动场所及服务设施；
（七）体育场（馆）、文化馆（站）、图书馆和影剧院等公共文化设施；
（八）公园、广场等休闲娱乐场所公共设施；
（九）商场、超市、农贸市场和集市市场等经营场所服务设施；
（十）公共厕所、垃圾存放清运和污水收集处理等环卫设施；
（十一）广告栏、宣传栏等广告宣传设施；
（十二）其他与文明行为促进有关的设施。
相关部门和经营管理单位应当加强对前款设施的日常维护和管理，保证设施完好、使用安全、整洁有序、干净卫生。
-/

/- 第二款设施维护。相关部门和经营管理单位应加强日常维护和管理，并保证设施完好、安全、整洁卫生。 -/
def civicFacilityMaintenanceRule (routineMaintenanceAndManagement : Bool) (intactSafeOrderlyAndClean : Bool) : Bool :=
  routineMaintenanceAndManagement && intactSafeOrderlyAndClean

theorem civicFacilityMaintenance (routineMaintenanceAndManagement : Bool) (intactSafeOrderlyAndClean : Bool) :
    civicFacilityMaintenanceRule routineMaintenanceAndManagement intactSafeOrderlyAndClean = true ↔ routineMaintenanceAndManagement = true ∧ intactSafeOrderlyAndClean = true := by
  cases routineMaintenanceAndManagement <;> cases intactSafeOrderlyAndClean <;> decide

example : civicFacilityMaintenanceRule true true = true := by decide
example : civicFacilityMaintenanceRule true false = false := by decide

/- 原文
第三十二条　市、县级精神文明建设工作机构对有关单位未履行文明行为促进工作职责的，可以会同有关主管部门发出提示函，要求其限期改正；拒不改正的，自责令改正之日起不得参加下一届本市文明称号评选；已经获得文明称号的，依法提请撤销其称号。
-/

/- 拒不改正与下一届评选。有关单位受责令改正后拒不改正的，自责令改正之日起不得参加下一届本市文明称号评选。 -/
def civilTitleIneligibilityRule (correctionOrdered : Bool) (refusesCorrection : Bool) : Bool :=
  correctionOrdered && refusesCorrection

theorem civilTitleIneligibility (correctionOrdered : Bool) (refusesCorrection : Bool) :
    civilTitleIneligibilityRule correctionOrdered refusesCorrection = true ↔ correctionOrdered = true ∧ refusesCorrection = true := by
  cases correctionOrdered <;> cases refusesCorrection <;> decide

example : civilTitleIneligibilityRule true true = true := by decide
example : civilTitleIneligibilityRule true false = false := by decide

/- 原文
第三十六条　违反本条例规定，应当受到罚款行政处罚的，违法行为人可以向实施该行政处罚的行政机关申请参加志愿者组织、助残、助医、维持道路交通、社会治安公共秩序等公益性社会服务，行政机关可以根据违法行为和社会服务岗位设置的实际情况，安排其参加相应的社会服务；违法行为人参加并完成相应的社会服务，经相关行政机关认定的，可以依法从轻、减轻或者不予罚款处罚。
-/

/- 罚款裁量条件。对本应受罚款的行为人，完成相应公益服务且经相关行政机关认定的，可以依法从轻、减轻或者不予罚款。 -/
def serviceBasedFineDiscretionRule (liableToFine : Bool) (completedAssignedService : Bool) (recognizedByAuthority : Bool) : Bool :=
  liableToFine && completedAssignedService && recognizedByAuthority

theorem serviceBasedFineDiscretion (liableToFine : Bool) (completedAssignedService : Bool) (recognizedByAuthority : Bool) :
    serviceBasedFineDiscretionRule liableToFine completedAssignedService recognizedByAuthority = true ↔ liableToFine = true ∧ completedAssignedService = true ∧ recognizedByAuthority = true := by
  cases liableToFine <;> cases completedAssignedService <;> cases recognizedByAuthority <;> decide

example : serviceBasedFineDiscretionRule true true true = true := by decide
example : serviceBasedFineDiscretionRule true true false = false := by decide

end LocalLaw.«四川省».«乐山市».«乐山市文明行为促进条例»
