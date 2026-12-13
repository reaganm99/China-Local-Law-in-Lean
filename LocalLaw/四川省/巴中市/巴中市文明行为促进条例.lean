import Std

/- 《巴中市文明行为促进条例》
巴中市人民代表大会常务委员会 · 索引公布日 2020-06-17，施行日 2020-08-01
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173506a50a01db8
-/

namespace LocalLaw.«四川省».«巴中市».«巴中市文明行为促进条例»

/- 原文
第七条　每月最后一日为本市新时代文明实践推动日。
-/

/- 推动日。识别已经给定当月末日的日期是否为推动日。 -/
def isPromotionDay (day lastDay : Nat) : Bool :=
  decide (0 < lastDay) && (day == lastDay)

theorem onLastDay (lastDay : Nat) (h : 0 < lastDay) :
    isPromotionDay lastDay lastDay = true := by simp [isPromotionDay, h]
example : isPromotionDay 29 29 = true := by decide
example : isPromotionDay 28 29 = false := by decide

/- 原文
第十条　在生产生活中应当珍惜生态环境资源，维护公共环境整洁卫生，遵守下列规定：
（一）不乱扔烟蒂、纸屑、果皮、包装物等废弃物，对生活垃圾进行分类、定点投放；
（二）不随意排放、倾倒、泼洒污水；
（三）不在露天场所或者垃圾收集容器内焚烧秸秆、树叶、垃圾或者其他废弃物，不在禁止区域、禁止时段露天烧烤、燃放烟花爆竹；
（四）不在城镇建（构）筑物临街外墙面晾晒、吊挂影响市容市貌的物品。
-/

/- 生活垃圾。不得乱扔，生活垃圾应分类定点投放。 -/
def properlyDisposesWasteRule (litter sorts designated : Bool) : Bool := !litter && sorts && designated

theorem properlyDisposesWaste : properlyDisposesWasteRule false true true = true := by decide
example : properlyDisposesWasteRule false true true = true := by decide
example : properlyDisposesWasteRule false true false = false := by decide

/- 原文
第十一条　在日常生活中应当养成健康生活习惯，维护公共卫生安全，遵守下列规定：
（一）不随地吐痰、吐口香糖，不随地便溺；
（二）不在禁止吸烟的场所吸烟；
（三）就餐时使用公筷公勺，有条件的实行分餐制；
（四）患有或者疑似患有流行性感冒等传染性呼吸系统疾病时佩戴口罩，咳嗽、打喷嚏使用纸巾、手帕、肘袖等遮住口鼻并避免对着他人；
（五）患有或者疑似患有传染病、携带或者可能携带有病原时，配合相关检验、隔离、观察、治疗等措施，如实提供有关情况；
（六）不违法猎捕野生动物，不违法买卖野生动物及其制品，不滥食野生动物。
-/

/- 公共卫生文明习惯。在公共环境中不得随地吐痰、吐口香糖、便溺，禁止吸烟的场所不得吸烟。 -/
def followsPublicConductRule (spits gum relieves smokingBanned smokes : Bool) : Bool := !(spits || gum || relieves || (smokingBanned && smokes))

theorem followsPublicConduct : followsPublicConductRule false false false true false = true := by decide
example : followsPublicConductRule false false false true false = true := by decide
example : followsPublicConductRule false false false true true = false := by decide

/- 原文
第十二条　在社区生活中应当遵守物业管理规定，维护社区公共秩序和环境整洁，遵守下列规定：
（一）不私拉乱接电力、通讯、燃气等管线；
（二）不占用、阻塞消防通道；
（三）不在城镇住宅区饲养家禽家畜；
（四）不从建（构）筑物内向外或者其他高空处抛掷物品；
（五）装饰装修按照规定时间和规范要求作业，不干扰居民正常生活。
-/

/- 装修与社区秩序。装修须遵守规定时间和规范，并避免干扰居民生活。 -/
def renovatesProperlyRule (scheduled compliant disturbs : Bool) : Bool := scheduled && compliant && !disturbs

theorem renovatesProperly : renovatesProperlyRule true true false = true := by decide
example : renovatesProperlyRule true true false = true := by decide
example : renovatesProperlyRule true true true = false := by decide

/- 原文
第十五条　祭祀祭扫活动应当摒弃陈规陋习，鼓励采用家庭追思、鲜花祭奠、清扫墓碑、网上祭奠等形式祭祀祭拜，并遵守下列规定：
（一）不在城市道路、广场、公园、绿地、居住小区等公共区域进行祭祀祭扫活动；
（二）不在山林、草地、风景区等野外焚烧或者燃放香蜡、纸钱、冥币、烟花爆竹等祭祀物品；
（三）不携带火种和易燃易爆物品进入林区，不焚烧树木、杂草、垃圾等物品。
-/

/- 公共区域祭扫。祭祀祭扫活动不得在所列公共区域进行。 -/
def publicMemorialProhibitedRule (memorial listedPublicArea : Bool) : Bool := memorial && listedPublicArea

