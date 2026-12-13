import Std

/- 《清远市文明行为促进条例》
清远市人民代表大会常务委员会 · 索引公布日 2020-10-19，施行日 2020-11-01
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175f4153a451afa
-/

namespace LocalLaw.«广东省».«清远市».«清远市文明行为促进条例»

/- 原文
第六条　公民应当自觉遵守下列文明行为规范：
（一）衣着得体、举止端庄，在公共场所不大声喧哗、不采摘花果、不攀折树木、不损坏绿地，在非禁止吸烟场所吸烟合理避让他人；
（二）保持个人卫生，文明如厕，维护公共环境整洁干净，不在公共区域内焚烧、抛撒丧葬祭奠物品，患有传染病时如实提供情况、配合检验和隔离治疗；
（三）节约粮食、水、电、气等资源，养成珍惜食物反对浪费的用餐习惯，不剩菜、不剩饭或者剩食打包；
（四）乘坐公共交通工具先下后上，主动为老、弱、病、残、孕妇及怀抱婴儿的乘客让座，乘坐电梯先出后进，上下楼梯靠右侧通行，等候服务依次排队；
（五）车辆、行人各行其道，驾驶机动车礼让行人，规范使用灯光和喇叭，不占用无障碍设施，爱护互联网租赁车辆，规范有序使用和停放车辆；
（六）遵守文明旅游公约，尊重当地历史文化传统、风俗习惯、宗教信仰和礼仪禁忌；爱护文物古迹以及其他重要历史文化遗产，不刻划、涂画、张贴、攀爬；
（七）尊重医务人员和医学规律，遵守医疗秩序，保持诊疗场所的整洁和安静，不随意丢弃医疗废弃物，通过合法途径处理医疗纠纷；
（八）拒绝网络暴力，自觉抵制网络谣言和不良信息，不造谣、不信谣、不传谣，自觉维护网络安全和网络秩序；
（九）观看电影或者演出时，遵守观演礼仪，不影响他人观演；观看体育比赛时，不起哄、不喝倒彩、不向场内抛掷物品；
（十）诚信经营，不误导或者强制消费者交易，不销售假冒伪劣商品，不泄露顾客个人信息，不使用高音喇叭或者其他发出高噪声的方法招揽顾客；
（十一）进行道路、工地施工和房屋装修等活动，合理控制噪声、粉尘以及施工时间，合理设置作业面，避免影响他人正常生产生活；
（十二）邻里和睦相处，团结互助，爱护公共环境，爱惜公共设施，自觉控制室内活动噪音，安全卫生饲养宠物，在阳台、露台种植、浇灌花木时不影响他人；
（十三）移风易俗，不称恶称霸，不欺负老弱，不参与色情、赌博、吸毒、封建迷信和邪教、非法宗教等活动；
（十四）勤俭持家，尊老爱幼，男女平等，家庭和睦，不遗弃、虐待家庭成员；
（十五）教师热爱学生，尊重学生人格，遵守教师职业行为准则；学生尊敬师长，团结友爱，礼貌待人；
（十六）法律法规规定的其他文明行为。
-/

/- 第三项用餐习惯。餐后不剩食物或将剩食打包均符合该项。 -/
def mealPractice (noLeftovers packed : Bool) : Bool :=
  noLeftovers || packed

theorem mealPracticeRule (packed : Bool) : mealPractice false packed = packed := by
  rfl

example : mealPractice false true = true := by decide
example : mealPractice false false = false := by decide

/- 原文
第七条　倡导下列弘扬社会正气的文明行为：
（一）拾金不昧，主动归还他人失物；
（二）参加志愿服务组织，参与文化教育、公共卫生、生态环保、赛会服务以及劝导不文明行为等志愿服务活动；
（三）参与扶贫、济困、扶老、助残、救孤、助学、赈灾、医疗救助等公益活动；
（四）采取适当、有效方式实施见义勇为行为；
（五）无偿献血，自愿捐献造血干细胞、人体组织或者器官、遗体；
（六）守望相助，互相关爱，为他人提供力所能及的帮助；
（七）其他弘扬社会正气的文明行为。
倡导向雷锋、向秀丽等英雄模范学习，传承、弘扬英雄模范精神。
-/

