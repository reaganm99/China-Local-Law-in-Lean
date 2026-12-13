import Std

/- 《平凉市文明行为促进条例》
平凉市人民代表大会常务委员会 · 索引公布日 2024-10-15，施行日 2024-11-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192fb6a1b946b42
-/

namespace LocalLaw.«甘肃省».«平凉市».«平凉市文明行为促进条例»

/- 原文
第五条　市、县（市、区）精神文明建设牵头协调部门统筹推进本行政区域内文明行为的促进工作，负责文明行为促进工作的指导、协调、监督、检查和宣传等事宜。
-/

/- 文明行为促进的统筹职责。本行政区域内的统筹推进由市、县（市、区）精神文明建设牵头协调部门负责。 -/
def coordinatesCivilConduct (isLeadDepartment withinJurisdiction : Bool) : Bool :=
  isLeadDepartment && withinJurisdiction

theorem leadDepartmentCoordinatesLocally : coordinatesCivilConduct true true = true := rfl

example : coordinatesCivilConduct true false = false := rfl
example : coordinatesCivilConduct false true = false := rfl
example : coordinatesCivilConduct true true = true := rfl

/- 原文
第八条　公民应当保护生态环境，自觉遵守下列规定：
（一）在甘肃太统—崆峒山国家级自然保护区内，严格执行有关法律法规，不得擅自进入划定的保护区域，不得投喂、诱捕野生动物，不得食用野生动物及其制品；
（二）在泾河、葫芦河等流域内，严格执行有关法律法规，不得破坏渔业资源和水域生态；
（三）严格执行《平凉市饮用水水源地保护条例》，不得在饮用水水源保护区从事可能污染水体的活动；
（四）严格执行《平凉市烟花爆竹燃放管理规定》，不得以不安全不文明的方式燃放烟花爆竹，不得在禁止的时段和区域内燃放烟花爆竹；
（五）严格执行《平凉市扬尘污染防治条例》，不得从事对大气环境造成污染的活动；
（六）严格执行《平凉市古树名木保护条例》，不得从事损害古树名木及古树后续资源的活动；
（七）开展野外徒步、宿营、垂钓和观看演出等活动，自行清理废弃物；
（八）其他保护生态环境的文明行为规范。
-/

/- 第七项活动废弃物清理。开展野外徒步、宿营、垂钓或观看演出等活动时，自行清理废弃物。 -/
def activityWasteCompliance (listedActivity hasWaste clearedPersonally : Bool) : Bool :=
  !(listedActivity && hasWaste) || clearedPersonally

theorem listedActivityWasteMustBeCleared (clearedPersonally : Bool) :
    activityWasteCompliance true true clearedPersonally = true ↔ clearedPersonally = true := by
  cases clearedPersonally <;> decide

example : activityWasteCompliance true true true = true := rfl
example : activityWasteCompliance true true false = false := rfl

/- 原文
第十条　公民应当爱护公共环境卫生，自觉遵守下列规定：
（一）不随地吐痰、便溺，文明如厕，爱护公厕设施；
（二）分类投放垃圾，不乱扔果皮、纸屑、塑料袋、口香糖、烟头等废弃物；
（三）不随意在建筑物、构筑物、地面等公共设施上涂写、刻画、喷涂、粘贴；
（四）不损坏公共环境卫生设施、花草树木，不在禁止的时段和区域内露天烧烤；
（五）在公共场所咳嗽、打喷嚏时遮掩口鼻，患有呼吸道传染性疾病时佩戴口罩；
（六）文明祭祀，不随意抛撒、焚烧丧葬祭奠物品；
（七）其他维护公共环境卫生的行为规范。
-/

/- 第二项垃圾分类投放。投放垃圾时应当分类，并不得乱扔废弃物。 -/
def wasteDisposalCompliance (sorted littered : Bool) : Bool :=
  sorted && !littered

theorem wasteDisposalRequiresNoLittering (sorted littered : Bool) :
    wasteDisposalCompliance sorted littered = true → littered = false := by
  cases sorted <;> cases littered <;> decide

example : wasteDisposalCompliance true false = true := rfl
example : wasteDisposalCompliance true true = false := rfl

/- 原文
第十一条　公民应当文明出行，自觉遵守下列规定：
（一）行人在人行道内行走，通过有交通信号指示的路口，按照交通信号指示通行，不随意横穿道路、跨越道路隔离设施；
（二）乘坐公共交通工具，先下后上，主动为老、幼、病、残、孕乘客让座，不得强行占座，不得干扰驾驶人员安全驾驶；
（三）文明规范使用、停放共享交通工具，不得毁损、抛弃、私自占用共享交通工具及其附属设备；
（四）非机动车应当按照交通信号指示行驶，不得违规占用机动车道，不得逆行、抢行；
（五）摩托车、电动自行车驾驶人和乘坐人按规定佩戴安全头盔；
（六）驾驶车辆礼让行人，规范使用灯光和喇叭，低速通过扬尘、积水路段，不向车外抛洒物品；
（七）驾驶车辆主动避让执行紧急任务的消防车、救护车、工程救险车、警车等应急车辆，不得违法占用应急车道；
（八）机动车、非机动车按规定停放，不得占用无障碍设施通道和应急通道，不得妨碍车辆和行人通行；
（九）其他文明出行的行为规范。
-/

