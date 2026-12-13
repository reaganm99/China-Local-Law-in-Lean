import Std

/- 《延安市文明行为促进条例》
延安市人民代表大会常务委员会 · 索引公布日 2026-08-01，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd67133c34c03
-/

namespace LocalLaw.«陕西省».«延安市».«延安市文明行为促进条例»

/- 原文
第九条　在维护公共环境卫生方面，自觉遵守下列行为规范：
（一）爱护公共环境卫生，保持干净、整洁；
（二）减少垃圾生成，依法依规分类投放垃圾；
（三）文明如厕，保持公共厕所卫生；
（四）遵守控烟规定，在非禁止吸烟场所或者区域吸烟时合理避开他人；
（五）在公共场所咳嗽、打喷嚏时遮掩口鼻，呼吸道传染性疾病患者外出时佩戴口罩，保持社交距离；
（六）其他行为规范。
-/

/- 公共环境卫生中的垃圾投放。垃圾投放须依法依规分类。 -/
def wasteSortingRequirementRule (discards : Bool) (sorted : Bool) : Bool :=
  !discards || sorted

theorem wasteSortingRequirement : wasteSortingRequirementRule true true = true := by decide

example : wasteSortingRequirementRule false false = true := by decide
example : wasteSortingRequirementRule true false = false := by decide

/- 原文
第十五条　在维护医院文明方面，自觉遵守下列行为规范：
（一）遵守医疗机构有关就诊、治疗、检查的规定，文明候诊、有序排队，配合开展诊疗活动，保持诊疗场所的整洁和安静；
（二）患有传染病或者与传染病患者有密切接触的，依法配合相关检验检疫、隔离治疗、健康管理等措施，如实提供有关情况；
（三）尊重和理解医务人员，通过合法途径处理医疗纠纷，不得侮辱、威胁、恐吓、故意伤害医务人员或者非法限制医务人员人身自由，不得在医疗场所聚众滋事、扰乱医疗秩序；
（四）医务人员应当恪守职业道德规范，尊重、关心、爱护患者，依法保护患者隐私和个人信息；
（五）其他行为规范。
-/

/- 维护医院文明中的纠纷处理。处理医疗纠纷须通过合法途径。 -/
def lawfulDisputeHandlingRule (handlingDispute : Bool) (lawfulChannel : Bool) : Bool :=
  !handlingDispute || lawfulChannel

theorem lawfulDisputeHandling : lawfulDisputeHandlingRule true true = true := by decide

example : lawfulDisputeHandlingRule false false = true := by decide
example : lawfulDisputeHandlingRule true false = false := by decide

/- 原文
第十七条　在维护网络文明方面，自觉遵守下列行为规范：
（一）维护安全、健康的网络环境；
（二）文明上网，理性表达，尊重他人权利；
（三）抵制互联网违法和不良信息，不得编造、发布、传播虚假、低俗污秽和损害他人合法权益的信息，拒绝网络暴力；
（四）培养和提高公民的网络素养，增强公民科学、文明、安全、合理使用网络的意识和能力；
（五）其他行为规范。
-/

/- 网络文明中的信息传播。禁止编造、发布或传播该款列举的信息。 -/
def coveredOnlineInformationRule (coveredInformation : Bool) (fabricates : Bool) (publishes : Bool) (spreads : Bool) : Bool :=
  coveredInformation && (fabricates || publishes || spreads)

theorem coveredOnlineInformation : coveredOnlineInformationRule true false false true = true := by decide

example : coveredOnlineInformationRule true true false false = true := by decide
example : coveredOnlineInformationRule false false true true = false := by decide

/- 原文
第十八条　在文明饲养宠物方面，自觉遵守下列行为规范：
（一）管理好所养宠物，避免干扰他人正常生活；
（二）饲养宠物的种类应当符合规定，依法为所养宠物注射疫苗；
（三）携带犬只或者其他宠物外出，由成年人用牵引带牵领或者装入笼内，主动避让行人；
（四）不得虐待遗弃宠物；
（五）其他行为规范。
-/

/- 携带宠物外出。携带宠物外出须由成年人用牵引带牵领或者装入笼内，并主动避让行人。 -/
def petOutingRequirementRule (outing : Bool) (adultLeash : Bool) (caged : Bool) (yields : Bool) : Bool :=
  !outing || ((adultLeash || caged) && yields)

theorem petOutingRequirement : petOutingRequirementRule true true false true = true := by decide

example : petOutingRequirementRule true false true true = true := by decide
example : petOutingRequirementRule true false true false = false := by decide

/- 原文
第十九条　在移风易俗方面，自觉遵守和倡导下列行为规范：
（一）节俭办理婚丧喜庆事宜，不铺张浪费、不奢侈攀比，提倡不收礼金；
（二）厚养薄葬，提倡火葬，提倡网上祭扫、鲜花祭扫等文明祭扫方式；
（三）办理丧事活动时，不在道路、居民区和其他公共区域焚烧、抛撒丧葬祭奠物品，不燃放烟花爆竹；
（四）禁止低俗表演、闹婚、冥婚等陋俗；
（五）其他行为规范。
-/

