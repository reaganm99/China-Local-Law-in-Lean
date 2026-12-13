import Std

/- 《南充市文明行为促进条例》
南充市人民代表大会常务委员会 · 索引公布日 2025-10-11，施行日 2025-12-01
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a24c8bf137c03
-/

namespace LocalLaw.«四川省».«南充市».«南充市文明行为促进条例»

/- 原文
第八条　鼓励下列文明行为：
（一）见义勇为、救死扶伤、紧急救助；
（二）无偿献血，捐献造血干细胞、人体组织、遗体器官和遗体；
（三）参与扶贫济困、扶老救孤、助残助学、赈灾救助等公益活动；
（四）参加文明风尚、生态环保和社会治理等志愿服务活动；
（五）参与法治宣传和法律援助活动；
（六）保护传承红色资源，传扬朱德、张澜、罗瑞卿、张思德等革命先辈事迹，弘扬红色文化，传承红色基因；
（七）弘扬崇德治家、廉洁齐家、实干兴家的清廉文明家风；
（八）其他促进社会文明的行为。
-/

/- 公益、志愿服务及法律援助的鼓励。公益活动、志愿服务、法治宣传和法律援助等各自属于鼓励范围 -/
def civicParticipationEncouraged (charity volunteering legalEducation legalAid : Bool) : Bool :=
  charity || volunteering || legalEducation || legalAid
theorem legalAidIndependentlyEncouraged (c v e : Bool) :
    civicParticipationEncouraged c v e true = true := by simp [civicParticipationEncouraged]
example : civicParticipationEncouraged false true false false = true := rfl
example : civicParticipationEncouraged false false false false = false := rfl

/- 原文
第十一条　在维护公共卫生方面，遵守下列行为规范：
（一）在公共场所咳嗽、打喷嚏自觉遮掩口鼻，患有传染性呼吸道疾病时主动佩戴口罩；
（二）履行传染病防控义务，主动配合执行预防、控制或者其他应急措施；
（三）遵从公共场所控制吸烟相关规定和禁烟标识引导；
（四）维护公共场所干净、整洁，爱护和合理使用公共卫生设施；
（五）文明如厕，维护公共厕所卫生；
（六）其他维护公共卫生的行为规范。
-/

/- 公共场所控烟及环境卫生。遵守公共场所控烟规定和禁烟标识引导，保持公共场所干净整洁并爱护和合理使用公共卫生设施 -/
def publicHygiene (smokingRules signs clean intact reasonableUse : Bool) : Bool :=
  smokingRules && signs && clean && intact && reasonableUse
theorem cleanlinessDoesNotReplaceSmokingCompliance (s i r : Bool) :
    publicHygiene s false true i r = false := by simp [publicHygiene]
example : publicHygiene true true true true true = true := rfl
example : publicHygiene true true true true false = false := rfl

/- 原文
第十二条　在维护城乡社区和谐方面，遵守下列行为规范：
（一）遵守村规民约、居民公约、管理规约，配合村（居）民委员会、物业服务人依法依规开展工作；
（二）避免干扰邻居正常生活，友善处理邻里关系；
（三）合理安全使用公共空间和公用设施设备；
（四）规范有序停放车辆，在指定位置充电、换电；
（五）按照规定分类投放生活垃圾和定点投放建筑垃圾，爱护公共环境；
（六）按照规定为宠物接种疫苗，携带宠物外出时采取使用牵引绳、嘴套等安全措施，及时清理宠物粪便等废弃物；
（七）其他维护城乡社区和谐的行为规范。
-/

/- 社区垃圾投放与车辆停放充换电。生活垃圾按规定分类投放，建筑垃圾定点投放，车辆有序停放，在指定位置充换电 -/
def communityDisposal (householdSorted constructionAtSite parked chargingAtSite : Bool) : Bool :=
  householdSorted && constructionAtSite && parked && chargingAtSite
theorem householdSortingDoesNotReplaceConstructionDisposal (p c : Bool) :
    communityDisposal true false p c = false := rfl
example : communityDisposal true true true true = true := rfl
example : communityDisposal true true true false = false := rfl

/- 原文
第十三条　在文明出行方面，遵守下列行为规范：
（一）遵守交通规则，按照交通信号灯、标志、标线指示和交通警察指挥通行；
（二）驾驶车辆在道路出入口和拥堵缓行路段时，互相礼让、有序交替通行，行经人行横道礼让行人；
（三）机动车、非机动车、行人分道通行，车辆上下人时规范停靠，避免妨碍通行；
（四）主动避让执行紧急任务的车辆，驾车通过积水、泥泞或者扬尘路段时低速慢行；
（五）驾驶和乘坐摩托车、电动自行车时佩戴安全头盔；
（六）乘坐公共交通工具遵从乘车秩序，主动为老弱病残孕让座；
（七）爱护共享车辆，规范使用，有序停放；
（八）其他符合文明出行的行为规范。
-/

/- 车辆礼让、交替通行与人行横道。道路出入口和拥堵缓行路段应相互礼让并有序交替通行，行经人行横道应礼让行人 -/
def yieldingCompliant (entranceOrCongested crosswalk courtesy alternates yieldsToPedestrians : Bool) : Bool :=
  (!entranceOrCongested || (courtesy && alternates)) &&
    (!crosswalk || yieldsToPedestrians)
theorem alternationDoesNotReplaceCrosswalkYield :
    yieldingCompliant true true true true false = false := rfl
example : yieldingCompliant true true true true true = true := rfl
example : yieldingCompliant true false true false true = false := rfl

