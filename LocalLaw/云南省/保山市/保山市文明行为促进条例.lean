import Std

/- 《保山市文明行为促进条例》
保山市人民代表大会常务委员会 · 索引公布日 2022-12-08，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff808181844232f701857a85c9ae65f0
-/

namespace LocalLaw.«云南省».«保山市».«保山市文明行为促进条例»

/- 原文
第三条　文明行为促进工作坚持党委领导、政府主导、部门负责、社会共建、全民参与的原则。
-/

/- 工作原则。党委领导、政府主导、部门负责、社会共建、全民参与。 -/
def principles (party government departments community participation : Bool) : Bool :=
  party && government && departments && community && participation

theorem principlesHolds : principles true true true true true = true := by decide

example : principles true true true true true = true := by decide
example : principles true true true true false = false := by decide

/- 原文
第九条　倡导和遵守下列维护公共秩序的行为：
（一）言行举止得体，不大声喧哗、争吵谩骂、使用低俗语言；
（二）等候服务时，依次排队，相互礼让；
（三）乘坐公共交通工具时，有序先下后上，主动为老、弱、病、残、孕、幼及其他有需要的乘客让座；
（四）乘坐厢式电梯先出后进，上下楼梯靠右行走；
（五）开展娱乐、集会、健身、宣传等活动，不影响他人正常学习、工作和生活；
（六）着装整洁，不在公共场所赤膊、袒露；
（七）观看展览、电影、演出、竞赛等，遵守场馆管理规定；
（八）维护管线安全，不私拉乱接电线、网线；
（九）遇到突发事件，服从现场指挥，配合应急处置，不聚集围观。
-/

/- 公共秩序。核对言行、排队、公交、电梯楼梯、活动、着装、场馆、管线与应急秩序。 -/
def publicOrder (courtesy queue transit elevators activities attire venue wiring emergency : Bool) : Bool :=
  courtesy && queue && transit && elevators && activities && attire && venue && wiring && emergency

theorem publicOrderHolds : publicOrder true true true true true true true true true = true := by decide

example : publicOrder true true true true true true true true true = true := by decide
example : publicOrder true false true true true true true true true = false := by decide

/- 原文
第十条　倡导和遵守下列维护公共卫生的行为：
（一）在公共场所咳嗽、打喷嚏时遮掩口鼻，患有流行性、传染性等呼吸道疾病时佩戴口罩；
（二）爱护环境，不随地吐痰、便溺，不乱扔烟蒂、果皮、纸屑、包装袋等废弃物，不随意刻画、涂写、喷绘、张贴广告和宣传品；
（三）文明如厕，保持公共厕所卫生；
（四）保持车辆车体清洁；
（五）不在室内公共场所、工作场所或者公共交通工具内及其他非吸烟区域吸烟，在非禁止吸烟场所吸烟时合理避开他人；
（六）爱护公共卫生设施、设备。
-/

/- 公共卫生。核对环境、公厕、车辆车体、吸烟区域及卫生设施行为。 -/
def cleanliness (environment toilets vehicles smoking facilities : Bool) : Bool :=
  environment && toilets && vehicles && smoking && facilities

theorem cleanlinessHolds : cleanliness true true true true true = true := by decide

example : cleanliness true true true true true = true := by decide
example : cleanliness true true true false true = false := by decide

/- 原文
第十一条　倡导和遵守下列保护生态环境的行为：
（一）节约使用水、电、油、气等资源；
（二）减少垃圾生成，按照规定分类投放垃圾；
（三）爱护山、水、林、田、湖、草、沙等生态环境，维护河道、湖泊、水库、塘坝、沟渠干净整洁，积极参加义务植树、养绿护绿等活动；
（四）按照规定处理废气、废水、废渣等污染物；
（五）开展户外运动、郊游踏青、野外宿营、野炊等活动,爱护自然环境，自行清理产生的垃圾；
（六）爱护野生植物及其生长环境；
（七）爱护野生动物资源及其栖息地生态；
（八）爱护公共绿地的树木、花草。
-/

/- 生态环境。涵盖节约、垃圾分类、环境维护、污染物、户外垃圾、动植物及公共绿地。 -/
def ecology (saving sorting maintaining disposal outdoor plants animals greenery : Bool) : Bool :=
  saving && sorting && maintaining && disposal && outdoor && plants && animals && greenery

theorem ecologyHolds : ecology true true true true true true true true = true := by decide

