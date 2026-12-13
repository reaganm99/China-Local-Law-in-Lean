import Std

/- 《潮州市文明行为促进条例》
潮州市人民代表大会常务委员会 · 索引公布日 2022-12-16，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff808181844232f7018556536beb2d7b
-/

namespace LocalLaw.«广东省».«潮州市».«潮州市文明行为促进条例»

/- 原文
第十条　在遵循公共场所文明礼仪方面，自觉遵守下列规定：
（一）在公共场所着装整洁得体，言行举止文明有礼；
（二）等候服务依次排队，遵守公共场所设置的文明引导标识；
（三）爱护公共设施，不得侵占、损毁或者以不恰当方式使用公共设施；
（四）在公共场所不得大声喧哗，控制手机及其他电子产品外放音量，避免干扰他人；开展歌舞、健身、宣传等活动，应合理选择场地、时间，遵守噪声管理有关规定；
（五）参加展览会、博览会、图书馆阅览等公众活动和文艺观演、体育观赛等，应当遵守活动现场秩序，服从文明引导；成年人应当教育、引导随行未成年人遵循文明礼仪；
（六）遇突发事件应当服从现场指挥，配合应急处理，不盲目聚集围观；
（七）其他公共场所文明行为规范。
-/

/- 第二项等候服务。等候服务需依次排队并遵守文明引导标识。 -/
def queueFollowsSignsCheck (queues followsSigns : Bool) : Bool :=
  queues && followsSigns

theorem QueueFollowsSigns (queues followsSigns : Bool) (h : queueFollowsSignsCheck queues followsSigns = true) : followsSigns = true := by
  simp [queueFollowsSignsCheck] at h
  exact h.2

example : queueFollowsSignsCheck true true = true := rfl
example : queueFollowsSignsCheck true false = false := rfl

/- 原文
第十一条　在维护公共卫生方面，自觉遵守下列规定：
（一）维护公共场所干净、整洁；
（二）依法依规分类投放垃圾和排污；
（三）不在禁止吸烟的场所、区域和公共交通工具内吸烟；
（四）在公共场所咳嗽、打喷嚏时遮掩口鼻，呼吸道传染性疾病患者外出时佩戴口罩；
（五）不随地吐痰、便溺、乱扔烟头和其他废弃物；
（六）不在禁止露天焚烧的区域焚烧秸杆、落叶、杂草等产生烟尘污染的物质；
（七）不在城市建成区内违规饲养家禽家畜；
（八）不在交通护栏、电力设施等公共设施上晾晒衣物；
（九）临街商铺坐店经营，保持门前市容和环境卫生整洁、责任区内的设施、设备和绿地整洁；
（十）不占用公共空间、占道经营、乱摆乱卖、乱贴乱挂；
（十一）摊档不得违规排放废气、污水，污染路面；
（十二）洗车场所不占用步行道，不违规排放污水，妨碍通行；
（十三）农贸市场要及时进行清扫保洁，避免出现积水、异味、暴露性垃圾；
（十四）其他公共卫生文明行为规范。
-/

/- 第三项禁烟。吸烟地点为禁烟场所、禁烟区域或公共交通工具之一时，触发本项禁止。 -/
def transitSmokingProhibitedCheck (smokes venue zone transit : Bool) : Bool :=
  smokes && (venue || zone || transit)

theorem TransitSmokingProhibited (smokes venue zone transit : Bool) (h : transitSmokingProhibitedCheck smokes venue zone transit = true) : smokes = true := by
  simp [transitSmokingProhibitedCheck] at h
  exact h.1

example : transitSmokingProhibitedCheck true false false true = true := rfl
example : transitSmokingProhibitedCheck true false false false = false := rfl