/- 原文
第十四条　在文明旅游方面，遵守下列行为规范：
（一）尊重当地风俗习惯、文化传统和宗教信仰；
（二）遵守旅游场所管理规定，爱护文物古迹、自然风貌、旅游设施设备等文化旅游资源；
（三）开展野外宿营、郊游踏青等户外活动，自觉清理产生的垃圾，消除火灾隐患；
（四）遵守出国（境）旅游行为指南和当地法律法规，自觉抵制损害国家形象的行为；
（五）其他符合文明旅游的行为规范。
-/

/- 旅游场所规范及户外活动垃圾和火灾隐患。遵守场所管理规定并爱护旅游资源，户外活动须清理产生的垃圾并消除火灾隐患 -/
def tourismSiteCompliant (siteRules resourcesProtected outdoors wasteRemoved fireHazardsCleared : Bool) : Bool :=
  siteRules && resourcesProtected && (!outdoors || (wasteRemoved && fireHazardsCleared))
theorem wasteCleanupDoesNotReplaceFirePrevention (s r : Bool) :
    tourismSiteCompliant s r true true false = false := by simp [tourismSiteCompliant]
example : tourismSiteCompliant true true true true true = true := rfl
example : tourismSiteCompliant true true true false true = false := rfl

/- 原文
第十五条　在校园文明方面，遵守下列行为规范：
（一）恪守师德，规范教学言行，关心爱护学生身心健康；
（二）遵守学生守则，践行文明礼仪，尊敬师长，团结同学；
（三）爱护校园环境和教学设施，遵守教学秩序；
（四）维护校园平安，防止、抵制学生欺凌和校园暴力；
（五）其他符合校园文明的行为规范。
-/

/- 校园环境、教学设施及教学秩序。爱护校园环境和教学设施并遵守教学秩序 -/
def campusCare (environment facilities teachingOrder : Bool) : Bool :=
  environment && facilities && teachingOrder
theorem careOfFacilitiesDoesNotReplaceOrder :
    campusCare true true false = false := rfl
example : campusCare true true true = true := rfl
example : campusCare true false true = false := rfl

/- 原文
第十六条　在网络文明方面，遵守下列行为规范：
（一）文明上网，理性表达，维护安全、健康和清朗的网络环境；
（二）尊重他人隐私以及其他合法权益，抵制谩骂、侮辱、诽谤、恐吓等网络暴力行为；
（三）自觉抵制网络谣言和恐怖、暴力、迷信、低俗、色情、赌博等不良信息；
（四）互联网直播应当遵从公序良俗，保持良好声屏形象，文明互动、理性消费；
（五）其他符合网络活动要求的行为规范。
-/

/- 互联网直播文明规范。直播遵从公序良俗，保持良好声屏形象，文明互动并理性消费 -/
def livestreamCompliant (livestream publicMorals presentation interaction consumption : Bool) : Bool :=
  !livestream || (publicMorals && presentation && interaction && consumption)
theorem civilInteractionDoesNotReplacePublicMorals (presentation : Bool) :
    livestreamCompliant true false presentation true true = false := rfl
example : livestreamCompliant true true true true true = true := rfl
example : livestreamCompliant true true false true true = false := rfl

/- 原文
第二十九条　市、县（市、区）人民政府及其有关部门应当科学规划、合理布局，建设完善和维护更新下列基础设施：
（一）朱德同志故居纪念馆、张澜故（旧）居、罗瑞卿纪念馆、张思德纪念馆、南充革命烈士纪念馆等爱国主义教育基地和国防教育基地；
（二）公共交通场站、道路、桥梁、隧道、交通信号、交通标志标线、“礼让行人”标识等交通设施；
（三）非机动车道、过街天桥、地下通道、窨井盖、道路照明、停车场及其充电桩等市政设施；
（四）盲道、无障碍坡道、电梯等设施以及公共聚集场所的急救设施；
（五）体育场（馆）、文化馆（站）、图书馆、博物馆和影剧院等公共文化设施；
（六）公园、广场、社区等公共场所的休闲健身娱乐设施；
（七）其他与文明行为促进有关的基础设施。
-/

/- 文明促进设施的建设与维护。对列举的公共交通、市政、无障碍、公共文化、休闲健身等基础设施，政府及有关部门应科学规划、合理布局、建设完善、维护更新 -/
def infrastructureCompliant (covered planned sited built maintained updated : Bool) : Bool :=
  !covered || (planned && sited && built && maintained && updated)
theorem constructionDoesNotReplaceMaintenance (p s u : Bool) :
    infrastructureCompliant true p s true false u = false := by simp [infrastructureCompliant]
example : infrastructureCompliant true true true true true true = true := rfl
example : infrastructureCompliant true true true true true false = false := rfl

/- 原文
第三十四条　任何单位和个人有权对文明行为促进工作提出意见和建议，对不文明行为进行劝阻，对不听劝阻的可以向有关部门投诉、举报。
-/

/- 文明促进中的建议、劝阻和投诉举报。单位和个人可提意见建议并劝阻不文明行为，对不听劝阻的可向有关部门投诉、举报 -/
def civicRemedies (uncivil ignoredPersuasion : Bool) : Bool × Bool × Bool :=
  (true, uncivil, uncivil && ignoredPersuasion)
theorem suggestionsIndependentOfIgnoredPersuasion (u i : Bool) :
    (civicRemedies u i).1 = true := rfl
example : civicRemedies true true = (true, true, true) := rfl
example : civicRemedies true false = (true, true, false) := rfl

end LocalLaw.«四川省».«南充市».«南充市文明行为促进条例»
