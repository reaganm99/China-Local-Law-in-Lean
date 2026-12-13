import Std

/- 《桂林市石刻保护条例》
桂林市人民代表大会常务委员会 · 索引公布日 2017-01-01
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824f4e2674c
-/

namespace LocalLaw.«广西壮族自治区».«桂林市».«桂林市石刻保护条例»

/- 原文
第十二条　在经公布为文物保护单位的石刻的保护范围内，不得进行与石刻保护无关的建设工程或者爆破、钻探、挖掘等作业。因特殊情况需要在保护范围内进行其他建设工程或者爆破、钻探、挖掘等作业的，应当依法获得批准，并保证石刻安全。
-/

/- 与保护无关的建设工程。文物保护单位石刻的保护范围内，其他建设工程须有特殊需要、法定批准及安全保障。 -/
def constructionCompliantRule (protectedScope specialNeed approved safe : Bool) : Bool :=
  !protectedScope || (specialNeed && approved && safe)
theorem constructionCompliant (safe : Bool) : constructionCompliantRule true true false safe = false := by
  cases safe <;> rfl
example : constructionCompliantRule true true true true = true := by decide
example : constructionCompliantRule true true false true = false := by decide

/- 原文
第十九条　因自然因素造成石刻所在山体开裂、剥落以及出现危及石刻安全的危岩体等情况，石刻所在地的文物行政主管部门应当采取紧急措施，进行抢救性保护。
自然风化严重、濒临损毁的石刻，市、县级文物保护管理机构应当进行抢救性保护。
无法实施原址保护的石刻，应当迁移至文物行政主管部门指定的国有收藏单位收藏。
-/

/- 紧急抢救保护触发情形。自然因素造成所列山体险情，或石刻严重风化并濒临损毁，分别触发本条对应机构的抢救保护。 -/
def rescueTriggeredRule (naturalTerrainThreat severeWeatheringNearLoss : Bool) : Bool :=
  naturalTerrainThreat || severeWeatheringNearLoss
theorem rescueTriggered (severeWeatheringNearLoss : Bool) : rescueTriggeredRule true severeWeatheringNearLoss = true := by
  rfl
example : rescueTriggeredRule false true = true := by decide
example : rescueTriggeredRule false false = false := by decide

/- 原文
第二十三条　市、县级文物保护管理机构应当同有关科研单位和组织交流、合作，开展石刻风化防治、病害防治、裂隙治理、摩崖石刻展示效果等方面的科学研究。
-/

/- 科研交流与合作主体。市级或县级文物保护管理机构承担与相关科研单位和组织开展交流合作的职责。 -/
def researchCooperationRule (cityInstitution countyInstitution : Bool) : Bool :=
  cityInstitution || countyInstitution
theorem researchCooperation (countyInstitution : Bool) : researchCooperationRule true countyInstitution = true := by
  rfl
example : researchCooperationRule false true = true := by decide
example : researchCooperationRule false false = false := by decide

/- 原文
第二十八条　对石刻保护和管理工作中有下列事迹的单位、组织和个人，依法给予奖励：
（一）长期从事石刻保护管理工作成绩突出的；
（二）在石刻及其科学保护技术的研究、应用中成绩突出的；
（三）与损毁、破坏、盗窃石刻等违法犯罪行为作斗争表现突出的；
（四）在自然灾害和突发事件中抢救、保护石刻有突出贡献的；
（五）在石刻发掘发现工作中表现突出的；
（六）将个人收藏的具有重要价值的石刻捐献给国家的；
（七）对石刻保护和管理作出其他突出贡献的。
-/

/- 奖励条件的两种情形。突出参与灾害或突发事件中的石刻抢救保护，或向国家捐献具有重要价值的个人收藏石刻，均属于法定奖励事迹。 -/
def rewardGroundRule (outstandingEmergencyRescue donatedImportantPersonalCollection : Bool) : Bool :=
  outstandingEmergencyRescue || donatedImportantPersonalCollection
theorem rewardGround (donatedImportantPersonalCollection : Bool) : rewardGroundRule true donatedImportantPersonalCollection = true := by
  rfl