/- 原文
第十二条　在维护交通安全与秩序、文明出行方面，自觉遵守下列规定：
（一）按照交通信号灯、交通标志、交通标线和交通警察的指挥通行；
（二）驾驶机动车通过没有交通信号的交叉路口、行经人行横道和积水路段时，减速慢行，遵守让行有关规定；
（三）驾驶机动车按规定鸣喇叭、使用灯光，遇到停车排队等候或者缓慢行驶时依次交替通行；
（四）驾驶机动车遇到正在执行紧急任务的警车、消防车、救护车、工程救险车应当主动让行，非紧急情况不得占用应急车道；
（五）驾驶非机动车在非机动车道内或者道路两侧行驶，不逆行，不乱穿马路；
（六）驾驶、乘坐机动车按规定使用安全带，驾驶、乘坐摩托车、电动自行车按规定佩戴安全头盔；
（七）车辆不得乱停乱放，不得以设置地锁、地桩等障碍物的方式占用停车位、盲道、消防车通道等，妨碍其他车辆和行人通行；
（八）出租车驾驶员按照规定使用计价器，不拒载，不途中甩客，不故意绕道行驶；
（九）警车、消防车、救护车、工程救险车非执行紧急任务时，不使用警报器、标志灯具，不享有道路优先通行权；
（十）乘坐公共交通工具应有序候车，主动为老、弱、病、孕、幼、残等需要帮助的乘客让座，不妨碍安全驾驶；
（十一）驾驶机动车不随意变更车道，不疲劳驾驶，不向道路上抛撒物品，不拨打接听手持电话；
（十二）共享出行工具运营企业及时清理违规停放、存在安全隐患和不能使用的车辆；
（十三）行人不得在人行横道、过街设施坐卧、停留或者嬉闹，不得跨越或者倚坐道路隔离设施，不得在机动车道兜售、发放物品；
（十四）其他交通文明行为规范。
-/

/- 第八项出租车服务。出租车驾驶员应按规定计价，且不拒载、不甩客、不故意绕道。 -/
def taxiAvoidsDeliberateDetoursCheck (usesMeter accepts continuesRide avoidsDetours : Bool) : Bool :=
  usesMeter && accepts && continuesRide && avoidsDetours

theorem TaxiAvoidsDeliberateDetours (usesMeter accepts continuesRide avoidsDetours : Bool) (h : taxiAvoidsDeliberateDetoursCheck usesMeter accepts continuesRide avoidsDetours = true) : avoidsDetours = true := by
  simp [taxiAvoidsDeliberateDetoursCheck] at h
  exact h.2

example : taxiAvoidsDeliberateDetoursCheck true true true true = true := rfl
example : taxiAvoidsDeliberateDetoursCheck true true true false = false := rfl

/- 原文
第十三条　在维护城乡社区公共文明方面，自觉遵守下列规定：
（一）遵守村规民约、居民公约、社区管理规约，配合社区工作者、物业服务企业依法依规开展服务和管理工作；
（二）邻里之间和睦相处，依法、友善处理矛盾纠纷；
（三）不从建筑物、构筑物内向外抛掷物品；
（四）不违法违规搭建建筑物、构筑物；
（五）遵守电动车消防安全管理有关规定，将电动车停放在安全地点，确保充电安全，不在建筑物内的共用通道、电梯间、楼梯间、安全出口处等公共区域停放电动自行车、电动摩托车和电动三轮车或者为其充电；
（六）进行装修装饰作业，应当自觉遵守作业、作息时间和噪声管理等有关规定；
（七）爱护社区公共绿地和设施，不占用公共绿地，不损坏公共设施；
（八）文明开展民俗活动；
（九）其他社区文明行为规范。
-/

/- 第五项共用区域。在建筑物公共区域停放所列电动车或为其充电均属于本项禁止。 -/
def sharedAreaVehicleActivityRequiredCheck (sharedArea coveredVehicle parking charging : Bool) : Bool :=
  sharedArea && coveredVehicle && (parking || charging)

theorem SharedAreaVehicleActivityRequired (sharedArea coveredVehicle parking charging : Bool) (h : sharedAreaVehicleActivityRequiredCheck sharedArea coveredVehicle parking charging = true) : parking = true ∨ charging = true := by
  simp [sharedAreaVehicleActivityRequiredCheck] at h
  exact h.2

example : sharedAreaVehicleActivityRequiredCheck true true false true = true := rfl
example : sharedAreaVehicleActivityRequiredCheck true true false false = false := rfl

end LocalLaw.«广东省».«潮州市».«潮州市文明行为促进条例»