/- 丧事中的公共区域祭奠物品处置。办理丧事时禁止在道路、居民区等公共区域焚烧或抛撒丧葬祭奠物品。 -/
def publicFuneralDispersalRule (funeral : Bool) (publicArea : Bool) (burns : Bool) (scatters : Bool) : Bool :=
  funeral && publicArea && (burns || scatters)

theorem publicFuneralDispersal : publicFuneralDispersalRule true true false true = true := by decide

example : publicFuneralDispersalRule true true true false = true := by decide
example : publicFuneralDispersalRule true false false true = false := by decide

/- 原文
第二十一条　在弘扬社会正气方面，鼓励和倡导下列行为规范：
（一）实施紧急现场救护、扶助等救助行为；
（二）参加扶老、助残、纾困、助学、赈灾、优抚和医疗救助、社会治理、公共服务等慈善公益、志愿服务；
（三）无偿献血和依法捐献造血干细胞、人体器官（组织）、遗体；
（四）参加红色教育、红色研学和红色旅游，讲好红色故事，传唱红色歌曲；
（五）向相关部门提供、捐献革命文史资料、革命文物；
（六）崇尚、学习、捍卫英雄烈士，宣传、弘扬英雄烈士事迹和精神；
（七）其他行为规范。
-/

/- 向相关部门提供或捐献革命文史资料和革命文物。倡导向相关部门提供、捐献革命文史资料或革命文物。 -/
def revolutionaryMaterialsContributionRule (relevantDepartment : Bool) (historicalMaterials : Bool) (culturalRelics : Bool) (provides : Bool) (donates : Bool) : Bool :=
  relevantDepartment && (historicalMaterials || culturalRelics) && (provides || donates)

theorem revolutionaryMaterialsContribution : revolutionaryMaterialsContributionRule true false true false true = true := by decide

example : revolutionaryMaterialsContributionRule true true false true false = true := by decide
example : revolutionaryMaterialsContributionRule false false true false true = false := by decide

/- 原文
第二十三条　在公共场所秩序方面，重点治理下列不文明行为：
（一）大声喧哗，争吵谩骂，酗酒滋事；
（二）踩踏、躺卧公共座椅，在公共交通工具内追逐、攀爬、霸占座位或者强迫他人让座，妨碍他人乘坐；
（三）侵占、损毁公共绿地和绿化设施；
（四）遇有突发事件时，不服从现场指挥，不配合应急处置措施。
-/

/- 公共绿地和绿化设施秩序。侵占、损毁公共绿地或绿化设施属于重点治理行为。 -/
def publicGreenSpaceMisconductRule (greenSpace : Bool) (greenFacility : Bool) (occupies : Bool) (damages : Bool) : Bool :=
  (greenSpace || greenFacility) && (occupies || damages)

theorem publicGreenSpaceMisconduct : publicGreenSpaceMisconductRule false true false true = true := by decide

example : publicGreenSpaceMisconductRule true false true false = true := by decide
example : publicGreenSpaceMisconductRule false false false true = false := by decide

/- 原文
第二十五条　在交通安全与秩序、文明出行方面，重点治理下列不文明行为：
（一）驾驶机动车时逆行、追逐竞驶、随意变道，经人行横道不礼让行人；
（二）驾驶机动车时以手持方式使用手机等电子设备妨碍安全驾驶；
（三）行人闯红灯、乱穿马路，翻越交通护栏、绿化隔离带；
（四）在车行道上乞讨、兜售物品、散发宣传品；
（五）机动车、非机动车不按照规定停放，占用、堵塞盲道、应急通道、消防通道等禁止停车区域和残障车位；
（六）在限行的区域、路段以及时间内行驶；
（七）公交车、出租车和网约车等公共交通工具驾驶员拒载、乱收费、中途甩客、故意绕道行驶，未经乘客同意招徕其他乘客同乘。
-/

/- 机动车经人行横道礼让。驾驶机动车经人行横道不礼让行人属于重点治理行为。 -/
def crosswalkPriorityMisconductRule (drivingMotorVehicle : Bool) (crossingCrosswalk : Bool) (yieldsToPedestrians : Bool) : Bool :=
  drivingMotorVehicle && crossingCrosswalk && !yieldsToPedestrians

theorem crosswalkPriorityMisconduct : crosswalkPriorityMisconductRule true true false = true := by decide

example : crosswalkPriorityMisconductRule true true false = true := by decide
example : crosswalkPriorityMisconductRule true true true = false := by decide

end LocalLaw.«陕西省».«延安市».«延安市文明行为促进条例»
