import Std

/- 《阳江市文明行为促进条例》
阳江市人民代表大会常务委员会 · 索引公布日 2023-02-24，施行日 2023-05-01
https://flk.npc.gov.cn/detail?id=ff808181869cda400186df4d51457c2e
-/

namespace LocalLaw.«广东省».«阳江市».«阳江市文明行为促进条例»

/- 原文
第十一条　在维护公共场所安全与秩序方面，自觉遵守下列行为规范：
（一）衣着得体，礼貌待人，文明用语，不得大声喧哗，控制手机、电脑等电子产品的外放音量，避免干扰他人；
（二）遵守公共秩序，服从公共场所经营管理单位及相关行政主管部门的引导与安排，等候服务依次排队，礼让老、弱、病、残、孕和抱婴者；
（三）开展歌舞、健身、集会、网络直播等活动时，应当遵守环境噪音管理规定，合理选择场地、时间，控制音量；
（四）爱护公共设施，不得侵占、损坏或者以不恰当方式使用公共设施，保持人行道、盲道、消防通道、无障碍坡道和其他公共通道畅通无阻；
（五）操控无人机等智能设备设施应当遵守相关规定，不得危害公共安全，不得损害他人的人身、财产等合法权益；
（六）不得从建筑物、构筑物、车辆等向外抛掷物品；
（七）友善对待他人，为他人提供力所能及的帮助，为不懂使用电子设备配合公共场所管理的老人等提供协助；
（八）其他公共场所文明行为规范。
-/

/- 第三项群体活动噪声管理。公共场所相关活动要遵守噪声规定、合理选址择时、控制音量。 -/
def publicActivityComplies (noiseRules venue time volume : Bool) : Bool :=
  noiseRules && venue && time && volume

theorem activity_noise_rules (rules : Bool) :
    publicActivityComplies rules true true true = rules := by cases rules <;> decide

example : publicActivityComplies true true true true = true := by decide
example : publicActivityComplies true true false true = false := by decide

/- 原文
第十二条　在维护公共环境卫生方面，自觉遵守下列行为规范：
（一）爱护市容环境，维护公共场所干净整洁，不得乱张贴、涂写、刻画、喷涂及挂置宣传物品；
（二）不乱丢纸屑、果皮、烟头等废弃物，不随地吐痰、便溺；
（三）不得在禁止吸烟的场所（区域）吸烟，在非禁止吸烟场所（区域）吸烟时注意避开他人；
（四）在公共场所咳嗽、打喷嚏时遮掩口鼻；患有或者疑似患有呼吸道传染性疾病，应当采取佩戴口罩等措施防止传染他人；
（五）患有传染性疾病时，应当采取必要有效措施防止疾病传播，尽快就医，自觉遵守有关公共卫生防疫的规定，接受有关部门和机构的监督管理；
（六）不得在城市市区内使用未经无害化处理的粪便肥料；
（七）不得在城市市区内违规饲养家禽家畜；
（八）维护公共厕所清洁卫生，不得占用无障碍卫生间、母婴室；
（九）餐饮服务单位不乱排厨余污水，确保雨污分流；
（十）其他公共卫生文明行为规范。
-/

/- 第三项吸烟行为规范。禁烟区域不能吸烟，其他区域吸烟须注意避开他人。 -/
def smokingConductComplies (smoking banned avoidsOthers : Bool) : Bool :=
  !smoking || (!banned && avoidsOthers)

theorem smoking_ban_controls (avoidsOthers : Bool) :
    smokingConductComplies true true avoidsOthers = false := by cases avoidsOthers <;> decide

example : smokingConductComplies true false true = true := by decide
example : smokingConductComplies true false false = false := by decide

/- 原文
第十六条　在维护医疗秩序方面，自觉遵守下列行为规范：
（一）遵守医疗机构有关诊疗、检查的规定，听从工作人员指引，保持诊疗场所整洁和安静，不随意丢弃医疗废弃物；
（二）通过合法途径处理医疗纠纷，不得在诊疗场所聚众滋事，不得侮辱、谩骂、威胁医务人员，不得危害医务人员人身安全；
（三）医疗机构应当优化服务流程，对危重急诊患者遵循"先救治，后收费"的原则实施救治，不得拒绝、推诿或者拖延；
（四）医务人员应当遵守行业规范，恪守医德，保障患者的知情权、同意权和隐私权，维护患者合法权益；
（五）其他医疗文明行为规范。
-/

/- 第二项医疗纠纷处理途径。处理医疗纠纷应通过合法途径，且不得在诊疗场所聚众滋事。 -/
def disputeConductComplies (lawfulChannel disturbanceAtFacility : Bool) : Bool :=
  lawfulChannel && !disturbanceAtFacility

theorem lawful_dispute_channel_insufficient :
    disputeConductComplies true true = false := by decide

example : disputeConductComplies true false = true := by decide
example : disputeConductComplies false false = false := by decide

end LocalLaw.«广东省».«阳江市».«阳江市文明行为促进条例»


/- 《阳江市文明行为促进条例》
阳江市人民代表大会常务委员会 · 索引公布日 2023-02-24，施行日 2023-05-01
https://flk.npc.gov.cn/detail?id=ff808181869cda400186df4d51457c2e
-/

namespace LocalLaw.«广东省».«阳江市».«阳江市文明行为促进条例».Extra24

/- 原文
第二十四条　在文明用餐方面，倡导下列文明行为：
（一）爱惜粮食，节约用餐，践行"光盘行动"，剩食打包；
（二）推行分餐制，使用公筷公勺；
（三）不过度饮酒，不强行劝酒，不强迫他人饮酒；
（四）其他文明用餐行为。
-/

/- 文明用餐倡导的四类行为。倡导爱惜粮食、节约用餐、光盘行动、剩食打包、分餐、使用公筷公勺、节制饮酒、不强行劝酒、不强迫他人饮酒，以及其他文明用餐行为 -/
inductive DiningPractice where
  | valueFood | dineEconomically | clearPlate | packLeftovers
  | serveSeparately | useServingChopsticks | useServingSpoons
  | avoidExcessiveDrinking | refrainFromForcefulUrging | refrainFromCoercion
  | other (civilized : Bool)

def encouragesDiningPractice (duringDining : Bool) : DiningPractice → Bool
  | .valueFood | .dineEconomically | .clearPlate | .packLeftovers
  | .serveSeparately | .useServingChopsticks | .useServingSpoons
  | .avoidExcessiveDrinking | .refrainFromForcefulUrging | .refrainFromCoercion =>
      duringDining
  | .other civilized => duringDining && civilized

theorem packingLeftoversEncouraged :
    encouragesDiningPractice true .packLeftovers = true := by decide

example : encouragesDiningPractice true .useServingSpoons = true := by decide
example : encouragesDiningPractice true (.other false) = false := by decide
example : encouragesDiningPractice false .packLeftovers = false := by decide

end LocalLaw.«广东省».«阳江市».«阳江市文明行为促进条例».Extra24
