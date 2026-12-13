import Std

/- 《金昌市文明行为促进条例》
金昌市人民代表大会常务委员会 · 索引公布日 2026-08-07，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d34ce3566b8
-/

namespace LocalLaw.«甘肃省».«金昌市».«金昌市文明行为促进条例»

/- 原文
第十条　禁止下列不文明行为：
（一）在禁烟场所（区域）吸烟；
（二）乱扔果皮、烟头、纸屑、口香糖、塑料袋等废弃物；
（三）随地吐痰、便溺；
（四）乱倒垃圾、污水、其他污秽物；
（五）在人口集中地区、机场周围、交通干线附近以及省级以上人民政府划定的其他区域和规定的时段露天焚烧秸秆、落叶等产生烟尘污染的物质；
（六）在禁止的时段和区域内露天烧烤；
（七）在住宅小区公共场地或者屋顶乱堆、乱放杂物；
（八）高空抛物；
（九）在建（构）筑物的外墙、楼道、楼梯和树木、电线杆及其他户外设施上违规张贴、涂写、刻划及挂置物品；
（十）侵占、损坏公共设施设备及附属设施；
（十一）乱搭、乱建建（构）筑物，侵占公共空间；
（十二）违反有关规定燃放烟花爆竹；
（十三）其他违反法律、法规的不文明行为。
-/

/- 露天烧烤。露天烧烤在禁止时段及禁止区域内属于本款禁止行为。 -/
def barbecueProhibition (inProhibitedTime inProhibitedArea : Bool) : Bool :=
  inProhibitedTime && inProhibitedArea

theorem barbecueProhibitionBoundary (inProhibitedTime inProhibitedArea : Bool) :
    barbecueProhibition inProhibitedTime inProhibitedArea = (inProhibitedTime && inProhibitedArea) := by
  rfl

example : barbecueProhibition true true = true := by decide
example : barbecueProhibition true false = false := by decide

/- 原文
第十一条　在维护公共环境方面，自觉践行下列行为：
（一）参加义务植树、护林防火、养绿护绿等活动，保护野生动植物；
（二）不损毁花草树木，不侵占公共绿地；
（三）选购绿色产品和简易包装的商品，减少使用塑料包装品，少用或者不用一次性制品；
（四）生活垃圾分类投放，爱护公共卫生；
（五）绿色出行，优先选择公交车、自行车或者步行；
（六）不在城市建成区内使用小煤炉；
（七）节约水、电、燃油、天然气等资源，合理使用公共资源；
（八）饲养家畜家禽遵守有关规定，不干扰他人生活，不影响环境卫生；
（九）其他维护公共环境的行为。
-/

/- 建成区小煤炉。维护公共环境的列举行为包括不在城市建成区内使用小煤炉。 -/
def smallCoalStoveConflict (builtUpArea usesSmallCoalStove : Bool) : Bool :=
  builtUpArea && usesSmallCoalStove

theorem smallCoalStoveConflictBoundary (builtUpArea usesSmallCoalStove : Bool) :
    smallCoalStoveConflict builtUpArea usesSmallCoalStove = (builtUpArea && usesSmallCoalStove) := by
  rfl

example : smallCoalStoveConflict true true = true := by decide
example : smallCoalStoveConflict false true = false := by decide

/- 原文
第十三条　在文明生活方面，自觉践行下列行为：
（一）家庭成员应当平等相待、互敬互爱，关注未成年人的教育和引导，关心老年人和其他特殊成员的生活，给予他们精神陪伴；
（二）邻里之间应当和睦相处，互相谅解，尊重习俗，礼让为先；
（三）弘扬文明新风，从简操办婚丧嫁娶等事宜，自觉抵制高价彩礼；
（四）抵制封建迷信及其他低俗活动；
（五）勤俭节约，开展“光盘行动”，制止餐饮浪费，文明用餐，使用公筷（夹）、公勺；
（六）不非法食用、买卖野生动物及其制品；
（七）在公共场所咳嗽、打喷嚏时遮掩口鼻，患有流行性感冒等传染性呼吸道疾病时佩戴口罩；
（八）在室内进行装修装饰作业，使用家用电器、乐器或者进行其他家庭室内娱乐活动时，应当采取有效措施，减轻、避免对周围居民造成环境噪声污染；
（九）不在建筑物的窗外、阳台外、屋顶等空间吊挂、晾晒、堆放有碍市容的物品，防止高空坠物；
（十）不在楼道内停放电动自行车；
（十一）文明如厕，爱护公厕设施、环境卫生；
（十二）其他文明健康生活、维护社区和谐的行为。
-/