example : ecology true true true true true true true true = true := by decide
example : ecology true false true true true true true true = false := by decide

/- 原文
第十二条　倡导和遵守下列安全出行行为：
（一）机动车、非机动车、行人各行其道，遵守交通信号，不闯红灯，不抢黄灯，行人不横穿马路、翻越或者倚坐道路隔离设施；
（二）驾驶车辆时，不抽烟、接打手持电话和观看电视，不往车窗外抛物，文明使用车灯，不乱鸣喇叭和随意变更车道，礼让行人和特种车辆，通过积水、泥泞、易扬尘等路段减速慢行；
（三）驾乘汽车系好安全带，驾乘摩托车、电动车佩戴安全头盔；
（四）按照规定指向标识停放车辆，在指定位置充电；
（五）不以摆放物品、设置地桩等方式霸占公共停车位；
（六）爱惜和规范使用互联网租赁车辆，不损毁、污染和乱停乱放。
-/

/- 安全出行。涵盖道路秩序、驾驶、乘车防护、停车充电、公共车位和租赁车辆。 -/
def travel (road driving protection parking spaces rental : Bool) : Bool :=
  road && driving && protection && parking && spaces && rental

theorem travelHolds : travel true true true true true true = true := by decide

example : travel true true true true true true = true := by decide
example : travel true true false true true true = false := by decide

/- 原文
第十三条　倡导和遵守下列网络使用行为：
（一）文明办网、用网、上网；
（二）抵制编造、传播虚假和低俗、庸俗、媚俗等不良信息；
（三）保守网络用户居住地、身份和通讯等个人信息秘密；
（四）尊重他人名誉、荣誉、隐私、知识产权等合法权益；
（五）文明互动，理性表达，拒绝网络暴力，不以发布、传播图文视频信息等方式侮辱、诽谤他人；
（六）抵制网络谣言，不造谣、信谣、传谣。
-/

/- 网络使用。涵盖文明办网用网、抵制不良信息、保守秘密、尊重权益、文明互动与抵制网络谣言。 -/
def online (civil content secrecy rights interaction rumors : Bool) : Bool :=
  civil && content && secrecy && rights && interaction && rumors

theorem onlineHolds : online true true true true true true = true := by decide

example : online true true true true true true = true := by decide
example : online true true false true true true = false := by decide

/- 原文
第十五条　倡导和遵守下列维护医疗秩序的行为：
（一）遵守医疗规范；
（二）配合医护人员开展诊疗活动；
（三）恪守医德，尊重患者，规范诊疗，保护患者个人隐私；
（四）通过合法途径解决医患纠纷。
-/

/- 患者隐私和纠纷解决。保护患者隐私，并依法定途径处理医患纠纷。 -/
def patientRights (privacy lawfulDispute : Bool) : Bool :=
  privacy && lawfulDispute

theorem patientRightsHolds : patientRights true true = true := by decide

example : patientRights true true = true := by decide
example : patientRights false true = false := by decide

/- 原文
第十八条　倡导和遵守下列乡风文明行为：
（一）邻里和谐互助，维护乡风良俗,遵守村规民约，通过合法途径解决矛盾纠纷；
（二）爱护传统民居，传承和发扬优秀乡土文化；
（三）崇尚科学，自觉抵制封建迷信；
（四）节俭办理婚丧祭贺、节庆等事宜，抵制索要高价彩礼、铺张浪费、恶俗闹婚、薄养厚葬等陋习；
（五）保持村庄、房前屋后、庭院和室内卫生整洁;
（六）爱护公共活动场地和设施设备，保持村庄道路畅通；
（七）规范圈养家畜家禽，及时清理处置畜禽粪便、污水；
（八）按照规定处置农药、兽药、化肥包装物、农用塑料薄膜等农业生产废弃物。
-/

/- 乡风文明。涵盖邻里村约、民居文化、崇尚科学、节俭、卫生、设施道路、圈养及农业废弃物管理。 -/
def village (neighbors culture science frugal clean facilities livestock waste : Bool) : Bool :=
  neighbors && culture && science && frugal && clean && facilities && livestock && waste

theorem villageHolds : village true true true true true true true true = true := by decide

example : village true true true true true true true true = true := by decide
example : village true true true true true false true true = false := by decide

