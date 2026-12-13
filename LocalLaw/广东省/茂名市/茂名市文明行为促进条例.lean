import Std

/- 《茂名市文明行为促进条例》
茂名市人民代表大会常务委员会 · 索引公布日 2026-08-05，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20ba81cc46f08
-/

namespace LocalLaw.«广东省».«茂名市».«茂名市文明行为促进条例»

/- 原文
第九条　在遵循公共场所文明礼仪方面，自觉遵守下列规定：
（一）合理使用公共区域和公共设施，不踩踏、躺卧公共座椅；
（二）等候服务依次排队，有序礼让；
（三）乘坐厢式电梯先出后进，不在运行的自动扶梯出入口滞留或者逆行；
（四）保持疏散通道、安全出口、消防车通道畅通，不得擅自拆除、挪用、停用消防设施；
（五）遇到突发事件服从指挥；
（六）开展露天表演、广场舞等娱乐、健身活动应当遵守噪声管理有关规定；
（七）其他公共场所文明行为规范。
-/

/- 第（二）（三）项。等候服务应依次排队、有序礼让；乘坐厢式电梯先出后进。 -/
def queueAndElevator (queuesInOrder courteous exitsFirst : Bool) : Bool :=
  queuesInOrder && courteous && exitsFirst

theorem elevator_order_still_required :
    queueAndElevator true true false = false := by decide

example : queueAndElevator true true true = true := by decide
example : queueAndElevator true false true = false := by decide

/- 原文
第十条　在维护社区公共文明方面，自觉遵守下列规定：
（一）遵守居民公约、社区管理规约，共建文明社区；
（二）保护文物古迹、历史建筑、古树名木等；
（三）室内进行装修装饰作业、文化娱乐、体育锻炼等活动，应当遵守作业、作息时间和噪声管理等有关规定；
（四）不在小区公共绿地、公共楼道、公共楼顶或者天台饲养家禽家畜和堆放个人物品；
（五）遵守电动车消防安全管理有关规定，将电动车停放在安全地点，充电时确保安全，不得违反用电安全规定私拉电线（缆）、插座进行充电；
（六）不得从建筑物、构筑物内向外抛掷物品；
（七）其他社区公共文明行为规范。
-/

/- 第（三）项。在室内开展装修装饰、文娱或体育锻炼等活动，应遵守有关作业时间、作息时间与噪声管理规定。 -/
def indoorActivityCompliance (workHours restHours noiseRules : Bool) : Bool :=
  workHours && restHours && noiseRules

theorem indoor_activity_requires_noise_compliance (work rest : Bool) :
    indoorActivityCompliance work rest false = false := by
  simp [indoorActivityCompliance]

example : indoorActivityCompliance true true true = true := by decide
example : indoorActivityCompliance true false true = false := by decide

/- 原文
第十一条　在维护乡村文明方面，自觉遵守下列规定：
（一）保护传统村落和乡村风貌，支持创新活化乡村非物质文化遗产；
（二）圈养家禽家畜，保持圈舍卫生，不影响周边生活环境；
（三）保持房前屋后卫生、整洁，不占用公共巷道摆放杂物；
（四）按规定妥善处置农用薄膜、农药包装等农业固体废弃物；
（五）其他乡村文明行为规范。
-/

/- 第（三）项。保持房前屋后整洁，且不占用公共巷道堆放杂物。 -/
def villagePremises (frontTidy backTidy itemsInPublicLane : Bool) : Bool :=
  frontTidy && backTidy && !itemsInPublicLane

theorem tidiness_does_not_excuse_lane_obstruction (front back : Bool) :
    villagePremises front back true = false := by
  simp [villagePremises]

example : villagePremises true true false = true := by decide
example : villagePremises true false false = false := by decide

/- 原文
第十二条　在维护市容和公共环境卫生方面，自觉遵守下列规定：
（一）遵守公共防疫规范，支持和配合疫情防控工作；
（二）在公共场所咳嗽、打喷嚏时遮掩口鼻，呼吸道传染性疾病患者外出应当佩戴口罩；
（三）文明如厕，保持公厕卫生，爱护公厕设施；
（四）按规定分类投放垃圾，不乱丢垃圾、随地吐痰和便溺；
（五）不在城市建筑物、设施上涂写、刻画或者擅自张挂、张贴宣传物品；
（六）自觉遵守市容和环境卫生责任区的规定，保持建筑物及其周边容貌、环境卫生整洁；
（七）其他市容和公共环境卫生文明行为规范。
-/

/- 第（四）项。按规定分类投放垃圾，并避免乱丢垃圾、随地吐痰和便溺。 -/
def publicSanitation (sorted litters spits relievesSelfInPublic : Bool) : Bool :=
  sorted && !litters && !spits && !relievesSelfInPublic

theorem sorting_does_not_excuse_littering (spits relieves : Bool) :
    publicSanitation true true spits relieves = false := by
  simp [publicSanitation]

example : publicSanitation true false false false = true := by decide
example : publicSanitation true false true false = false := by decide

end LocalLaw.«广东省».«茂名市».«茂名市文明行为促进条例»


/- 《茂名市文明行为促进条例》
茂名市人民代表大会常务委员会 · 索引公布日 2026-08-05，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20ba81cc46f08
-/

namespace LocalLaw.«广东省».«茂名市».«茂名市文明行为促进条例».Extra19

/- 原文
第十九条　在维护网络文明方面，自觉遵守下列规定：
（一）传播先进文化，抵制虚假、恐怖、暴力、色情、低俗等不良信息；
（二）尊重知识产权，不剽窃他人作品；
（三）尊重他人隐私，不窥探、传播他人私密信息；
（四）文明互动，理性表达，抵制谩骂、侮辱、诽谤、恐吓、人肉搜索、恶意诋毁等网络暴力行为；
（五）其他网络文明行为规范。
-/

/- 网络隐私和知识产权义务。网络文明要求尊重知识产权与隐私，禁止剽窃或窥探传播他人私密信息 -/
def networkCivilityCompliance (onlineConduct plagiarizesWork intrudesOnPrivateInformation spreadsPrivateInformation : Bool) : Bool :=
  onlineConduct && (plagiarizesWork || intrudesOnPrivateInformation || spreadsPrivateInformation)

theorem networkCivilityComplianceBoundary :
    networkCivilityCompliance true true true true = true ∧ networkCivilityCompliance false true true true = false := by decide

example : networkCivilityCompliance true true true true = true := by decide
example : networkCivilityCompliance false true true true = false := by decide

/- 原文
第二十六条　鼓励符合条件的公民无偿献血和依法自愿捐献人体细胞、人体组织、人体器官和遗体。
-/

/- 符合资格的公民捐献倡导。鼓励符合条件的公民无偿献血及依法自愿捐献条列人体材料或遗体 -/
def qualifiedDonationEncouraged (eligibleCitizen bloodDonation unpaid listedNonBloodDonation voluntary lawful : Bool) : Bool :=
  eligibleCitizen && ((bloodDonation && unpaid) || (listedNonBloodDonation && voluntary && lawful))

theorem qualifiedDonationEncouragedBoundary :
    qualifiedDonationEncouraged true true true true true true = true ∧ qualifiedDonationEncouraged false true true true true true = false := by decide

example : qualifiedDonationEncouraged true true true true true true = true := by decide
example : qualifiedDonationEncouraged false true true true true true = false := by decide

end LocalLaw.«广东省».«茂名市».«茂名市文明行为促进条例».Extra19
