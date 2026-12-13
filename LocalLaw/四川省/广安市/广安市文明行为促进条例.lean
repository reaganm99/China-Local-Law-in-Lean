import Std

/- 《广安市文明行为促进条例》
广安市人民代表大会常务委员会 · 索引公布日 2022-10-09，施行日 2022-12-01
https://flk.npc.gov.cn/detail?id=ff808181844232f701855cd4c76e3919
-/

namespace LocalLaw.«四川省».«广安市».«广安市文明行为促进条例»

/- 原文
第十条　对在文明行为促进工作中作出突出贡献的单位和个人给予表扬和奖励。
-/

/- 表扬和奖励条件。在文明行为促进工作中作出突出贡献的单位和个人获得表扬和奖励。 -/
def civilityRecognitionApplies (unit individual outstandingContribution : Bool) : Bool :=
  (unit || individual) && outstandingContribution

theorem civilityRecognition (unit individual outstandingContribution : Bool) (h : individual = true) (hc : outstandingContribution = true) :
    civilityRecognitionApplies unit individual outstandingContribution = true := by
  simp [civilityRecognitionApplies, *]

example : civilityRecognitionApplies true false true = true := by decide
example : civilityRecognitionApplies false true false = false := by decide

/- 原文
第十二条　倡导践行传统美德：
（一）以文明礼貌、助人为乐、爱护公物、保护环境、遵纪守法为主要内容的社会公德；
（二）以爱岗敬业、诚实守信、办事公道、热情服务、奉献社会为主要内容的职业道德；
（三）以尊老爱幼、男女平等、夫妻和睦、勤俭持家、邻里互助为主要内容的家庭美德；
（四）以爱国奉献、明礼遵规、勤劳善良、宽厚正直、自强自律为主要内容的个人品德。
-/

/- 第三项家庭美德。将邻里互助列入倡导践行的家庭美德。 -/
def neighborHelpEncouragedApplies (neighborAssistance familyVirtueCategory : Bool) : Bool :=
  neighborAssistance && familyVirtueCategory

theorem neighborHelpEncouraged (neighborAssistance familyVirtueCategory : Bool) (h : neighborAssistance = true) :
    neighborHelpEncouragedApplies neighborAssistance familyVirtueCategory = familyVirtueCategory := by
  simp [neighborHelpEncouragedApplies, *]

example : neighborHelpEncouragedApplies true true = true := by decide
example : neighborHelpEncouragedApplies true false = false := by decide

/- 原文
第十三条　弘扬社会正气，鼓励下列行为：
（一）见义勇为、抢险救灾、救死扶伤、尊崇英烈、拥军优属，依法制止违法犯罪行为；
（二）参与文化教育、生态环保、社会治理、文明劝导、爱国卫生等志愿服务活动；
（三）为需要帮助人员拨打救助电话，并提供必要帮助；
（四）无偿献血，捐献造血干细胞、遗体和人体器官（组织）；
（五）其他弘扬社会正气的文明行为。
-/

/- 第二项志愿服务。鼓励参与文化教育或生态环保等志愿服务活动。 -/
def specifiedVolunteeringApplies (volunteering culturalEducation environmentalProtection : Bool) : Bool :=
  volunteering && (culturalEducation || environmentalProtection)

theorem specifiedVolunteering (volunteering culturalEducation environmentalProtection : Bool) (h : volunteering = true) (he : environmentalProtection = true) :
    specifiedVolunteeringApplies volunteering culturalEducation environmentalProtection = true := by
  simp [specifiedVolunteeringApplies, *]

example : specifiedVolunteeringApplies true false true = true := by decide
example : specifiedVolunteeringApplies false true true = false := by decide

/- 原文
第十四条　在公共秩序方面，遵守下列规范：
（一）着装整洁得体，遵从公序良俗；
（二）言行举止得体，提倡说普通话，倡导文明用语，不说粗话脏话；
（三）自觉文明排队，保持适当距离，不扎堆、不插队、不推挤，礼让老、弱、病、残、孕和携带婴幼儿等需要帮助的人员；
（四）上下楼梯靠右通行，文明乘坐电梯；
（五）不占用、阻断、损坏盲道；
（六）合理使用公共资源，不霸占、躺卧公共座椅；
（七）开展商业经营、健身娱乐等活动时，自觉遵守噪声防治相关规定，不得造成噪声污染，避免噪音扰民；
（八）文明养犬，自觉遵守养犬相关规定；
（九）遇到突发事件，听从现场指挥，配合应急处置；
（十）其他维护公共秩序的文明行为规范。
-/

/- 第三项文明排队。文明排队时保持适当距离，不扎堆、不插队、不推挤。 -/
def orderlyQueueApplies (adequateDistance crowding cutting pushing : Bool) : Bool :=
  adequateDistance && !crowding && !cutting && !pushing

