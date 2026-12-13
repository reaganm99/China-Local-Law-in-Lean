import Std

/- 《广元市文明行为促进条例》
广元市人民代表大会常务委员会 · 索引公布日 2026-07-30，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0427205ce606f
-/

namespace LocalLaw.«四川省».«广元市».«广元市文明行为促进条例»

/- 原文
第十二条　遵守下列公共场所文明行为规范：
（一）衣着整洁得体，言行举止文明；
（二）等候服务依次排队，有序礼让，乘坐电梯先下后上；
（三）开展娱乐、健身和商业营销推广活动，应当采取适当措施避免噪音影响他人正常生活、工作；
（四）不高声喧哗，使用电子设备控制音量，不影响他人；
（五）爱护公共设施设备，不损坏，不乱刻画；
（六）不攀摘花草树木，不践踏绿地；
（七）不违规摆摊设点、占道经营；
（八）观看文艺演出、体育比赛以及参加其他大型群众性活动，自觉遵守现场秩序管理规定；
（九）携犬只出户应当束链、佩戴嘴罩，主动避让行人，及时清除粪便，不携犬只（导盲犬及工作犬除外）进入室内公共场所、公共交通工具和其他禁止进入的区域；
（十）其他应当遵守的公共场所秩序。
-/

/- 公共场所等候服务与乘梯。等候服务依次排队、有序礼让；乘坐电梯先下后上 -/
def publicOrder (waiting queued courteous elevator exitFirst : Bool) : Bool := (!waiting || (queued && courteous)) && (!elevator || exitFirst)

theorem publicOrderConditions (waiting queued courteous elevator exitFirst : Bool) :
    publicOrder waiting queued courteous elevator exitFirst = ((!waiting || (queued && courteous)) && (!elevator || exitFirst)) := rfl

example : publicOrder true true true true true = true := by decide
example : publicOrder false false false true false = false := by decide

/- 原文
第十三条　遵守下列交通文明行为规范：
（一）通过路口或道路应当走人行横道或者过街天桥等，不闯红灯，不翻越道路隔离设施和护栏；
（二）驾驶机动车、非机动车在规定车道内行驶，礼让行人，主动避让警车、消防车、救护车和工程抢险车等执行紧急任务的车辆；
（三）驾驶机动车应当规范使用灯光和喇叭，低速通过积水路段，不违规变道加塞、逆向行驶；
（四）停放交通工具时，应当在划定的停车场地有序停放，不违规占用机动车道、人行道、消防通道、应急车道等道路交通设施；
（五）乘坐公共交通工具应当先下后上，不抢座、不霸座，主动为老、弱、病、残和携带婴幼儿的乘客让座，不向车外抛物、吐痰，不干扰安全驾驶；
（六）出租车、网约车驾驶员应当文明待客、规范服务，保持车辆干净整洁，不拒载、不甩客欺客；
（七）文明使用共享交通工具；
（八）其他应当遵守的交通文明行为规范。
-/

/- 交通工具停放。在划定场地有序停放且不违规占用道路交通设施 -/
def civilizedParking (designated orderly unlawfulOccupation : Bool) : Bool := designated && orderly && !unlawfulOccupation

theorem civilizedParkingConditions (designated orderly unlawfulOccupation : Bool) :
    civilizedParking designated orderly unlawfulOccupation = (designated && orderly && !unlawfulOccupation) := rfl

example : civilizedParking true true false = true := by decide
example : civilizedParking true true true = false := by decide

/- 原文
第十四条　遵守下列公共环境卫生文明行为规范：
（一）自觉维护公共场所干净整洁，不随地吐痰、便溺，不乱扔果皮、纸屑、烟头等废弃物；
（二）不随意排放、倾倒、泼洒污水；
（三）爱护公厕设施，保持公厕卫生，不占用残障人士等群体专用卫生设施；
（四）不在禁止吸烟的场所吸烟；
（五）公共场所咳嗽、打喷嚏时自觉遮掩口鼻，避让他人；
（六）履行传染病防治相关义务，如实提供有关情况，依法配合相关检验、隔离、治疗等措施；
（七）其他应当遵守的公共环境卫生文明行为规范。
-/

