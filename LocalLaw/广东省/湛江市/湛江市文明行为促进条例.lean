import Std

/- 《湛江市文明行为促进条例》
湛江市人民代表大会常务委员会 · 索引公布日 2022-12-05，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533d36c671caf
-/

namespace LocalLaw.«广东省».«湛江市».«湛江市文明行为促进条例»

/- 原文
第六条　公民应当热爱祖国，弘扬中华民族传统美德，不违背公序良俗，并遵守下列文明行为规范：
（一）弘扬家庭美德，家庭成员互相关爱、互相扶持，履行赡养、抚养、扶养义务；
（二）尊老爱幼，关爱残疾人；
（三）邻里之间互相尊重，守望相助，和睦相处；
（四）遵守市民公约、居民公约、村规民约，树立文明新风；
（五）维护网络安全，遵守网络秩序，不编造、发布、传播虚假信息或者违法信息，自觉抵制网络谣言、色情、暴力等有害信息；
（六）遵守道路交通秩序，安全文明出行；
（七）遵守劳动纪律和工作制度，恪守职业道德；
（八）拥军优属，尊敬道德模范；
（九）尊师重教，关爱学生；
（十）文明就医，尊重和理解医护人员，遵守医疗机构管理制度，通过合法途径解决医疗纠纷；
（十一）遵守公共秩序，注重公共礼仪，维护公共卫生，爱护公共设施；
（十二）强化公共卫生安全意识，遵守有关疫情防控的法律法规，患有传染病或者与传染病患者密切接触的，依法配合相关检验检疫、隔离治疗、健康管理等措施，如实提供有关情况；
（十三）植树造林，保护森林；
（十四）遵守旅游文明行为规范，尊重当地风俗习惯、文化传统和宗教信仰；
（十五）爱护文物古迹，传承和弘扬优秀传统文化；
（十六）尊崇英雄烈士，保护烈士陵园、烈士故居等革命遗址，弘扬革命精神，赓续红色血脉；
（十七）爱护野生动物，保护珊瑚礁、红树林等自然资源，维护生物多样性；
（十八）遇到突发事件时，服从指挥，配合应急处置，有序疏散；
（十九）进行装修装饰作业、文化娱乐、体育锻炼等活动时，遵守作业、作息时间和环境噪声管理等有关规定；
（二十）依法分类投放生活垃圾，按规定处理体积较大的废弃物品；
（二十一）文明饲养宠物，避免干扰他人正常生活；依法为所养宠物接种疫苗；携带犬只或者其他具有攻击性、恐吓性的宠物外出，由成年人用牵引带牵领或者装入笼内，主动避让行人，即时清理动物粪便等排泄物；
（二十二）法律、法规确定的其他文明行为规范。
-/

/- 垃圾投放文明行为。生活垃圾依法分类投放，大件废弃物依规处理。 -/
def wasteConduct (sortedLawfully bulkyWasteHandledByRules : Bool) : Bool :=
  sortedLawfully && bulkyWasteHandledByRules

theorem wasteConduct_requires_bulkyWasteHandledByRules (sortedLawfully bulkyWasteHandledByRules : Bool)
    (h : wasteConduct sortedLawfully bulkyWasteHandledByRules = true) : bulkyWasteHandledByRules = true := by
  cases bulkyWasteHandledByRules <;> simp_all [wasteConduct]

example : wasteConduct true true = true := by decide
example : wasteConduct true false = false := by decide