theorem orderlyQueue (adequateDistance crowding cutting pushing : Bool) (h : cutting = true) :
    orderlyQueueApplies adequateDistance crowding cutting pushing = false := by
  simp [orderlyQueueApplies, *]

example : orderlyQueueApplies true false false false = true := by decide
example : orderlyQueueApplies true false true false = false := by decide

/- 原文
第十五条　在公共卫生方面，遵守下列规范：
（一）维护公共场所干净、整洁，不乱吐口痰，不乱扔垃圾；
（二）爱护和合理使用环境卫生设施；
（三）参与垃圾减量，减少垃圾生成，垃圾分类投放；
（四）不在禁烟区域吸烟（含电子烟），在非禁烟区域吸烟时应当合理避开他人，有未成年人、孕妇在场时不吸烟；
（五）不在禁止区域、禁止时段露天烧烤、燃放烟花爆竹及孔明灯；
（六）不随地便溺，文明如厕，保持公共厕所卫生；
（七）在医院、影剧院、商场等公共场所按照规定佩戴口罩、扫健康码、测量体温，咳嗽、打喷嚏时遮掩口鼻并主动避开他人；
（八）履行传染病防治相关义务，主动配合执行预防、控制以及应急处理；
（九）其他维护公共卫生的文明行为规范。
-/

/- 第三项垃圾分类投放。投放垃圾时应分类投放。 -/
def sortedWasteDisposalApplies (discardingWaste sortingWaste : Bool) : Bool :=
  !discardingWaste || sortingWaste

theorem sortedWasteDisposal (discardingWaste sortingWaste : Bool) (h : discardingWaste = true) :
    sortedWasteDisposalApplies discardingWaste sortingWaste = sortingWaste := by
  simp [sortedWasteDisposalApplies, *]

example : sortedWasteDisposalApplies true true = true := by decide
example : sortedWasteDisposalApplies true false = false := by decide

/- 原文
第十六条　在文明交通方面，遵守下列规范：
机动车、非机动车、行人各行其道，主动避让执行紧急任务的警车、消防车、救护车、工程抢险车等车辆；
机动车、非机动车行经人行横道时应当减速慢行，遇行人正在通过人行横道时应当停车礼让行人；
（三）车辆通过积水、泥泞、碎石或者易产生扬尘路段时减速慢行，避免妨碍他人；
（四）公交车、出租车、网约车文明载客、规范服务，不甩客、欺客和拒载；
（五）行人通过道路时不闯红灯，不翻越护栏；
（六）乘客主动遵守公共交通乘车秩序，维护驾驶人员安全驾驶，主动文明让座，不得携带违禁物品和有刺激性气味的物品；
（七）机动车、非机动车驾乘人员不得向车外抛物；
（八）驾驶和乘坐摩托车、电动自行车时，佩戴安全头盔，不超员；
（九）摩托车、电动自行车不得加装遮阳伞、雨棚等妨碍安全行车的装置；
（十）文明使用共享交通工具，爱护共享交通工具及安全设施，不得乱停乱放，不得故意破坏、损毁或采用隐藏、私自加锁等方式占用；
（十一）车辆应当停放在停车场或者规定的停车泊位；
（十二）不违规占用公共停车泊位；
（十三）其他维护交通文明的行为规范。
-/

/- 第十一项车辆停放地点。车辆应停放在停车场或者规定的停车泊位。 -/
def permittedParkingLocationApplies (parkingLot designatedSpace : Bool) : Bool :=
  parkingLot || designatedSpace

theorem permittedParkingLocation (parkingLot designatedSpace : Bool) (h : designatedSpace = true) :
    permittedParkingLocationApplies parkingLot designatedSpace = true := by
  simp [permittedParkingLocationApplies, *]

example : permittedParkingLocationApplies false true = true := by decide
example : permittedParkingLocationApplies false false = false := by decide

/- 原文
第十九条　在社区文明方面，遵守下列规范：
（一）不占用楼梯间、楼道、巷道、绿地等公共空间；
（二）不占用、堵塞、封闭消防通道、疏散通道和避难场所；
（三）规范有序停放车辆，自觉做到电动车不上楼、不入户、在指定位置充电；
（四）不在公共区域内擅自设置地桩、地锁或者其他障碍物阻碍机动车停放和通行；
（五）不在规定区域外焚烧、抛撒丧葬祭奠物品等，不在规定的殡葬、吊唁场所之外搭设灵棚；
（六）进行装饰装修应当遵守相关规定，避免干扰他人正常生活和工作；
（七）不从高层建（构）筑物或者其他高空处向外抛掷物品；
（八）其他维护社区文明的行为规范。
-/

