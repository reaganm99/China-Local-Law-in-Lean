import Std

/- 《酒泉市文明行为促进条例》
酒泉市人民代表大会常务委员会 · 索引公布日 2024-08-12，施行日 2024-10-01
https://flk.npc.gov.cn/detail?id=ff80818191d44a320191d47a8c380293
-/

namespace LocalLaw.«甘肃省».«酒泉市».«酒泉市文明行为促进条例»

/- 原文
第四条　文明行为促进工作坚持党委统一领导、政府组织推进、部门各负其责、全社会共同参与原则，形成共建、共治、共享的长效机制。
-/

/- 文明行为促进工作原则。工作坚持党委统一领导、政府组织推进、部门各负其责、全社会共同参与。 -/
def departmentResponsibilitiesRequiredRule (party government departments publicParticipation : Bool) : Bool :=
  party && government && departments && publicParticipation

theorem departmentResponsibilitiesRequired : departmentResponsibilitiesRequiredRule true true false true = false := by decide

example : departmentResponsibilitiesRequiredRule true true true true = true := by decide
example : departmentResponsibilitiesRequiredRule true true true false = false := by decide

/- 原文
第九条　公民应当爱护公共环境卫生，自觉遵守下列规范：
（一）维护公共场所干净整洁，不随地吐痰、吐口香糖、便溺，不乱扔果皮、纸屑、烟蒂、包装物等废弃物，文明如厕；
（二）分类投放垃圾，不乱倒垃圾、污水；
（三）不在禁止的区域内露天烧烤；
（四）开展户外活动，自觉清理废弃物，不污染破坏环境；
（五）维护公共设施整洁，不随意涂写、刻画、粘贴、喷涂；
（六）爱护花草树木和绿化设施，不采摘花果、攀折树木、损坏绿地；
（七）不在禁止区域、禁止时段燃放烟花爆竹；
（八）文明绿色祭祀，不随意抛洒、焚烧丧葬祭奠物品；
（九）在公共场所咳嗽、打喷嚏时遮掩口鼻，呼吸道传染性疾病患者外出时佩戴口罩；
（十）法律、法规的其他规定。
国家机关、社会团体、企业事业单位及个体经营者对其所辖区域内的环境卫生负责。
-/

/- 垃圾投放和倾倒规范。应分类投放垃圾，不乱倒垃圾或污水。 -/
def sortedWasteDoesNotPermitDumpingRule (sorted dumpedWaste dumpedWastewater : Bool) : Bool :=
  sorted && !dumpedWaste && !dumpedWastewater

theorem sortedWasteDoesNotPermitDumping : sortedWasteDoesNotPermitDumpingRule true false true = false := by decide

example : sortedWasteDoesNotPermitDumpingRule true false false = true := by decide
example : sortedWasteDoesNotPermitDumpingRule true true false = false := by decide

/- 原文
第十条　公民应当文明出行，自觉遵守下列规范：
（一）应当走人行道，按照交通信号指示通行，不随意横穿道路、跨越道路隔离设施，遇机动车礼让时在保证安全的前提下快速通过；
（二）乘坐公共交通工具时有序上下，主动为老、幼、病、残、孕乘客让座，不强行占座；
（三）驾驶非机动车按照交通信号指示通行，在非机动车道内或者靠车行道的右侧行驶，不在人行道行驶，不逆向行驶、横穿马路或者追逐竞驶；
（四）驾驶机动车和非机动车礼让行人，规范使用灯光和喇叭，低速通过扬尘和积水路段，不向车外抛洒物品，不得有妨碍安全驾驶的行为；
（五）驾驶机动车和非机动车主动避让执行紧急任务的消防车、救护车、工程救险车、警车等应急车辆，禁止违法占用应急车道；
（六）公交车、出租车、网约车等要规范服务、文明待客，保持车辆干净整洁；不抢客、不拒载，有序停靠和上下乘客；
（七）车辆停放规范有序、服从管理，不占用人行道、盲道、消防通道等；
（八）不损坏、抛弃和私自占用共享单车等交通工具；
（九）法律、法规的其他规定。
-/

/- 公共交通文明乘车。乘坐公共交通有序上下，向所列应让座乘客主动让座，不强行占座。 -/
def offerSeatWhenRequiredRule (orderly priorityPassenger offered forcedOccupation : Bool) : Bool :=
  orderly && (!priorityPassenger || offered) && !forcedOccupation

theorem offerSeatWhenRequired : offerSeatWhenRequiredRule true true false false = false := by decide

example : offerSeatWhenRequiredRule true false false false = true := by decide
example : offerSeatWhenRequiredRule true true true true = false := by decide

/- 原文
第十八条　公民应当文明饲养宠物，自觉遵守下列规范：
（一）不在公共楼道、楼顶、绿地、地下室等公共区域饲养宠物；
（二）携犬出户时用束犬链牵领，戴防咬罩，主动避让他人，不进入禁犬区域；
（三）做好宠物疫苗接种、疫病防治等工作；
（四）及时清理宠物在公共区域排泄的粪便；
（五）不遗弃、虐待宠物，依法科学收容处置弃养和流浪宠物，不随意丢弃宠物尸体；
（六）法律、法规的其他规定。
-/

/- 公共区域宠物排泄物清理。应及时清理宠物在公共区域排泄的粪便。 -/
def publicPetWasteCleanupRequiredRule (publicArea petDefecated promptlyCleaned : Bool) : Bool :=
  publicArea && petDefecated && !promptlyCleaned

theorem publicPetWasteCleanupRequired : publicPetWasteCleanupRequiredRule true true false = true := by decide

example : publicPetWasteCleanupRequiredRule true true false = true := by decide
example : publicPetWasteCleanupRequiredRule true true true = false := by decide

/- 原文
第二十一条　倡导鼓励下列社会互助行为：
（一）关爱特殊群体，积极参与扶弱、济困、助学、助残、救孤等慈善公益活动；
（二）鼓励个人依法无偿献血、自愿捐献造血干细胞、人体组织和器官。
-/

/- 社会互助倡导。倡导关爱特殊群体，积极参与扶弱、济困、助学、助残、救孤等慈善公益活动。 -/
def educationAidEncouragedRule (helpWeak povertyAid educationAid disabilityAid orphanAid : Bool) : Bool :=
  helpWeak || povertyAid || educationAid || disabilityAid || orphanAid

theorem educationAidEncouraged : educationAidEncouragedRule false false true false false = true := by decide

example : educationAidEncouragedRule false true false false false = true := by decide
example : educationAidEncouragedRule false false false false false = false := by decide

/- 原文
第三十条　违反本条例规定，依法应当给予行政处罚的，由相关行政执法部门依照有关法律、法规的规定，予以处罚。
-/

/- 行政执法处罚依据。违反条例且依法应给予行政处罚时，由相关行政执法部门依据有关法律法规处罚。 -/
def administrativePenaltyTriggerRule (violation administrativePenaltyRequired : Bool) : Bool :=
  violation && administrativePenaltyRequired

theorem administrativePenaltyTrigger : administrativePenaltyTriggerRule true false = false := by decide

example : administrativePenaltyTriggerRule true true = true := by decide
example : administrativePenaltyTriggerRule false true = false := by decide

end LocalLaw.«甘肃省».«酒泉市».«酒泉市文明行为促进条例»