/- 第一项及第六项。主动归还失物和力所能及地助人各自属于倡导行为。 -/
def encouragedHelp (returnLoss helpWithinMeans : Bool) : Bool :=
  returnLoss || helpWithinMeans

theorem encouragedHelpRule (helpWithinMeans : Bool) : encouragedHelp false helpWithinMeans = helpWithinMeans := by
  rfl

example : encouragedHelp false true = true := by decide
example : encouragedHelp false false = false := by decide

/- 原文
第八条　倡导下列卫生健康、绿色低碳的文明行为：
（一）讲究饮食卫生，聚餐时使用公筷公勺、双筷双勺，或者实行分餐制；
（二）不吸烟、不酗酒，不强行劝烟劝酒；
（三）在日常消费中选购绿色、环保、可循环产品，减少使用塑料袋和一次性制品；
（四）优先选择步行、骑自行车或者乘坐公共交通工具出行；
（五）在公共场所咳嗽、打喷嚏时遮掩口鼻，患有流行性感冒等传染性呼吸道疾病时佩戴口罩；
（六）文明节俭操办婚贺祭丧等红白喜事；
（七）参与全民阅读，建设“书香清远”；
（八）其他卫生健康、绿色低碳的文明行为。
-/

/- 第四项。倡导优先选择步行、骑自行车或者乘公共交通。 -/
def greenTravel (walking cycling transit : Bool) : Bool :=
  walking || cycling || transit

theorem greenTravelRule (transit : Bool) : greenTravel false false transit = transit := by
  rfl

example : greenTravel false true false = true := by decide
example : greenTravel false false false = false := by decide

/- 原文
第九条　重点治理下列不文明行为：
（一）随地吐痰、便溺；
（二）乱扔瓜果皮核、纸屑、烟蒂、口香糖、塑料等废弃物；
（三）乱倒污水、垃圾、粪便；
（四）不按规定分类、投放生活垃圾；
（五）在禁止吸烟场所、区域和公共交通工具内吸烟；
（六）从建筑物中、行驶中的机动车内向外抛掷物品；
（七）在建筑物、楼道、电梯、电线杆、候车亭及其他户外设施上乱涂、乱画、乱贴、乱刻、乱挂；
（八）在街道、广场、公园等公共场所组织娱乐、健身、集会活动，使用音响器材产生噪音干扰他人正常生产生活；
（九）行人不按照交通信号指示通行，横过道路不走人行横道或者过街设施，跨越、倚坐道路隔离设施；
（十）驾乘电动自行车不佩戴安全头盔；
（十一）占用、堵塞、封闭消防通道；
（十二）发送淫秽、侮辱、恐吓或者其他信息，干扰他人正常生活；
（十三）非法食用、买卖野生动物及其制品；
（十四）在禁止区域内露天焚烧秸秆、燃放烟花爆竹；
（十五）在城市建成区内饲养烈性犬只，在城市道路、公共场所遛放犬只不束带牵引、不及时清理排泄物；
（十六）其他需要重点治理的不文明行为。
-/

/- 第八项。公共场所组织活动使用音响产生噪音且干扰他人正常生产生活的，属于重点治理。 -/
def publicActivityNoise (publicActivitySoundNoise disruptive : Bool) : Bool :=
  publicActivitySoundNoise && disruptive

theorem publicActivityNoiseRule (disruptive : Bool) : publicActivityNoise true disruptive = disruptive := by
  rfl

example : publicActivityNoise true true = true := by decide
example : publicActivityNoise true false = false := by decide

