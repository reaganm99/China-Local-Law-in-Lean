import Std

/- 《梅州市文明行为促进条例》
梅州市人民代表大会常务委员会 · 索引公布日 2022-10-13，施行日 2022-11-01
https://flk.npc.gov.cn/detail?id=ff808181842c283a01843655b7f92ab3
-/

namespace LocalLaw.«广东省».«梅州市».«梅州市文明行为促进条例»

/- 原文
第十条　任何单位和个人有权对不文明行为进行劝阻，并可以通过电话、信件、网络等方式向12345政务服务便民热线或者有关部门举报、投诉，对国家机关及其工作人员不履行文明行为促进工作职责的情况予以投诉、反映。
市、县级人民政府有关部门应当建立健全不文明行为的投诉、举报、监督机制，畅通反馈渠道，并对投诉人、举报人的个人信息予以保密。
-/

/- 第二款个人信息保密。市县有关部门应对投诉人或举报人的个人信息保密。 -/
def identityConfidentiality (responsibleDepartment complainant reporter : Bool) : Bool :=
  responsibleDepartment && (complainant || reporter)

theorem identityConfidentialityRule (reporter : Bool) : identityConfidentiality true true reporter = true := by
  simp [identityConfidentiality]

example : identityConfidentiality true false true = true := by decide
example : identityConfidentiality true false false = false := by decide

/- 原文
第十三条　在遵循公共场所文明礼仪方面，自觉遵守下列规定：
（一）着装整洁得体，不大声喧哗，言行举止文明有礼；
（二）等候服务时依次排队，有序礼让，遵守公共场所的文明引导要求；
（三）在观看演出、比赛等活动时，服从现场管理，文明喝彩助威，禁止乱扔垃圾，遵守场馆关于拍照、录音、录像以及闪光灯使用的规定；
（四）遇到突发事件时，服从指挥，配合应急处置；
（五）开展建设施工、健身、娱乐、经营、宣传、销售、庆典、教学等生产生活活动时，应当遵守噪声污染、大气污染、水污染防治等法律法规有关规定，遵守公共场所管理者有关活动区域、时段、音量等规定，合理使用场地以及设施设备，避免噪声、大气污染、水污染等影响他人；
（六）在公共场所控制电子设备外放音量；
（七）其他公共场所文明行为规范。
-/

/- 第二项等候服务。公共场所等候服务时应依次排队、有序礼让并遵守文明引导。 -/
def serviceQueueConduct (queued yielding guided : Bool) : Bool :=
  queued && yielding && guided

theorem serviceQueueConductRule (queued guided : Bool) : serviceQueueConduct queued false guided = false := by
  simp [serviceQueueConduct]

example : serviceQueueConduct true true true = true := by decide
example : serviceQueueConduct true false true = false := by decide

/- 原文
第十六条　在维护社区公共文明方面，自觉遵守下列规定:
（一）邻里之间和睦相处，通过合法合理的途径解决纠纷；
（二）爱护公共物业和其他公用设施设备，遵守物业管理规约；
（三）不得违法搭建建筑物、构筑物；
（四）禁止从建筑物、构筑物中向外抛掷物品；
（五）按照规划的区域，有序停放车辆，电动车辆应当在指定位置充电，保持消防通道、无障碍通道和其他公共通道畅通；不在公共通道、楼梯间、屋顶、架空层等公共空间堆放物品；
（六）文明饲养宠物，依法进行疫病检疫免疫，不得随意遗弃宠物；遛狗应当使用牵引绳，为犬只佩戴口嚼或者嘴套，主动避让行人，及时清理其排泄物；
（七）应当在规定时间进行装修、装饰活动，遵守噪声管理有关规定，不得影响他人；开展健身、娱乐、经营等活动以及使用家用电器、乐器等设备时，应当控制音量或者采取其他有效措施，防止噪声污染；
（八）家长履行监护职责，约束管教未成年人骑车追逐等不安全行为；
（九）其他维护社区和谐的文明行为规范。
-/