/- 禁烟场所的行为规范。不在禁止吸烟的场所吸烟 -/
def smokingCompliant (smokeFree smoking : Bool) : Bool := !smokeFree || !smoking

theorem smokingCompliantConditions (smokeFree smoking : Bool) :
    smokingCompliant smokeFree smoking = (!smokeFree || !smoking) := rfl

example : smokingCompliant true false = true := by decide
example : smokingCompliant true true = false := by decide

/- 原文
第十七条　遵守下列互联网文明行为规范：
（一）传播健康信息，维护网络安全，遵守网络秩序；
（二）文明互动，友好交流，理性表达；
（三）拒绝网络暴力，不造谣，不信谣，不传谣；
（四）保守国家秘密、工作秘密、商业秘密，不泄露他人信息和隐私；
（五）其他应当遵守的互联网文明行为规范。
-/

/- 互联网互动行为。文明互动、友好交流、理性表达 -/
def onlineInteraction (civil friendly rational : Bool) : Bool := civil && friendly && rational

theorem onlineInteractionConditions (civil friendly rational : Bool) :
    onlineInteraction civil friendly rational = (civil && friendly && rational) := rfl

example : onlineInteraction true true true = true := by decide
example : onlineInteraction true false true = false := by decide

/- 原文
第十九条　遵守下列社区文明行为规范：
（一）不堵塞、占用消防通道；
（二）不私拉乱接电线、插座、通信管线等，不在楼道、楼梯间泊车充电；
（三）装修装饰按照规定时间和规范要求作业，不私搭乱建，不损坏或者擅自变动房屋承重结构、主体结构；
（四）室内娱乐、健身等活动不影响干扰他人正常工作休息；
（五）其他应当遵守的社区文明行为规范。
-/

/- 社区室内活动。室内娱乐、健身等活动不得干扰他人正常工作休息 -/
def indoorCompliant (activity disruptsWork disruptsRest : Bool) : Bool := !activity || (!disruptsWork && !disruptsRest)

theorem indoorCompliantConditions (activity disruptsWork disruptsRest : Bool) :
    indoorCompliant activity disruptsWork disruptsRest = (!activity || (!disruptsWork && !disruptsRest)) := rfl

example : indoorCompliant true false false = true := by decide
example : indoorCompliant true false true = false := by decide

/- 原文
第二十条　遵守下列乡风文明行为规范：
（一）遵守村规民约，培育乡村文明新风尚；
（二）保持乡村环境整洁卫生，不随意堆放垃圾、土石、杂草等杂物；
（三）规范处理禽畜粪便，保持圈舍卫生；
（四）节俭文明操办婚事；
（五）树立厚养薄葬观念，文明殡葬，文明祭祀；
（六）不在法律法规禁止和县级以上人民政府划定的禁止区域内燃放烟花爆竹；
（七）其他应当遵守的乡风文明行为规范。
-/

/- 乡村环境整洁。保持乡村环境整洁卫生，不随意堆放杂物 -/
def ruralCleanliness (clean arbitraryDumping : Bool) : Bool := clean && !arbitraryDumping

theorem ruralCleanlinessConditions (clean arbitraryDumping : Bool) :
    ruralCleanliness clean arbitraryDumping = (clean && !arbitraryDumping) := rfl

example : ruralCleanliness true false = true := by decide
example : ruralCleanliness true true = false := by decide

/- 原文
第二十二条　遵守下列家庭文明行为规范：
（一）培育、传承和弘扬良好家风、家训；
（二）关爱老人，履行赡养义务；
（三）关心未成年人身心健康，培养文明行为习惯；
（四）家庭成员之间和睦相处、互相扶持，杜绝家庭暴力和性别、疾病方面的歧视，约束家庭成员不良行为；
（五）邻里之间友善相待，守望相助，相互尊重。
（六）其他应当遵守的家庭文明规范。
-/

/- 家庭文明中关爱老人事项。关爱老人并履行赡养义务 -/
def elderCare (care fulfillsSupport : Bool) : Bool := care && fulfillsSupport

theorem elderCareConditions (care fulfillsSupport : Bool) :
    elderCare care fulfillsSupport = (care && fulfillsSupport) := rfl

example : elderCare true true = true := by decide
example : elderCare true false = false := by decide

end LocalLaw.«四川省».«广元市».«广元市文明行为促进条例»