/- 原文
第七条　提倡下列文明行为：
（一）着装整洁得体，言行文明有礼；
（二）文明用餐，适量点餐，节俭就餐，践行"光盘行动"，拒绝餐饮浪费，聚餐使用公筷公勺，讲究公共卫生；
（三）低碳、环保、绿色生活，自觉节约水、电、油、气等资源，主动选用绿色、节能产品，使用可降解制品，循环利用水资源；
（四）倡导绿色出行，优先选择步行或者公交车、共享交通工具等公共交通方式；
（五）移风易俗，文明节庆，婚丧嫁娶、年例等活动不大操大办、不铺张浪费，文明祭扫、厚养薄葬，实行节地生态安葬；
（六）保护乡村自然风貌，保持房前屋后卫生整洁，优化人居环境；
（七）行人遇机动车礼让时安全、快速通过；
（八）等候服务依次排队，有序礼让；
（九）文明乘坐公共交通工具，主动为老、弱、病、残、孕和怀抱婴儿的乘客让座；
（十）在室内公共场所、公共交通工具收看、收听视听资料时，佩戴耳机；
（十一）在非禁止吸烟场所内吸烟时注意避开他人；
（十二）其他有益于自然、社会、家庭和谐发展的行为。
-/

/- 公共场所耳机倡导。在室内公共场所或者公共交通工具上收看收听视听资料时，提倡佩戴耳机。 -/
def headphoneAdvice (indoorPublicPlace publicTransport playingMedia : Bool) : Bool :=
  (indoorPublicPlace || publicTransport) && playingMedia

theorem headphoneAdvice_requires_media (indoorPublicPlace publicTransport playingMedia : Bool)
    (h : headphoneAdvice indoorPublicPlace publicTransport playingMedia = true) : playingMedia = true := by
  cases playingMedia <;> simp_all [headphoneAdvice]

example : headphoneAdvice false true true = true := by decide
example : headphoneAdvice true false false = false := by decide

/- 原文
第八条　鼓励下列文明行为：
（一）采取适当的、与自身能力相适应的方式实施见义勇为；
（二）紧急救助；
（三）无偿献血和依法捐献人体细胞、人体组织、人体器官、遗体；
（四）扶老、救孤、助残、济困、赈灾、优抚、助学、医疗救助和关爱特殊群体等慈善公益活动；
（五）参与社区服务、赛会服务、文化教育、社会治理、生态环境保护等志愿服务活动；
（六）其他有益于社会文明和进步的行为。
-/

/- 鼓励志愿服务和公益活动。鼓励参与社区等志愿服务及所列慈善公益活动。 -/
def civicEncouragement (listedVolunteerService listedCharity : Bool) : Bool :=
  listedVolunteerService || listedCharity

theorem civicEncouragement_identifies_category (listedVolunteerService listedCharity : Bool)
    (h : civicEncouragement listedVolunteerService listedCharity = true) : listedVolunteerService = true ∨ listedCharity = true := by
  unfold civicEncouragement at h
  cases listedCharity <;> simp_all

example : civicEncouragement false true = true := by decide
example : civicEncouragement false false = false := by decide

/- 原文
第十条　市、县（市、区）人民政府及相关部门应当科学规划、合理布局，逐步完善下列公共设施的建设和管理：
（一）公共交通场站、航道、道路、桥梁、交通标志标线、交通信号灯、电子监控等交通设施；
（二）非机动车道、人行横道、过街天桥、绿化照明、停车泊位、充电桩、紧急避难场所、市政消火栓等市政设施；
（三）盲道、无障碍坡道、电梯等设施以及公共聚集场所的急救设施；
（四）公园、广场、社区、居民区等场所的休闲健身娱乐设施；
（五）公共厕所、垃圾分类投放箱，垃圾分类存放清运、雨污分流和污水收集处理系统等环卫设施；
（六）图书馆、博物馆、文化馆、美术馆、体育馆、影剧院、阅报栏等公共文化设施；
（七）居住小区、街道、楼宇、门牌等地名标识设施；
（八）社会主义核心价值观主题景观、文明行为引导标识和公益广告宣传设施；
（九）其他与文明行为促进工作相关的设施。
机场、车站、码头、高速公路服务区、政务大厅、医疗机构、大型商场、旅游景区、公园等公共场所的经营管理者，应当按照有关规定设置无障碍通道及"一米线"等文明引导标识；合理规划母婴室、第三卫生间以及卫生间男女厕位比例；配备公共饮水设备、爱心座椅、轮椅、自动体外除颤仪、急救药品等物品。
-/