/- 楼道停放电动自行车。文明生活包括不在楼道内停放电动自行车。 -/
def corridorBikeParking (electricBicycle parkedInCorridor : Bool) : Bool :=
  electricBicycle && parkedInCorridor

theorem corridorBikeParkingBoundary (electricBicycle parkedInCorridor : Bool) :
    corridorBikeParking electricBicycle parkedInCorridor = (electricBicycle && parkedInCorridor) := by
  rfl

example : corridorBikeParking true true = true := by decide
example : corridorBikeParking true false = false := by decide

/- 原文
第十四条　在文明出行方面，自觉践行下列行为：
（一）车辆、行人应当按照交通信号指示通行，主动让行警车、消防车、救护车、工程救险车等执行紧急任务的车辆；
（二）驾驶机动车时应当规范使用灯光和喇叭，不随意变道、超车，不使用手持电话，行经人行横道时减速行驶，礼让行人；
（三）车辆低速通过积水路段，防止积水溅起妨碍他人；
（四）驾驶非机动车应当遵守有关交通安全的规定，不逆向行驶、超速行驶，不在机动车道、人行道上和公园、广场内行驶；
（五）驾驶或者乘坐机动车时，不向车外抛洒物品；
（六）驾驶机动车辆，不扰民，不危险驾驶；
（七）电动自行车驾乘人员要戴头盔；
（八）行人应当在人行道内行走，没有人行道的靠道路右侧行走，车辆礼让时应当快速通过；
（九）行人通过路口或者横过道路时，走人行横道或者过街设施，不跨越、倚坐道路隔离设施，不逗留，不嬉戏打闹，不浏览手持电子设备；
（十）爱护互联网租赁车辆，安全行驶、规范停放；
（十一）车辆在划定区域按指示方向停放，不占用人行道、盲道、消防通道、应急车道，不妨碍其他车辆出入；
（十二）乘坐公共交通工具有序上下，主动为老、幼、病、残、孕及怀抱婴儿的乘客让座，自觉维护车内环境卫生，不影响驾驶人员安全驾驶，不抢占座位或者强迫他人让座，不饮食有异味的食品；
（十三）其他维护交通安全秩序的行为。
-/

/- 行人通行位置。有则走人行道，无则靠道路右侧。 -/
def pedestrianLocation (hasSidewalk onSidewalk onRight : Bool) : Bool :=
  if hasSidewalk then onSidewalk else onRight

theorem pedestrianLocationBoundary (hasSidewalk onSidewalk onRight : Bool) :
    pedestrianLocation hasSidewalk onSidewalk onRight = (if hasSidewalk then onSidewalk else onRight) := by
  rfl

example : pedestrianLocation false false true = true := by decide
example : pedestrianLocation true false true = false := by decide

/- 原文
第十六条　文明就医，遵守秩序，保持安静，服从指导管理，尊重医学规律。依法处理医疗纠纷，不得侮辱、谩骂、威胁、殴打、挟持医务人员，不得损坏公共财产，不得聚众滋事。
-/

/- 医疗纠纷处理。文明就医遵守秩序，医疗纠纷依法处理。 -/
def civilVisitAndDispute (keepsOrder usesLawfulDisputeHandling : Bool) : Bool :=
  keepsOrder && usesLawfulDisputeHandling