/- 第一项公共空间。社区公共楼道不得占用。 -/
def communityCorridorObstructionApplies (sharedCommunityCorridor occupied : Bool) : Bool :=
  sharedCommunityCorridor && occupied

theorem communityCorridorObstruction (sharedCommunityCorridor occupied : Bool) (h : occupied = false) :
    communityCorridorObstructionApplies sharedCommunityCorridor occupied = false := by
  simp [communityCorridorObstructionApplies, *]

example : communityCorridorObstructionApplies true true = true := by decide
example : communityCorridorObstructionApplies true false = false := by decide

/- 原文
第二十一条　在网络文明方面，遵守下列规范：
（一）文明上网，理性表达，抵制谩骂、侮辱、诽谤、恐吓、人肉搜索、恶意诋毁等网络暴力行为；
（二）传播先进文化，不编造、发布和传播虚假、恐怖、暴力、色情、低俗或者损害国家、集体以及他人合法权益等不良信息；
（三）尊重他人隐私，维护网络安全，不窥探、传播他人私密信息；
（四）网络运营者应当传播健康文明信息，营造良好网络生态；
（五）引导未成年人安全、合理使用网络；
（六）其他维护网络文明的行为规范。
-/

/- 第三项私密信息。不得窥探、传播他人私密信息。 -/
def privateInformationIntrusionApplies (anotherPersonsPrivateInformation snooping spreading : Bool) : Bool :=
  anotherPersonsPrivateInformation && (snooping || spreading)

theorem privateInformationIntrusion (anotherPersonsPrivateInformation snooping spreading : Bool) (h : anotherPersonsPrivateInformation = true) (hs : spreading = true) :
    privateInformationIntrusionApplies anotherPersonsPrivateInformation snooping spreading = true := by
  simp [privateInformationIntrusionApplies, *]

example : privateInformationIntrusionApplies true true false = true := by decide
example : privateInformationIntrusionApplies true false false = false := by decide

/- 原文
第二十三条　在医疗秩序方面，遵守下列规范：
（一）在医疗服务场所保持安静，遵守医疗秩序，尊重医护人员和其他就医者，配合医务人员开展诊疗活动；
（二）遵守医疗服务行为规范及各种诊疗制度，尊重患者，用语文明，对患者的隐私和个人信息保密，不侵害患者合法权益；
（三）文明、理性表达诉求，依法依规通过协商、调解、诉讼等途径解决医患纠纷，不妨碍医务人员正常工作，反对“医闹”等破坏医疗秩序的行为；
（四）其他维护医疗秩序的行为规范。
-/

/- 第三项纠纷解决途径。医患纠纷应依法依规通过协商、调解、诉讼等途径解决。 -/
def medicalDisputeChannelsApplies (lawful negotiation mediation litigation : Bool) : Bool :=
  lawful && (negotiation || mediation || litigation)

theorem medicalDisputeChannels (lawful negotiation mediation litigation : Bool) (h : lawful = true) (hm : mediation = true) :
    medicalDisputeChannelsApplies lawful negotiation mediation litigation = true := by
  simp [medicalDisputeChannelsApplies, *]

example : medicalDisputeChannelsApplies true false true false = true := by decide
example : medicalDisputeChannelsApplies false true false false = false := by decide

/- 原文
第二十四条　在生态文明方面，遵守下列规范：
（一）积极参加义务植树活动，爱护花草树木，保护森林资源；
（二）在林区遵守防火安全规定，防火期不在森林防火区野外用火；
（三）不违规占用堤岸、滩涂或者采挖砂石；
（四）不向河流、湖泊、湿地等水体倾倒垃圾或者违规排放污水；
（五）不在露天焚烧沥青、油毡、橡胶、塑料、皮革、垃圾以及其他产生有毒有害烟尘和气体的物质；
（六）不在城市非指定区域熏制腊肉、香肠等腌腊制品；
（七）不非法伤害、捕捉、猎杀、买卖和食用野生动物，不非法买卖、使用野生动物制品；
（八）不在禁渔区、禁渔期进行垂钓、捕捞，不使用炸鱼、毒鱼、电鱼等破坏渔业资源的方法进行捕捞；
（九）其他维护生态文明的行为规范。
-/

/- 第四项水体垃圾倾倒。不得向河流、湖泊、湿地等水体倾倒垃圾。 -/
def waterBodyWasteDumpingApplies (waterBody dumpingWaste : Bool) : Bool :=
  waterBody && dumpingWaste

theorem waterBodyWasteDumping (waterBody dumpingWaste : Bool) (h : dumpingWaste = false) :
    waterBodyWasteDumpingApplies waterBody dumpingWaste = false := by
  simp [waterBodyWasteDumpingApplies, *]

