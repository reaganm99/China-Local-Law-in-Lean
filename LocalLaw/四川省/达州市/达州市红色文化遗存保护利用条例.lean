import Std

/- 《达州市红色文化遗存保护利用条例》
达州市人民代表大会常务委员会 · 索引公布日 2021-09-30，施行日 2021-11-01
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d755912b61d08
-/

namespace LocalLaw.«四川省».«达州市».«达州市红色文化遗存保护利用条例»

/- 原文
第三条　本条例所称红色文化遗存，是指新民主主义革命时期以来中国共产党团结带领各族人民进行的重要历史活动的遗址、遗迹和实物。主要包括：
（一）重要机构、重要会议的旧址和代表性实物；
（二）与重要事件和重大战斗有关的遗址、遗迹和代表性实物；
（三）重要人物的故居、旧居、活动地、墓地及其遗物；
（四）具有重要影响的烈士事迹发生地、故居、旧居、活动地、墓地及其遗物；
（五）反映革命历史、革命精神的石刻标语、墨书、手稿、口述以及其他重要文献资料和代表性实物；
（六）其他与红色文化相关的具有代表性的遗址、遗迹和实物。
-/

/- 红色文化遗存范围。以历史时期、历史活动联系及遗存形式为基本识别条件 -/
inductive HeritageForm where
  | site | trace | object

def redHeritageInScope (withinHistoricalPeriod linkedToCoveredActivity : Bool)
    (_form : HeritageForm) : Bool :=
  withinHistoricalPeriod && linkedToCoveredActivity
theorem historicalActivityLinkRequired (withinHistoricalPeriod : Bool) (form : HeritageForm) :
    redHeritageInScope withinHistoricalPeriod false form = false := by
  cases withinHistoricalPeriod <;> rfl
example : redHeritageInScope true true .trace = true := by decide
example : redHeritageInScope true false .site = false := by decide

/- 原文
第十七条　在不可移动红色文化遗存的保护范围内，禁止下列行为：
（一）擅自进行工程建设或者爆破、钻探、挖掘等作业；
（二）采矿、采石、开荒、挖砂、砍伐、取土等破坏地形地貌的活动；
（三）建坟、建窑；
（四）生产、储存或者使用易燃、易爆、易腐蚀物品；
（五）其他危害、破坏遗存的行为。
因特殊情况需要在不可移动红色文化遗存保护范围内进行工程建设或者爆破、钻探、挖掘等作业的，应当依法履行报批手续或者征求有关部门意见，并不得破坏红色文化遗存的历史风貌。
-/

/- 不可移动遗存保护范围。模型覆盖保护范围内禁止建坟、建窑两项 -/
def tombOrKilnProhibited (withinProtectedArea buildsTomb buildsKiln : Bool) : Bool :=
  withinProtectedArea && (buildsTomb || buildsKiln)
theorem tombConstructionProhibitedInHeritageArea (buildsKiln : Bool) :
    tombOrKilnProhibited true true buildsKiln = true := by rfl
example : tombOrKilnProhibited true false true = true := by decide
example : tombOrKilnProhibited false true true = false := by decide

end LocalLaw.«四川省».«达州市».«达州市红色文化遗存保护利用条例»
