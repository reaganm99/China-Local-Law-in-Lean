import Std

/- 《武威市文明行为促进条例》
武威市人民代表大会常务委员会 · 索引公布日 2026-08-05，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06699da4d294a
-/

namespace LocalLaw.«甘肃省».«武威市».«武威市文明行为促进条例»

/- 原文
第八条　公民应当维护公共秩序，遵守下列行为规范：
（一）着装得体，举止文明，不大声喧哗，不使用粗言秽语；
（二）等候服务、乘坐公共交通工具等依次排队，保持“一米线”距离，上下楼梯靠右通行，乘坐电梯先下后上，有序礼让，主动为需要帮助的人提供方便；
（三）遵守医疗秩序，文明就医，医患相互尊重；
（四）爱护并合理使用公共设施，不侵占、损毁或者以不恰当方式使用公共设施；
（五）观看电影、演出、比赛、展览或者参加群众性活动应当遵守秩序，服从管理，保持现场整洁；
（六）尊重宗教信仰，遵守公序良俗，传承优秀文化传统，爱护文物古迹和风景名胜；
（七）在公共场所和公共交通工具内控制手机及其他电子设备音量，开展娱乐、健身、商业宣传等活动时，合理使用场地和设施设备，避免影响他人；
（八）其他维护公共场所秩序的行为。
-/

/- 等候服务和乘坐公共交通的排队规范。等候服务或乘坐公共交通时应当依次排队并保持一米线距离。 -/
def art8Requirements (queuesInOrder keepsOneMeterDistance : Bool) : Bool :=
  queuesInOrder && keepsOneMeterDistance

theorem spacingAloneDoesNotSatisfyQueueOrder (keepsOneMeterDistance : Bool) :
    art8Requirements false keepsOneMeterDistance = false := by
  simp [art8Requirements]

example : art8Requirements true true = true := by decide
example : art8Requirements false true = false := by decide

/- 原文
第九条　公民应当维护公共环境卫生，遵守下列行为规范：
（一）不随地吐痰、便溺，文明如厕，保持公共厕所环境卫生整洁；
（二）不乱扔纸屑、烟蒂、口香糖、包装袋、口罩等废弃物；
（三）不乱张贴、乱涂写、乱刻画，不随意散发广告宣传单；
（四）按照规定分类投放生活垃圾，不乱倾倒垃圾、污水及其他污秽物；
（五）不在禁烟场所吸烟，在非禁烟场所吸烟时合理避开他人；
（六）在公共场所咳嗽、打喷嚏时遮掩口鼻，患有呼吸道传染性疾病时佩戴口罩；
（七）其他维护公共环境卫生的行为。
-/

/- 生活垃圾分类投放。生活垃圾投放应当按规定分类。 -/
def art9ObligationMet (disposingDomesticWaste sortedAsRequired : Bool) : Bool :=
  !disposingDomesticWaste || sortedAsRequired

theorem domesticWasteDisposalRequiresSorting :
    art9ObligationMet true false = false := by decide

example : art9ObligationMet true true = true := by decide
example : art9ObligationMet false false = true := by decide

/- 原文
第十二条　公民应当维护生态环境文明，遵守下列行为规范：
（一）不得在饮用水水源和备用饮用水水源保护区从事可能污染水体的活动；
（二）不侵占公共绿地，不践踏草坪，不攀折花木；
（三）不得在禁止的区域和规定的时段露天焚烧秸秆荒草、枯枝落叶等产生烟尘污染的物质；
（四）不得在禁止的时段和区域燃放烟花爆竹；
（五）其他维护生态环境文明的行为。
-/

/- 公共绿地和花木保护。公民不侵占公共绿地、不践踏草坪、不攀折花木。 -/
def greenSpaceRuleMet (occupiesPublicGreen tramplesLawn breaksPlants : Bool) : Bool :=
  !(occupiesPublicGreen || tramplesLawn || breaksPlants)

theorem occupationViolatesGreenSpaceRule (tramplesLawn breaksPlants : Bool) :
    greenSpaceRuleMet true tramplesLawn breaksPlants = false := by
  simp [greenSpaceRuleMet]

example : greenSpaceRuleMet false false false = true := by decide
example : greenSpaceRuleMet false true false = false := by decide

/- 原文
第十八条　市、县（区）人民政府及有关部门应当加强下列城市基础设施的规划、建设和管理，为践行文明行为提供保障：
（一）图书馆、文化馆（站）、博物馆、美术馆、纪念馆、科技馆、体育场（馆）、城市书报刊亭、公共阅报栏（屏）等公共文化设施；
（二）道路、桥梁、公交站（牌）、交通信号灯和标志标线、交通监控系统等交通管理设施；
（三）人行横道、过街天桥、地下通道、道路交通护栏、隔离墩、绿化照明、停车泊位、公共充电桩、消防栓、路边座椅等市政设施；
（四）公共卫生间、生活垃圾分类投放收集清运点、污水处理站等环卫设施和环卫工人临时休息场所；
（五）盲道、轮椅通道、扶手、缘石坡道、电梯等无障碍设施；
（六）行政区划、自然地理、居住小区、应急避难场所、街道、楼宇、门牌和文明行为引导提示牌等标识标志设施；
（七）社会主义核心价值观主题景观、宣传牌、信息发布栏等公益广告设施；
（八）公园、广场、社区、居民区等场所休闲健身文化娱乐设施；
（九）其他与文明行为促进工作相关的基础设施。
-/

/- 无障碍设施规划建设和管理。市、县（区）人民政府及有关部门应加强无障碍设施的规划、建设和管理。 -/
def art18Requirements (planningStrengthened constructionStrengthened managementStrengthened : Bool) : Bool :=
  planningStrengthened && constructionStrengthened && managementStrengthened

theorem constructionAndManagementStillRequirePlanning (constructionStrengthened managementStrengthened : Bool) :
    art18Requirements false constructionStrengthened managementStrengthened = false := by
  simp [art18Requirements]

example : art18Requirements true true true = true := by decide
example : art18Requirements false true true = false := by decide

/- 原文
第二十五条　建立健全道德模范、身边好人、新时代好少年、优秀志愿者等先进典型的推荐评选、表彰奖励、学习宣传、帮扶礼遇等机制，树立鲜明的时代价值取向，激励公民见贤思齐、崇德向善。
-/

/- 先进典型机制。建立健全先进典型的推荐评选、表彰奖励、学习宣传与帮扶礼遇四方面机制。 -/
def art25Requirements (recommendationAndSelection recognitionAndRewards learningAndPublicity supportAndCourtesy : Bool) : Bool :=
  recommendationAndSelection && recognitionAndRewards && learningAndPublicity && supportAndCourtesy

theorem honorsAloneDoNotCompleteSelectionMechanism (recognitionAndRewards learningAndPublicity supportAndCourtesy : Bool) :
    art25Requirements false recognitionAndRewards learningAndPublicity supportAndCourtesy = false := by
  simp [art25Requirements]

example : art25Requirements true true true true = true := by decide
example : art25Requirements false true true true = false := by decide

end LocalLaw.«甘肃省».«武威市».«武威市文明行为促进条例»