example : waterBodyWasteDumpingApplies true true = true := by decide
example : waterBodyWasteDumpingApplies true false = false := by decide

/- 原文
第二十七条　在保护传承广安特色优秀文化资源方面，倡导和鼓励下列行为：
（一）缅怀邓小平丰功伟绩，坚定“一定要把广安建设好”的信心；
（二）讲好革命故事，弘扬红岩精神，传承红色基因；
（三）挖掘和传承巴文化、賨人文化、宋元文化、三线建设文化等地方特色文化，赓续广安文脉；
（四）保护和传承渠江船工号子、华蓥山滑竿抬幺妹、宕渠双竹连响等非物质文化遗产；
（五）保护和利用“邓小平故居”“广安白塔”等文物。
-/

/- 第四项非物质文化遗产。倡导和鼓励保护、传承渠江船工号子、华蓥山滑竿抬幺妹及宕渠双竹连响。 -/
def localIntangibleHeritageApplies (protecting transmitting listedHeritage : Bool) : Bool :=
  listedHeritage && (protecting || transmitting)

theorem localIntangibleHeritage (protecting transmitting listedHeritage : Bool) (h : transmitting = true) (hl : listedHeritage = true) :
    localIntangibleHeritageApplies protecting transmitting listedHeritage = true := by
  simp [localIntangibleHeritageApplies, *]

example : localIntangibleHeritageApplies false true true = true := by decide
example : localIntangibleHeritageApplies true false false = false := by decide

/- 原文
第三十六条　市、县级精神文明建设指导机构的办事机构指导有关部门建立文明行为记录制度，对见义勇为、志愿服务、慈善公益等文明行为信息和受到行政处罚的不文明行为信息进行记录，依照有关法律法规加强文明行为信息的使用。
-/

/- 文明行为记录制度的记录范围。记录志愿服务等文明行为信息及受到行政处罚的不文明行为信息。 -/
def civilityRecordScopeApplies (volunteerService uncivilBehavior administrativePenalty : Bool) : Bool :=
  volunteerService || (uncivilBehavior && administrativePenalty)

theorem civilityRecordScope (volunteerService uncivilBehavior administrativePenalty : Bool) (h : volunteerService = false) (hp : administrativePenalty = false) :
    civilityRecordScopeApplies volunteerService uncivilBehavior administrativePenalty = false := by
  simp [civilityRecordScopeApplies, *]

example : civilityRecordScopeApplies false true true = true := by decide
example : civilityRecordScopeApplies false true false = false := by decide

/- 原文
第三十八条　新闻媒体加强文明行为和文明行为促进工作的公益性宣传和舆论监督，对文明行为、先进事迹进行褒扬，对不文明行为进行批评，依法曝光。
-/

/- 媒体褒扬职责。新闻媒体对文明行为及先进事迹进行褒扬。 -/
def mediaCommendationScopeApplies (newsMedium civilConduct exemplaryDeeds : Bool) : Bool :=
  newsMedium && (civilConduct || exemplaryDeeds)

theorem mediaCommendationScope (newsMedium civilConduct exemplaryDeeds : Bool) (h : newsMedium = true) (he : exemplaryDeeds = true) :
    mediaCommendationScopeApplies newsMedium civilConduct exemplaryDeeds = true := by
  simp [mediaCommendationScopeApplies, *]

example : mediaCommendationScopeApplies true false true = true := by decide
example : mediaCommendationScopeApplies false true false = false := by decide

/- 原文
第四十条　行为人因实施不文明行为，多次受到行政处理仍不改正的，负责处理的行政机关可以依法在一定范围内公开其不文明行为，但是应当依法保护行为人的个人隐私和其他合法权益。
-/

/- 依法公开及权益保护。对多次受到行政处理仍不改正的不文明行为，负责处理的行政机关依法在一定范围内公开时应保护个人隐私和其他合法权益。 -/
def uncivilConductDisclosureApplies (repeatedTreatment stillUncorrected responsibleAgency lawfulLimitedPublication rightsProtected : Bool) : Bool :=
  repeatedTreatment && stillUncorrected && responsibleAgency && lawfulLimitedPublication && rightsProtected

theorem uncivilConductDisclosure (repeatedTreatment stillUncorrected responsibleAgency lawfulLimitedPublication rightsProtected : Bool) (h : rightsProtected = false) :
    uncivilConductDisclosureApplies repeatedTreatment stillUncorrected responsibleAgency lawfulLimitedPublication rightsProtected = false := by
  simp [uncivilConductDisclosureApplies, *]

example : uncivilConductDisclosureApplies true true true true true = true := by decide
example : uncivilConductDisclosureApplies true true true true false = false := by decide

end LocalLaw.«四川省».«广安市».«广安市文明行为促进条例»
