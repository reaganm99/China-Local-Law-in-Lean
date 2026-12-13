import Std

/- 《吴忠市文明行为促进条例》
吴忠市人民代表大会常务委员会 · 索引公布日 2019-10-09，施行日 2019-11-01
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e00a17b7c527e
-/

namespace LocalLaw.«宁夏回族自治区».«吴忠市».«吴忠市文明行为促进条例»

/- 原文
第十三条　公民应当遵守以下公共卫生行为规范:
（一）参与人居环境治理，维护公共场所卫生，不随地吐痰、便溺，不乱扔烟头、杂物，不在禁止吸烟的区域吸烟；
（二）分类投放生活垃圾，不随意抛撒、倾倒或者堆放生活垃圾；
（三）在公共信息栏内张贴广告、宣传品等，不乱涂乱画；
（四）饲养信鸽、宠物或者其他家禽家畜符合相关规定，不影响他人生活和环境卫生；
（五）携带犬只外出拴束牵领，做好安全防护，及时清理犬只粪便；
（六）文明如厕，保持公共厕所清洁、卫生。
-/

/- 生活垃圾分类投放。生活垃圾应分类投放，且不得随意抛撒、倾倒或者堆放。 -/
def wasteConductCompliant (sorted arbitraryDisposal : Bool) : Bool := sorted && !arbitraryDisposal
theorem wasteConductCompliant_holds : wasteConductCompliant true false := by decide
example : wasteConductCompliant true false := by decide
example : ¬ (wasteConductCompliant true true) := by decide

/- 原文
第十八条　公民应当遵守以下网络自律行为规范：
（一）传播正能量，不造谣、不传谣、不信谣，不登录不良网站，不浏览、不下载、不散布有害信息；
（二）尊重他人隐私，不泄露他人信息或者擅自发布他人照片、视频等；
（三）文明互动，理性表达，不利用网络攻击、侮辱或者诽谤他人；
（四）防止网络沉迷和网络成瘾，抵制和防范网络赌博、诈骗等行为。
-/

/- 发布他人照片、视频的网络行为。未经允许发布他人照片或视频落入第二项的禁止范围。 -/
def unauthorizedMediaProhibited (postedOthersMedia authorized : Bool) : Bool := postedOthersMedia && !authorized
theorem unauthorizedMediaProhibited_holds : unauthorizedMediaProhibited true false := by decide
example : unauthorizedMediaProhibited true false := by decide
example : ¬ (unauthorizedMediaProhibited true true) := by decide

/- 原文
第十九条　公民应当重视家庭教育，培育、传承良好家风、家训，倡导以下行为：
（一）家庭成员相互扶助，和睦相处，互尊互爱；
（二）孝老爱亲，关爱老人，鼓励精神抚慰；
（三）男女平等，预防和制止家庭暴力；
（四）重视子女教育，培养未成年人健康成长；
（五）勤劳致富，自强自立；
（六）崇尚科学，文明祭祀，抵制封建迷信及其他低俗活动；
（七）予以倡导的其他行为。
-/

/- 列举的家庭行为。条文第二项鼓励对老人给予精神抚慰。 -/
def elderComfortEncouraged (comfort elder : Bool) : Bool := comfort && elder
theorem elderComfortEncouraged_holds : elderComfortEncouraged true true := by decide
example : elderComfortEncouraged true true := by decide
example : ¬ (elderComfortEncouraged false true) := by decide

/- 原文
第二十条　公民应当爱护生态环境，践行简约适度、绿色低碳的生活方式，倡导以下行为：
（一）低碳出行，优先选择步行、骑行或者乘坐公共交通工具；
（二）节约资源，适度使用水、电、油、气、暖等；
（三）珍惜粮食，按需点餐，提倡"光盘行动"；
（四）绿色消费，抵制过度包装，鼓励废旧利用、循环使用；
（五）使用清洁能源，减少使用化学洗涤剂和化肥农药；
（六）减少产生生活垃圾，养成随手捡拾垃圾习惯；
（七）义务植树，遵守禁牧规定，爱护草原植被；
（八）保护野生动植物及其栖息地；
（九）予以倡导的其他行为。
-/

/- 低碳出行优先方式。步行、骑行或乘坐公共交通工具属于第一项列举的优先出行方式。 -/
def explicitPreferredTravel (walk bicycle publicTransport : Bool) : Bool := walk || bicycle || publicTransport
theorem explicitPreferredTravel_holds : explicitPreferredTravel false false true := by decide
example : explicitPreferredTravel false false true := by decide
example : ¬ (explicitPreferredTravel false false false) := by decide

/- 原文
第二十一条　鼓励和倡导以下行为：
（一）志愿服务，乐善好施，参与扶贫济困、扶老救孤、恤病助残、助医助学、应急救援、生态保护、环境卫生、社区治理、法律服务、赛会服务和社会慈善等公益活动；
（二）见义勇为，抵制违法行为，对危害社会行为及时报告有关部门，主动为社会正义行为澄清事实；
（三）拾金不昧，捡到财物主动交还失主或者交付有关部门；
（四）紧急救助，为需要急救的人员拨打呼救电话或者提供其他帮助；
（五）移风易俗，勤俭节约，破除陈规陋习；
（六）热爱劳动，尊重他人劳动以及劳动成果；
（七）除害防病，参与爱国卫生运动；
（八）全民健身，参加健康有益的文体活动；
（九）全民阅读，参与书香社会建设；
（十）弘扬正气，对文明行为给予赞许，以适当方式劝导、纠正、制止不文明行为；
（十一）予以鼓励和倡导的其他行为。
-/

/- 拾得财物的交付方式。拾得人可主动交还失主或交付有关部门，均属于第三项倡导的行为。 -/
def returnOfFoundPropertyEncouraged (found returnedToOwner handedToAuthority : Bool) : Bool := found && (returnedToOwner || handedToAuthority)
theorem returnOfFoundPropertyEncouraged_holds : returnOfFoundPropertyEncouraged true false true := by decide
example : returnOfFoundPropertyEncouraged true false true := by decide
example : ¬ (returnOfFoundPropertyEncouraged true false false) := by decide

/- 原文
第四十一条　违反本条例第十三条第一项、第五项规定，在禁止吸烟区域吸烟、携带犬只外出未拴束牵领或者未清理犬只粪便的，责令改正，拒不改正的，处五十元罚款。
-/

/- 责令改正和五十元罚款。列举行为触发责令改正，拒不改正时罚五十元。 -/
def fiftyYuanFineApplies (smokedInProhibitedArea dogUnleashed dogWasteNotCleaned refusal : Bool) : Bool := (smokedInProhibitedArea || dogUnleashed || dogWasteNotCleaned) && refusal
theorem fiftyYuanFineApplies_holds : fiftyYuanFineApplies true false false true := by decide
example : fiftyYuanFineApplies true false false true := by decide
example : ¬ (fiftyYuanFineApplies true false false false) := by decide

end LocalLaw.«宁夏回族自治区».«吴忠市».«吴忠市文明行为促进条例»