/- 公共场所经营管理职责。相关经营管理者依规设无障碍通道和文明引导标识，并合理规划母婴室、第三卫生间和厕位比例。 -/
def publicPlacePlanning (accessiblePassages guidanceSigns nurseryPlanning accessibleFamilyToilet toiletRatioPlanned : Bool) : Bool :=
  accessiblePassages && guidanceSigns && nurseryPlanning && accessibleFamilyToilet && toiletRatioPlanned

theorem publicPlacePlanning_requires_toiletRatioPlanned (accessiblePassages guidanceSigns nurseryPlanning accessibleFamilyToilet toiletRatioPlanned : Bool)
    (h : publicPlacePlanning accessiblePassages guidanceSigns nurseryPlanning accessibleFamilyToilet toiletRatioPlanned = true) : toiletRatioPlanned = true := by
  cases toiletRatioPlanned <;> simp_all [publicPlacePlanning]

example : publicPlacePlanning true true true true true = true := by decide
example : publicPlacePlanning true false true true true = false := by decide

/- 原文
第十五条　本市对突出的不文明行为实行重点治理清单制度。市精神文明建设委员会办事机构应当根据本市文明行为促进工作的现状和目标，组织制定不文明行为重点治理清单并定期调整重点治理清单内容。清单的制定和调整应当经过征求公众意见等程序，报市精神文明建设委员会批准后向社会公布。
可以将下列行为列入不文明行为重点治理清单：
（一）行人闯红灯，跨越、倚坐道路隔离设施；
（二）非机动车闯红灯、逆向行驶，不按规定车道通行；
（三）驾驶机动车拨打接听手持电话、观看电视等妨碍安全驾驶的行为，违规鸣喇叭、使用灯光；
（四）向车外抛洒物品；
（五）车辆或者其他物品占用、堵塞、封闭疏散通道、安全出口、消防通道、无障碍通道；
（六）在建筑物的公共门厅、疏散通道、安全出口、楼梯间以及不符合消防安全条件的室内场所停放电动自行车、电动摩托车，或者为电动自行车、电动摩托车及其电池充电；携带电动自行车、电动摩托车及其电池进入电梯轿厢；
（七）从建筑物、构筑物内向外抛掷物品；
（八）违法搭建建筑物、构筑物，在城市市区内违规饲养家禽家畜；
（九）在城市建筑物、设施以及树木上涂写、刻画或者未经批准张挂、张贴宣传品等；
（十）在禁止吸烟场所吸烟；
（十一）在公共场所随地吐痰、便溺，乱扔果皮、纸屑和烟头等废弃物；
（十二）在禁止露天焚烧的区域焚烧秸秆、落叶、杂草、垃圾等产生烟尘污染的物质；
（十三）在禁止燃放烟花爆竹的区域、场所和时段燃放烟花爆竹；
（十四）非法猎捕、交易、运输和食用野生动物。
市、县（市、区）人民政府应当对列入重点治理清单的不文明行为建立健全综合整治工作机制和协调联动机制，组织有关部门开展重点监管、联合检查、联合执法，并定期向社会公开检查和治理情况。
-/

/- 重点治理清单公布程序。制定和调整重点治理清单须征求公众意见等，报市精神文明建设委员会批准后公布。 -/
def priorityListPublication (publicConsultation relevantProcedures committeeApproved publishedAfterApproval : Bool) : Bool :=
  publicConsultation && relevantProcedures && committeeApproved && publishedAfterApproval

theorem priorityListPublication_requires_publishedAfterApproval (publicConsultation relevantProcedures committeeApproved publishedAfterApproval : Bool)
    (h : priorityListPublication publicConsultation relevantProcedures committeeApproved publishedAfterApproval = true) : publishedAfterApproval = true := by
  cases publishedAfterApproval <;> simp_all [priorityListPublication]

example : priorityListPublication true true true true = true := by decide
example : priorityListPublication true true false true = false := by decide

end LocalLaw.«广东省».«湛江市».«湛江市文明行为促进条例»