/- 原文
第十二条　城市管理和综合执法主管部门、公安机关应当按照各自职责开展日常检查，及时发现、劝阻、制止、查处不文明行为，及时处理公民投诉。
发展和改革、财政、民政、司法、交通运输、生态环境、农业农村、卫生健康、商务、文化和旅游、市场监管、网信等部门，工会、共青团、妇联等群团组织，按照各自职责，加强协作配合，做好文明行为促进相关工作。
-/

/- 第一款投诉处理。城市管理和综合执法主管部门与公安机关按各自职责及时处理公民投诉。 -/
def complaintHandling (withinNamedAgencyDuties citizenComplaint : Bool) : Bool :=
  withinNamedAgencyDuties && citizenComplaint

theorem complaintHandlingRule (citizenComplaint : Bool) : complaintHandling true citizenComplaint = citizenComplaint := by
  rfl

example : complaintHandling true true = true := by decide
example : complaintHandling true false = false := by decide

/- 原文
第十五条　司法工作人员、行政执法人员应当依法文明司法、文明执法，着装规范、仪容整洁、语言文明、以理服人，不粗暴司法、执法。
市、县（市、区）精神文明建设指导机构的办事机构可以会同相关部门设立文明行为发布平台，对获得文明家庭、道德模范、清远好人等荣誉称号的单位和个人予以公布，依法、适时对影响恶劣的不文明行为予以曝光。
一个年度内因同一种不文明行为受到三次以上行政处罚，或者违法行为情节严重、社会影响恶劣的，有关主管部门可以通报其所在单位或者村民委员会、居民委员会。
行政执法人员处罚不文明行为，可以根据执法需要，依法要求行为人提供姓名或者名称、地址。行为人拒不提供的，可以由公安机关协助核查。
-/

/- 第三款。年度内同种行为行政处罚达到三次，或违法情节严重且社会影响恶劣，可通报。 -/
def notificationPermitted (sameKindPenaltiesInYear : Nat)
    (serious badSocialImpact : Bool) : Bool :=
  decide (3 ≤ sameKindPenaltiesInYear) || (serious && badSocialImpact)

theorem noticeAtThree (serious impact : Bool) :
    notificationPermitted 3 serious impact = true := rfl

example : notificationPermitted 2 true true = true := by decide
example : notificationPermitted 2 true false = false := by decide

/- 原文
第二十一条　政务服务窗口单位、医疗机构、金融机构、景区管理机构、公共服务企业等应当发挥文明服务示范作用，合理设置服务网点和服务窗口，优化办事流程，推广网上预约、网上办理，提供便捷高效、文明礼貌的服务。
-/

/- 窗口与线上服务。列举单位须合理设置服务网点和窗口，并推广网上预约与办理。 -/
def civilServiceAccess (reasonableCounters promoteOnlineBookingAndHandling : Bool) : Bool :=
  reasonableCounters && promoteOnlineBookingAndHandling

theorem civilServiceAccessRule (promoteOnlineBookingAndHandling : Bool) : civilServiceAccess true promoteOnlineBookingAndHandling = promoteOnlineBookingAndHandling := by
  rfl

example : civilServiceAccess true true = true := by decide
example : civilServiceAccess true false = false := by decide

/- 原文
第三十五条　违反本条例第九条第十五项规定在城市建成区内饲养烈性犬只的，由公安机关责令改正，对单位处每只五千元罚款，对个人处每只二千元罚款。
-/

/- 烈性犬罚款。违反第九条第十五项在城市建成区饲养烈性犬，单位每只五千，个人每只二千。 -/
def dogFine (isOrganization : Bool) (dogs : Nat) : Nat :=
  dogs * (if isOrganization then 5000 else 2000)

theorem individualDogFine (dogs : Nat) : dogFine false dogs = dogs * 2000 := rfl

example : dogFine true 2 = 10000 := by decide
example : dogFine false 2 ≠ 10000 := by decide

/- 原文
第三十六条　违反本条例规定实施不文明行为，违法行为轻微，当事人自愿参加社会服务的，可以依法从轻处罚。
-/