theorem civilVisitAndDisputeBoundary (keepsOrder usesLawfulDisputeHandling : Bool) :
    civilVisitAndDispute keepsOrder usesLawfulDisputeHandling = (keepsOrder && usesLawfulDisputeHandling) := by
  rfl

example : civilVisitAndDispute true true = true := by decide
example : civilVisitAndDispute true false = false := by decide

/- 原文
第十八条　文明上网，自觉维护网络安全和网络秩序，不编造、发布和传播虚假信息、低俗淫秽信息以及危害国家安全、损害他人合法权益的信息。
-/

/- 虚假信息行为。网上不得编造、发布和传播虚假信息。 -/
def falseInformationConduct (falseInformation fabricated published spread : Bool) : Bool :=
  falseInformation && (fabricated || published || spread)

theorem falseInformationConductBoundary (falseInformation fabricated published spread : Bool) :
    falseInformationConduct falseInformation fabricated published spread = (falseInformation && (fabricated || published || spread)) := by
  rfl

example : falseInformationConduct true false false true = true := by decide
example : falseInformationConduct false true true true = false := by decide

/- 原文
第十九条　从事社会服务的组织和个人，应当践行下列行为：
（一）提供教育、医疗等社会公共服务的，应当遵守行业规范，履行法定职责，恪守职业道德；
（二）供水、供电、供热、供气、金融、通信、交通、旅游、物业等经营者应当遵守行业规范，诚信经营，文明服务，保障消费者合法权益；
（三）公共交通工具驾驶人员应当遵守职业规范，按照规定班次、线路行驶，不追逐竞驶、串线运营，不拒载、甩客宰客，不损害乘客合法权益、危害乘车安全；
（四）互联网租赁车运营单位应当按照行业管理规定，加强车辆停放管理，及时修复、清理损坏和废弃车辆；
（五）邮政、快递、外卖等物流配送企业应当建立企业内部交通安全管理制度，邮政、快递、外卖等物流配送从业人员应当遵守交通安全规范，不得实施妨碍道路交通安全的行为；
（六）机场、车站等处应当规范设置购票区、等候区、出入通道，设置醒目导向标志，保持环境整洁卫生，加强引导管理，维护正常公共秩序；
（七）机场、车站、政务大厅、医院、景区景点、大型商场，应当设置无障碍卫生间和母婴室，配备饮水设施、轮椅等便民用品以及必要的急救药物、设备设施；
（八）旅游景区景点经营者或者管理者应当完善旅游设施设备，科学合理设置游览导向、服务规范、注意事项等标志，加强巡查管理，做好客流调控，维护正常旅游秩序，及时劝阻、制止游客不文明行为，保障游客安全有序参观游览；
（九）旅游从业人员不强迫游客购物并私自安排旅游项目，不得对游客有侮辱、谩骂、威胁、殴打等损害其合法权益的行为；
（十）法律、法规的其他规定。
-/

/- 公共交通驾驶人员。按规定班次、线路行驶。 -/
def transitScheduleAndRoute (scheduledRun prescribedRoute : Bool) : Bool :=
  scheduledRun && prescribedRoute

theorem transitScheduleAndRouteBoundary (scheduledRun prescribedRoute : Bool) :
    transitScheduleAndRoute scheduledRun prescribedRoute = (scheduledRun && prescribedRoute) := by
  rfl

example : transitScheduleAndRoute true true = true := by decide
example : transitScheduleAndRoute true false = false := by decide

