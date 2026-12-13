import Std

/- 《天水市文明行为促进条例》
天水市人民代表大会常务委员会 · 索引公布日 2026-08-14，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06673dd421893
-/

namespace LocalLaw.«甘肃省».«天水市».«天水市文明行为促进条例»

/- 原文
第七条　公民应当维护公共秩序，自觉遵守下列规定：
（一）在公共场所举止文明，衣着得体，使用礼貌用语，不大声喧哗；
（二）开展娱乐、健身、商业宣传等活动，合理使用场地、音响器材，不影响他人工作和生活；
（三）不违规占道经营、擅自摆摊设点；
（四）观看文艺演出、体育比赛、各类展览等，服从现场管理，不影响他人和公共秩序；
（五）在爱国主义教育基地、英雄烈士纪念场所参观、瞻仰、纪念，遵守礼仪规范和祭扫制度；
（六）乘坐公共交通工具、电梯，依次排队，有序上下，主动为老、幼、病、残、孕乘客让座或者让行；
（七）文明就医，遵守医疗秩序，尊重和服从医护人员的指导和管理，通过合法途径处理医疗纠纷；
（八）文明旅游，遵守景区景点秩序，不得刻画、涂污、攀爬文物古迹、景区景观和旅游设施，不违反规定拍照、摄像、触摸文物；
（九）在公共场所咳嗽、打喷嚏遮掩口鼻，患有传染性呼吸道疾病佩戴口罩；
（十）遇突发性事件，服从现场指挥，配合应急处置，不盲目聚集、围观、起哄；
（十一）法律、法规的其他规定。
-/

/- 第六项公共交通工具和电梯排队。乘坐公共交通工具或电梯时应依次排队。 -/
def queueRequirementMet (applicable queued : Bool) : Bool :=
  !applicable || queued

theorem noQueueFailsWhenApplicable (q : Bool) :
    queueRequirementMet true q = q := by
  cases q <;> decide

example : queueRequirementMet true true = true := by decide
example : queueRequirementMet true false = false := by decide

/- 原文
第八条　公民应当维护公共利益，自觉遵守下列规定：
（一）不得从建筑物、构筑物中向外抛掷物品；
（二）不得毁坏文化体育、环境卫生、园林绿化、道路交通、公益广告、安全防护等公共设施；
（三）不得损毁公共场所花草树木；
（四）操控飞行器，不得危害公共安全和损害他人合法权益；
（五）文明上网，诚信用网，远离不良网站，不得编造、发布、传播虚假、迷信、淫秽、暴力等不良信息危害网络秩序和安全；
（六）法律、法规的其他规定。
-/

/- 第一项向外抛物。禁止从建筑物或构筑物向外抛掷物品。 -/
def outwardThrowProhibited (fromStructure thrownOutward : Bool) : Bool :=
  fromStructure && thrownOutward

theorem outwardThrowFromStructureProhibited (t : Bool) :
    outwardThrowProhibited true t = t := by
  cases t <;> decide

example : outwardThrowProhibited true true = true := by decide
example : outwardThrowProhibited false true = false := by decide

/- 原文
第九条　公民应当爱护公共环境卫生，自觉遵守下列规定：
（一）不随地吐痰、便溺；
（二）不在禁烟场所吸烟；
（三）按照规定分类投放生活垃圾，不乱丢果皮、果核、烟头、纸屑、口香糖、饮料罐、塑料袋、包装物等废弃物，不向河湖、水库、池塘、排水渠、排洪沟等丢弃、倾倒垃圾；
（四）不得随意在街道路面、雨水口倾倒泔水等餐厨垃圾；
（五）不得在当地人民政府禁止的时段和区域露天烧烤食品或者为露天烧烤食品提供场地；
（六）不在人口集中地区、机场周围、交通干线附近以及省级以上人民政府划定的其他区域和规定的时段露天焚烧秸秆、落叶等产生烟尘污染的物质；
（七）不得在市、县（区）人民政府禁止的时段和区域燃放烟花爆竹；
（八）不随意在建筑物、构筑物、地面等公共设施以及树木上涂写、刻画、喷涂、粘贴，或者未经批准张挂、张贴宣传品；
（九）饲养犬只的，依照《天水市养犬管理条例》规定执行；
（十）法律、法规的其他规定。
-/

/- 第八项张挂张贴宣传品。不得未经批准张挂或张贴宣传品。 -/
def postingProhibited (posted approved : Bool) : Bool :=
  posted && !approved

theorem postingWithoutApprovalProhibited (a : Bool) :
    postingProhibited true a = !a := by
  cases a <;> decide

example : postingProhibited true false = true := by decide
example : postingProhibited true true = false := by decide

/- 原文
第十条　公民应当维护交通安全和秩序，自觉遵守下列规定：
（一）驾驶机动车辆应当礼让行人，不以手持方式使用电话，不随意会车超车、变更车道、占用应急车道，不违规使用灯光和喇叭；
（二）驾驶非机动车辆，应当按照交通信号灯指示通行，不得在机动车道内行驶，不逆行或者乱穿马路；
（三）行人应当在人行道内行走，按照交通信号灯指示通行，通过路口或者横过道路应当走人行横道或者过街设施，不得乱穿马路，不得跨越、倚坐道路隔离设施；
（四）机动车、非机动车应当在停车场和规定的停车泊位有序停放，不占用人行道、盲道、消防通道、残疾人专用车位，不妨碍其他车辆和行人正常通行；
（五）公交车、出租车驾驶人员不得甩客、欺客或者无故拒载；
（六）驾驶人或者乘车人不得实施影响安全驾驶的行为，不向车外抛洒物品；
（七）不得在行车道上兜售物品、散发宣传品；
（八）不得在道路上堆放物品，不得在道路边设置广告牌等公路标志以外的其他标志；
（九）法律、法规的其他规定。
-/

/- 第五项公交车或出租车无故拒载。公交车或出租车驾驶人员不得无故拒载。 -/
def refusalProhibited (refused hasValidReason : Bool) : Bool :=
  refused && !hasValidReason

theorem refusalWithoutReasonProhibited (r : Bool) :
    refusalProhibited true r = !r := by
  cases r <;> decide

example : refusalProhibited true false = true := by decide
example : refusalProhibited true true = false := by decide

/- 原文
第十一条　公民应当维护社区管理秩序，自觉遵守下列规定：
（一）不违章搭建；
（二）合理使用共用区域，不在建筑物的阳台外、窗外、屋顶、平台、外走廊、楼道等空间堆放、吊挂影响他人生活、危害他人安全的物品，不得占用小区绿地、空地饲养家禽家畜、种植蔬果花卉等；
（三）不占用消防通道和他人车位，不擅自设置地桩、地锁或者其他障碍物阻碍机动车停放和通行；
（四）不在建筑的公共门厅、疏散走道、楼梯间、安全出口停放电动车或者为电动车充电，不使用载人电梯搭载电动车；
（五）在室内装修装饰作业，遵守有关规定，采取有效措施，避免干扰周围居民正常生活；
（六）法律、法规的其他规定。
-/

/- 第三项擅设障碍阻碍车辆。不得擅自设置障碍物阻碍机动车停放和通行。 -/
def obstructionProhibited (obstructsVehicles authorized : Bool) : Bool :=
  obstructsVehicles && !authorized

theorem unauthorizedVehicleObstructionProhibited (a : Bool) :
    obstructionProhibited true a = !a := by
  cases a <;> decide

example : obstructionProhibited true false = true := by decide
example : obstructionProhibited true true = false := by decide

end LocalLaw.«甘肃省».«天水市».«天水市文明行为促进条例»