/- 第一项行人路口通行。行人通过设有交通信号指示的路口，应按信号指示通行。 -/
def pedestrianSignalCompliance (signalized followedSignal : Bool) : Bool :=
  !signalized || followedSignal

theorem signalizedCrossingRequiresCompliance (followedSignal : Bool) :
    pedestrianSignalCompliance true followedSignal = true ↔ followedSignal = true := by
  cases followedSignal <;> decide

example : pedestrianSignalCompliance true true = true := rfl
example : pedestrianSignalCompliance true false = false := rfl

/- 原文
第十三条　公民应当维护社区文明，自觉遵守下列规定：
（一）合理使用共用区域，不得在建筑物的阳台外、窗外、屋顶、平台、外走廊、楼道等空间堆放、吊挂影响他人生活、危害他人安全的物品，不得私自占用绿地、空地、空间；
（二）不得违章搭建，擅自设置地桩、地锁等，不得占用消防通道，不得占用他人车位；
（三）在指定区域规范停放电动车，不得在建筑物公共门厅、疏散走道、楼梯间、安全出口停放电动车或者为电动车充电；
（四）在室内进行装修装饰、安装维修作业或者娱乐、健身等活动时，采取有效措施，避免干扰周围居民正常生活；
（五）饲养宠物自觉维护公共环境卫生，不得影响他人生活；
（六）其他维护社区文明的行为规范。
-/

/- 第四项室内活动减扰。室内装修、安装维修、娱乐或健身等活动中，应采取有效措施避免干扰周围居民正常生活。 -/
def neighborhoodMitigationCompliance (listedIndoorActivity effectiveMeasures : Bool) : Bool :=
  !listedIndoorActivity || effectiveMeasures

theorem listedIndoorActivityRequiresMitigation (effectiveMeasures : Bool) :
    neighborhoodMitigationCompliance true effectiveMeasures = true ↔ effectiveMeasures = true := by
  cases effectiveMeasures <;> decide

example : neighborhoodMitigationCompliance true true = true := rfl
example : neighborhoodMitigationCompliance true false = false := rfl

/- 原文
第十五条　公民应当文明使用网络，自觉遵守下列规定：
（一）不得编造、散布危害国家安全、公共秩序和侵犯他人合法权益的信息，不得传播暴力、色情等不良信息；
（二）抵制网络暴力，不得以发帖、跟帖、评论等方式谩骂、侮辱、诽谤、恐吓、恶意诋毁他人；
（三）不得使用生成式人工智能侵害他人肖像权、名誉权、荣誉权、隐私权和个人信息权益；
（四）网络主播应当引导用户文明互动、理性表达、合理消费，不在自媒体上进行低俗媚俗庸俗表演；
（五）其他维护网络空间秩序的行为规范。
-/

/- 第三项生成式人工智能权益保护。禁止使用生成式人工智能侵害该项列举的他人权益。 -/
def prohibitedGenerativeAIUse (usesGenerativeAI infringesListedRight : Bool) : Bool :=
  usesGenerativeAI && infringesListedRight

theorem generativeAIInfringementIsProhibited (infringesListedRight : Bool) :
    prohibitedGenerativeAIUse true infringesListedRight = true ↔ infringesListedRight = true := by
  cases infringesListedRight <;> decide

example : prohibitedGenerativeAIUse true true = true := rfl
example : prohibitedGenerativeAIUse true false = false := rfl

/- 原文
第十八条　公民应当注重家庭、家教、家风，倡导下列行为：
（一）尊敬长辈，经常关心、看望、照料老人；
（二）夫妻和睦，相互尊重，勤俭持家；
（三）关爱未成年人身心健康，从小培养文明行为习惯；
（四）家庭成员忠诚友善、互敬互爱、相互扶助，自觉履行抚养、赡养和扶养义务，不得实施家庭暴力；
（五）其他维护家庭和谐的行为。
-/

/- 第一项关爱长辈。将经常关心、看望、照料老人作为倡导行为。 -/
def encouragedRegularElderCare (regularConcern regularVisits regularCare : Bool) : Bool :=
  regularConcern && regularVisits && regularCare

theorem elderCareIncludesRegularVisits (regularConcern regularVisits regularCare : Bool) :
    encouragedRegularElderCare regularConcern regularVisits regularCare = true → regularVisits = true := by
  simp [encouragedRegularElderCare, Bool.and_eq_true]
  intro _ visits _
  exact visits

example : encouragedRegularElderCare true true true = true := rfl
example : encouragedRegularElderCare true false true = false := rfl

end LocalLaw.«甘肃省».«平凉市».«平凉市文明行为促进条例»