example : rewardGroundRule false true = true := by decide
example : rewardGroundRule false false = false := by decide

/- 原文
第三十一条　在经公布为文物保护单位的石刻的保护范围内禁止实施下列行为：
（一）毁坏林木；
（二）葬坟、建窑、开矿、取土、取水、开山、采石、采砂；
（三）修建破坏石刻历史文化风貌的建筑物、构筑物以及其他设施；
（四）擅自新刻造像、符号及文字；
（五）涂污、移动、损毁石刻保护设施；
（六）倾倒、堆放垃圾或者存放易燃、易爆、有毒、有腐蚀性等危害石刻安全的物品；
（七）燃放烟花爆竹;
（八）焚烧香烛纸钱；
（九）开展餐饮、烧烤、商品销售等经营活动；
（十）设置广告、灯箱，乱拉乱搭电线电缆；
（十一）其他危害石刻安全或者环境的行为。
-/

/- 保护范围内的经营活动。在文物保护单位石刻保护范围内开展餐饮、烧烤或商品销售等经营活动属于禁止行为。 -/
def commercialActivityProhibitedRule (protectedScope listedBusiness : Bool) : Bool :=
  protectedScope && listedBusiness
theorem commercialActivityProhibited (protectedScope : Bool) : commercialActivityProhibitedRule protectedScope false = false := by
  cases protectedScope <;> rfl
example : commercialActivityProhibitedRule true true = true := by decide
example : commercialActivityProhibitedRule true false = false := by decide

/- 原文
第三十四条　市、县级文物保护管理机构对石刻及其科学保护技术的研究成果，以及由其提供资料制作的有关出版物、音像制品等，依法享有知识产权。
-/

/- 知识产权客体。市、县级管理机构的石刻保护研究成果及用其资料制作的相关出版物、音像制品等依法属于本条所列知识产权客体。 -/
def heritageIPRule (eligibleInstitution researchResult workFromMaterials : Bool) : Bool :=
  eligibleInstitution && (researchResult || workFromMaterials)
theorem heritageIP (workFromMaterials : Bool) : heritageIPRule true true workFromMaterials = true := by
  rfl
example : heritageIPRule true false true = true := by decide
example : heritageIPRule false true true = false := by decide

/- 原文
第四十三条　国家机关及其工作人员有下列行为之一，对负有责任的主管人员和其他直接责任人员依法给予行政处分：
(一)违反本条例第十二条规定，擅自批准在保护范围内进行建设工程或者进行爆破、钻探、挖掘等作业的;
(二)违反本条例第十三条规定，同意、批准在建设控制地带内进行危及石刻安全、破坏石刻历史风貌的建设工程的；
(三)违反本条例第十九条规定，未及时采取抢救措施的；
(四)违反本条例第二十条规定，擅自批准对石刻进行复制、拓印的;
(五)违反本条例第二十一条规定，不履行或者不正确履行巡查、监测职责，对石刻安全隐患未及时采取控制措施的；
(六)违反本条例第二十二条第一款、第二十五条、第二十九条第二款规定，不履行或者不正确履行石刻登记公布职责的；
(七)违反本条例第二十九条第一款规定，不移交依法查扣、追缴的石刻的；
（八）发现本条例规定的违法行为不予查处的；
（九）其他滥用职权、玩忽职守、徇私舞弊等，造成严重后果的。
-/

/- 登记公布违法行为的行政处分。未履行或不正确履行石刻登记公布职责时，对负有责任的主管人员和其他直接责任人员依法处分。 -/
def disciplineForRegistrationFailureRule (registrationFailure responsiblePerson : Bool) : Bool :=
  registrationFailure && responsiblePerson
theorem disciplineForRegistrationFailure (registrationFailure : Bool) : disciplineForRegistrationFailureRule registrationFailure false = false := by
  cases registrationFailure <;> rfl
example : disciplineForRegistrationFailureRule true true = true := by decide
example : disciplineForRegistrationFailureRule true false = false := by decide

end LocalLaw.«广西壮族自治区».«桂林市».«桂林市石刻保护条例»