/- 从轻处罚。违反条例实施不文明行为且违法轻微、自愿参加社会服务的，可以依法从轻处罚。 -/
def mitigationPermitted (violation minor volunteer : Bool) : Bool :=
  violation && minor && volunteer

theorem mitigationPermittedRule (volunteer : Bool) : mitigationPermitted true true volunteer = volunteer := by
  rfl

example : mitigationPermitted true true true = true := by decide
example : mitigationPermitted true true false = false := by decide

/- 原文
第三十七条　法律、法规对本条例规定的其他不文明行为已有处罚规定的，从其规定。
附  则
-/

/- 处罚规定衔接。其他不文明行为已有法律或法规规定处罚的，适用该处罚规定。 -/
def applyExistingPenalty (otherCoveredMisconduct existingLegalPenalty : Bool) : Bool :=
  otherCoveredMisconduct && existingLegalPenalty

theorem applyExistingPenaltyRule (existingLegalPenalty : Bool) : applyExistingPenalty true existingLegalPenalty = existingLegalPenalty := by
  rfl

example : applyExistingPenalty true true = true := by decide
example : applyExistingPenalty true false = false := by decide

end LocalLaw.«广东省».«清远市».«清远市文明行为促进条例»


/- 《清远市文明行为促进条例》
清远市人民代表大会常务委员会 · 索引公布日 2020-10-19，施行日 2020-11-01
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175f4153a451afa
-/

namespace LocalLaw.«广东省».«清远市».«清远市文明行为促进条例».Extra28

/- 原文
第二十八条　个人无偿献血，自愿捐献造血干细胞、人体组织或者器官、遗体的，本人及其亲属按照法律法规的规定享受优待或者礼遇。
-/

/- 捐献者本人及其亲属依法享受优待或者礼遇。个人无偿献血，或者自愿捐献造血干细胞、人体组织、器官或遗体的，其本人及亲属按法律法规的规定享受优待或者礼遇。具体待遇及适用条件由外部法律法规确定。 -/
inductive Donation
  | blood (unpaid : Bool)
  | hematopoieticStemCells (voluntary : Bool)
  | humanTissue (voluntary : Bool)
  | organ (voluntary : Bool)
  | body (voluntary : Bool)

inductive Applicant
  | donor
  | relative
  | other

inductive Benefit
  | preferentialTreatment
  | courtesy

def qualifyingDonation : Donation → Bool
  | .blood unpaid => unpaid
  | .hematopoieticStemCells voluntary => voluntary
  | .humanTissue voluntary => voluntary
  | .organ voluntary => voluntary
  | .body voluntary => voluntary

def eligibleUnderArticle28 (providedByLaw : Applicant → Benefit → Bool)
    (donation : Donation) (applicant : Applicant) (benefit : Benefit) : Bool :=
  qualifyingDonation donation &&
    (match applicant with
    | .donor | .relative => providedByLaw applicant benefit
    | .other => false)

theorem relativeCourtesyAfterUnpaidBloodDonation
    (providedByLaw : Applicant → Benefit → Bool)
    (h : providedByLaw .relative .courtesy = true) :
    eligibleUnderArticle28 providedByLaw (.blood true) .relative .courtesy = true := by
  simpa [eligibleUnderArticle28, qualifyingDonation] using h

example : eligibleUnderArticle28 (fun _ _ => true) (.body true)
    .donor .preferentialTreatment = true := by decide

example : eligibleUnderArticle28 (fun _ _ => true) (.blood false)
    .relative .courtesy = false := by decide

example : eligibleUnderArticle28 (fun _ _ => true) (.organ true)
    .other .courtesy = false := by decide

example : eligibleUnderArticle28 (fun _ _ => false) (.humanTissue true)
    .donor .preferentialTreatment = false := by decide

end LocalLaw.«广东省».«清远市».«清远市文明行为促进条例».Extra28