/- 第七项装修装饰。社区装修装饰应符合规定时间及噪声管理规定，并且不得影响他人。 -/
def renovationConduct (designatedTime followsNoiseRules disturbsOthers : Bool) : Bool :=
  designatedTime && followsNoiseRules && !disturbsOthers

theorem renovationConductRule (time rules : Bool) : renovationConduct time rules true = false := by
  simp [renovationConduct]

example : renovationConduct true true false = true := by decide
example : renovationConduct true true true = false := by decide

/- 原文
第十七条　在维护乡村文明方面，自觉遵守下列规定：
（一）遵守村规民约，培育文明乡风、淳朴民风；
（二）保护乡村历史、传统风貌，保护古树、古民居等乡村人文和自然资源；
（三）从事农事活动不得影响他人正常生产生活，不得违法违规占用公路堆放物品或者晾晒稻谷等农产品；
（四）不得违法建造、改建建筑物、构筑物；
（五）采取回收利用或者其他防止污染环境的措施处置废弃农用薄膜、农药包装废弃物等农业固体废物；
（六）按规定圈养家禽家畜，应当及时收集、贮存、利用或者处置畜禽养殖过程中产生的畜禽粪污等废弃物，防止恶臭和养殖废弃物渗出、泄漏；
（七）在农村道路驾驶车辆时按照规定控制车速，文明会车，谨慎超车，避让行人和畜禽；
（八）其他维护乡村和谐的文明行为规范。
-/

/- 第五项农业固体废物。废弃农膜和农药包装等农业固废采用回收利用或其他防污染措施处置。 -/
def agriculturalWasteDisposal (agriculturalSolidWaste recycled otherwisePreventsPollution : Bool) : Bool :=
  agriculturalSolidWaste && (recycled || otherwisePreventsPollution)

theorem agriculturalWasteDisposalRule (otherPrevention : Bool) : agriculturalWasteDisposal true true otherPrevention = true := by
  simp [agriculturalWasteDisposal]

example : agriculturalWasteDisposal true false true = true := by decide
example : agriculturalWasteDisposal true false false = false := by decide

end LocalLaw.«广东省».«梅州市».«梅州市文明行为促进条例»


/- 《梅州市文明行为促进条例》
梅州市人民代表大会常务委员会 · 索引公布日 2022-10-13，施行日 2022-11-01
https://flk.npc.gov.cn/detail?id=ff808181842c283a01843655b7f92ab3
-/

namespace LocalLaw.«广东省».«梅州市».«梅州市文明行为促进条例».Extra25

/- 原文
第二十五条　在传承红色基因方面，倡导下列行为：
（一）宣传、弘扬英雄烈士的事迹和精神，讲好苏区故事；
（二）参加红色教育、红色宣传和红色旅游；
（三）主动向有关部门提供、捐献红色文史资料或者红色文物；
（四）其他红色基因传承行为。
-/

/- 红色基因传承行为倡导。将三项列举行为及符合红色基因传承性质的其他行为纳入倡导范围。 -/
inductive HeritageConduct where
  | promoteMartyrsAndTellSovietAreaStories
  | participateInRedEducationPublicityOrTourism
  | offerOrDonateRedHistoricalMaterialsOrRelics
  | other (transmitsRedHeritage : Bool)

def heritageEncouraged : HeritageConduct → Bool
  | .promoteMartyrsAndTellSovietAreaStories
  | .participateInRedEducationPublicityOrTourism
  | .offerOrDonateRedHistoricalMaterialsOrRelics => true
  | .other transmitsRedHeritage => transmitsRedHeritage

theorem redMaterialsEncouraged :
    heritageEncouraged .offerOrDonateRedHistoricalMaterialsOrRelics = true := rfl

example : heritageEncouraged (.other true) = true := rfl
example : heritageEncouraged (.other false) = false := rfl

end LocalLaw.«广东省».«梅州市».«梅州市文明行为促进条例».Extra25