/- 原文
第十九条　倡导和遵守下列社区文明行为：
（一）遵守市民公约，履行居民公约，依法依规处理矛盾纠纷；
（二）保持公共走道、楼梯畅通；
（三）在阳台、屋顶摆放、吊挂物品，应当避免影响公共安全和市容环境；
（四）装修装饰房屋或者居家开展健身、娱乐等活动，应当采取有效防范措施，避免干扰其他居民正常生活；
（五）爱护公共消防设施、器材，保持疏散通道、安全出口、消防通道通畅；
（六）爱护社区公用设施、设备。
-/

/- 社区文明。涵盖公约及纠纷处理、走道、安全摆放、不扰民、消防设施通道和公用设施。 -/
def community (covenants passages safePlacement quiet fire facilities : Bool) : Bool :=
  covenants && passages && safePlacement && quiet && fire && facilities

theorem communityHolds : community true true true true true true = true := by decide

example : community true true true true true true = true := by decide
example : community true false true true true true = false := by decide

/- 原文
第二十条　倡导和遵守下列用餐行为：
（一）推行分餐制，使用公筷公勺；
（二）按需点餐，适量取餐，提倡"光盘行动"；
（三）文明饮酒，拒绝赌酒、斗酒、酗酒。
-/

/- 用餐行为。涵盖分餐公筷、适量点餐以及文明饮酒。 -/
def dining (serving portions drinking : Bool) : Bool :=
  serving && portions && drinking

theorem diningHolds : dining true true true = true := by decide

example : dining true true true = true := by decide
example : dining true false true = false := by decide

/- 原文
第二十一条　倡导和遵守下列养宠行为：
（一）饲养宠物，应当采取安全、卫生措施；
（二）定期为宠物接种疫苗；
（三）出户遛犬用束犬链（绳）牵领，及时清理宠物粪便；
（四）善待宠物，不遗弃、虐待宠物和乱扔宠物尸体。
-/

/- 养宠行为。核对卫生安全、出户牵犬与清理粪便、善待宠物。 -/
def pets (safe outdoors leash cleanup humane : Bool) : Bool :=
  safe && (!outdoors || (leash && cleanup)) && humane

theorem petsHolds : pets true true true true true = true := by decide

example : pets true true true true true = true := by decide
example : pets true true false true true = false := by decide

/- 原文
第二十二条　倡导和遵守下列社会互助行为：
（一）关爱特殊群体，积极参与扶老、助残、救孤、济困、助学、赈灾、医疗救助等慈善和公益活动；
（二）参与社会治理、环境保护、应急救助、社区建设等志愿服务活动；
（三）见义勇为，尊重和关爱见义勇为人员及其亲属；
（四）无偿献血，自愿捐献造血干细胞或者遗体、人体组织和器官，尊重和保护捐献人的捐献意愿、捐献行为和人格尊严。
-/

/- 社会互助。涵盖慈善公益、志愿服务、见义勇为及尊重捐献意愿、行为和人格尊严。 -/
def mutualAid (charity volunteering courage dignity : Bool) : Bool :=
  charity && volunteering && courage && dignity

theorem mutualAidHolds : mutualAid true true true true = true := by decide

example : mutualAid true true true true = true := by decide
example : mutualAid true true false true = false := by decide

/- 原文
第三十条　对违反本条例规定的行为，依照有关法律、法规规定予以处罚。
-/

/- 处罚衔接。违反规定的行为依有关法律法规处罚。 -/
def penalty (violation applicableLaw : Bool) : Bool :=
  violation && applicableLaw

theorem penaltyHolds : penalty true true = true := by decide

example : penalty true true = true := by decide
example : penalty true false = false := by decide

/- 原文
第三十一条　采取威胁、侮辱、殴打等方式打击报复劝阻人、举报人、投诉人，或者妨碍、阻挠执法人员依法执行公务的，由公安机关依照《中华人民共和国治安管理处罚法》有关规定予以处罚。
-/

/- 治安处罚。打击报复受保护人员或妨碍依法执行公务，由公安机关依治安管理处罚法处理。 -/
def policeReferral (reprisal protectedPerson obstruct lawfulDuty police applicable : Bool) : Bool :=
  ((reprisal && protectedPerson) || (obstruct && lawfulDuty)) && police && applicable

theorem policeReferralHolds : policeReferral false false true true true true = true := by decide

example : policeReferral false false true true true true = true := by decide
example : policeReferral true false false true true true = false := by decide

end LocalLaw.«云南省».«保山市».«保山市文明行为促进条例»