theorem publicMemorialProhibited : publicMemorialProhibitedRule true true = true := by decide
example : publicMemorialProhibitedRule true true = true := by decide
example : publicMemorialProhibitedRule true false = false := by decide

/- 原文
第十八条　在医疗服务场所应当保持安静，尊重医务人员，配合开展诊疗活动，不侮辱、谩骂、威胁医务人员，不扰乱正常的医疗秩序，通过合法途径处理医疗纠纷。
-/

/- 医疗服务场所公共秩序。在场所内应保持安静、尊重人员，并通过合法途径处理纠纷。 -/
def maintainsServiceOrderRule (quiet respectful hasDispute lawfulChannel : Bool) : Bool := quiet && respectful && (!hasDispute || lawfulChannel)

theorem maintainsServiceOrder : maintainsServiceOrderRule true true true true = true := by decide
example : maintainsServiceOrderRule true true true true = true := by decide
example : maintainsServiceOrderRule true true true false = false := by decide

/- 原文
第十九条　使用互联网应当遵守网络行为规范，保守国家秘密，不编造、发布、传播虚假信息、低俗淫秽信息和损害他人合法权益的信息，不攻击、谩骂、侮辱、诽谤他人，尊重他人隐私和人格，维护网络安全和网络秩序。
-/

/- 互联网文明行为。禁止侮辱诽谤他人，并应尊重他人隐私和人格。 -/
def respectsOnlineRightsRule (insults defames respectsPrivacy respectsPersonality : Bool) : Bool := !(insults || defames) && respectsPrivacy && respectsPersonality

theorem respectsOnlineRights : respectsOnlineRightsRule false false true true = true := by decide
example : respectsOnlineRightsRule false false true true = true := by decide
example : respectsOnlineRightsRule false true true true = false := by decide

/- 原文
第二十四条　互联网租赁车辆运营者应当有序投放车辆，科学调度车辆，采用电子围栏等技术手段引导车辆租赁人规范停放车辆，及时清理违规停放、存在安全隐患和不能使用的车辆，维护车辆干净整洁。
-/

/- 共享车辆停放。运营者应引导规范停放并及时清理违规停放车辆。 -/
def managesRentalParkingRule (guides improperlyParked timelyRemoval : Bool) : Bool := guides && (!improperlyParked || timelyRemoval)

theorem managesRentalParking : managesRentalParkingRule true true true = true := by decide
example : managesRentalParkingRule true true true = true := by decide
example : managesRentalParkingRule true true false = false := by decide

/- 原文
第三十一条　市、县级精神文明建设委员会办事机构应当会同教育、民政、共青团、妇联、红十字会等单位依托全国志愿服务系统，建立完善志愿服务组织和志愿者的注册、记录、评价以及保障激励机制。
志愿服务组织和志愿者开展志愿服务活动，有关单位应当提供便利和必要的保障。城市社区、政务大厅、机场、车站、医院、景区景点、文化体育场馆等人员密集的公共服务场所应当建设（设置）志愿服务站（点），配备必要的急救药品、设备和便民设施并保证正常使用。
-/

/- 志愿服务制度。建立注册、记录、评价和保障激励机制。 -/
def establishesVolunteerMechanismsRule (register record evaluate support : Bool) : Bool := register && record && evaluate && support

theorem establishesVolunteerMechanisms : establishesVolunteerMechanismsRule true true true true = true := by decide
example : establishesVolunteerMechanismsRule true true true true = true := by decide
example : establishesVolunteerMechanismsRule true true true false = false := by decide

/- 原文
第三十四条　违反本条例规定，有下列行为之一不听公共场所管理人员劝阻的，由接到报警的公安机关责令改正；违反治安管理的，由公安机关依照《中华人民共和国治安管理处罚法》予以处罚：
（一）在公共场所赤膊；
（二）在公共场所争吵谩骂；
（三）在应当保持安静的场所大声喧哗；
（四）在公共场所等候服务强行插队；
（五）霸占、躺卧公共座椅；
（六）乘坐公共交通工具霸占他人座位。
-/

/- 责令改正。实施列举行为、不听公共场所管理人员劝阻并由公安机关接报，触发责令改正。 -/
def correctionTriggeredRule (listed ignoredWarning policeNotified : Bool) : Bool := listed && ignoredWarning && policeNotified

theorem correctionTriggered : correctionTriggeredRule true true true = true := by decide
example : correctionTriggeredRule true true true = true := by decide
example : correctionTriggeredRule true false true = false := by decide

/- 原文
第三十七条　本条例自2020年8月1日起施行。
PAGE
— 4 —
-/

/- 说明：原文施行日期。用原文日期比较，不判断现行效力。 -/
def reachesStart (ymd : Nat) : Bool := decide (20200801 ≤ ymd)

theorem onStartDate : reachesStart 20200801 = true := by decide
example : reachesStart 20200801 = true := by decide
example : reachesStart 20200731 = false := by decide

end LocalLaw.«四川省».«巴中市».«巴中市文明行为促进条例»