/- 原文
第三十二条　市、县（区）人民政府相关职能部门履行以下职责：
（一）网信部门应当加强网络空间治理，净化网络环境，倡导文明上网，监测网络不文明行为，协助公安机关查处网络违法行为，推动网络文明建设；
（二）发展改革、市场监管等主管部门应当加强社会信用体系建设，建立完善信用信息共享平台，建立健全守信联合激励和失信联合惩戒机制，规范信用信息的归集、存储和使用，提高全社会诚信意识和信用水平；
（三）公安机关在依法打击违法犯罪、开展治安防范和矛盾纠纷排查化解过程中，应当加强法治教育和道德教育，维护社会和谐稳定；
（四）交通运输主管部门应当加强对公共汽车、出租车等公共交通工具运营单位的监督管理，督促其开展从业者职业道德教育，提升文明服务水平；
（五）邮政管理部门应当会同公安部门，依法规范快递服务车辆的管理和使用，监督其落实内部交通安全管理制度；
（六）民政主管部门应当加强社会组织管理，充分发挥社会组织在文明行为促进工作中的作用，加强教育引导，推进婚俗、殡葬改革；
（七）教育主管部门和各类教育机构，应当将文明行为养成教育纳入教育、教学内容，开展文明校园创建和文明教育实践活动，教育引导学生养成文明习惯，防止校园欺凌，保障校园安全；
（八）宣传、新闻出版、文化广电和旅游、工信、城市管理等主管部门，应当加强对所属行业、文艺团体的管理，督促报刊杂志、广播电视、网络媒体、户外广告设施等媒介，通过开办文明行为宣传栏目、专题节目，刊登、播出公益广告等形式，宣传文明行为规范，传播文明行为先进事迹，批评和谴责不文明行为，引导各类文艺团体通过创作、演出等形式倡导文明行为、弘扬文明新风。
-/

/- 交通运输主管部门。监督公共交通运营单位并督促其进行从业者职业道德教育。 -/
def transportDepartmentDuties (supervisesOperators urgesEthicsEducation : Bool) : Bool :=
  supervisesOperators && urgesEthicsEducation

theorem transportDepartmentDutiesBoundary (supervisesOperators urgesEthicsEducation : Bool) :
    transportDepartmentDuties supervisesOperators urgesEthicsEducation = (supervisesOperators && urgesEthicsEducation) := by
  rfl

example : transportDepartmentDuties true true = true := by decide
example : transportDepartmentDuties true false = false := by decide

/- 原文
第三十九条　不文明行为实施人阻碍行政执法人员依法执行职务的，由公安机关依法处理。
-/

/- 阻碍行政执法。不文明行为实施人阻碍行政执法人员依法执行职务的由公安机关依法处理。 -/
def policeHandlingOfObstruction (uncivilActorObstructs officerActingLawfully : Bool) : Bool :=
  uncivilActorObstructs && officerActingLawfully

theorem policeHandlingOfObstructionBoundary (uncivilActorObstructs officerActingLawfully : Bool) :
    policeHandlingOfObstruction uncivilActorObstructs officerActingLawfully = (uncivilActorObstructs && officerActingLawfully) := by
  rfl

example : policeHandlingOfObstruction true true = true := by decide
example : policeHandlingOfObstruction true false = false := by decide

end LocalLaw.«甘肃省».«金昌市».«金昌市文明行为促进条例»


/- 《金昌市文明行为促进条例》
金昌市人民代表大会常务委员会 · 索引公布日 2026-08-07，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d34ce3566b8
-/

namespace LocalLaw.«甘肃省».«金昌市».«金昌市文明行为促进条例».Extra27

/- 原文
第二十七条　鼓励支持无偿献血、捐献人体细胞、人体组织、人体器官、遗体，保障无偿献血、捐献者本人及其亲属依法享受优待和礼遇。
-/

/- 捐献者及亲属的依法优待。无偿献血或其他所列捐献的本人及亲属依法享受优待和礼遇 -/
def bloodAndOtherDonorPreference (unpaidBloodDonation listedNonBloodDonation donor donorRelative statutoryConditionsMet : Bool) : Bool :=
  (unpaidBloodDonation || listedNonBloodDonation) && (donor || donorRelative) && statutoryConditionsMet

theorem bloodAndOtherDonorPreferenceBoundary :
    bloodAndOtherDonorPreference true true true true true = true ∧ bloodAndOtherDonorPreference true true true true false = false := by decide

example : bloodAndOtherDonorPreference true true true true true = true := by decide
example : bloodAndOtherDonorPreference true true true true false = false := by decide

end LocalLaw.«甘肃省».«金昌市».«金昌市文明行为促进条例».Extra27
