import Std

/- 《遵义市海龙屯保护条例》
遵义市人民代表大会常务委员会 · 索引公布日 2018-04-16，施行日 2018-07-01
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101636310fa742e12
-/

namespace LocalLaw.«贵州省».«遵义市».«遵义市海龙屯保护条例»

/- 原文
第二条　海龙屯保护以及在海龙屯保护区域内从事游览、考察等及其相关管理活动，应当遵守本条例。
本条例所称海龙屯（古籍文本和文物本体相关碑刻称龙岩囤，民间约定俗成称海龙囤）是指列入《世界遗产名录》和全国重点文物保护单位的古播州杨氏土司军事防御城堡遗址，主要包括城防设施、行政及生活设施、手工业设施、交通设施以及水井遗迹等。
海龙屯保护区域包括保护范围（即面积160.42公顷的遗产区）和建设控制地带（即面积1127.79公顷的缓冲区），具体范围以国家文物局审核、省人民政府批准的海龙屯保护管理规划确定的界线为准。
-/

/- 海龙屯保护区域及活动。保护海龙屯本身，或者在经批准规划划定的遗产区或缓冲区内从事相关活动，适用条例。 -/
def hailongtunScope (protecting heritage buffer relatedActivity : Bool) : Bool := protecting || ((heritage || buffer) && relatedActivity)

theorem hailongtunScopeTest : hailongtunScope false false true true = true := by decide

example : hailongtunScope false false true true = true := by decide
example : hailongtunScope false false false true = false := by decide

/- 原文
第二十二条　海龙屯保护范围内禁止进行可能影响海龙屯本体及其环境安全性、完整性的活动，不得进行爆破、钻探、挖掘等作业。因保护需要进行爆破、钻探、挖掘等作业的，应当采取保护措施并依照程序报请批准后实施。
-/

/- 遗产区一般活动禁令。遗产区内禁止可能影响本体及其环境安全性或完整性的活动。 -/
def heritageIntegrityBan (heritage threatensSafety threatensIntegrity : Bool) : Bool := heritage && (threatensSafety || threatensIntegrity)

theorem heritageIntegrityBanTest : heritageIntegrityBan true false true = true := by decide

example : heritageIntegrityBan true false true = true := by decide
example : heritageIntegrityBan false false true = false := by decide

/- 原文
第二十八条　海龙屯建设控制地带内，禁止下列行为：
1.  盗伐、滥伐林木；
2.  将林地改为非林地；
3.  侵占河道、污染水体；
4.  开山、采石、采矿、取土；
（五）生产爆炸性、易燃性、放射性、毒害性、腐蚀性物品；
（六）损坏旅游、交通、供水、供电、消防、污染防治等基础设施；
（七）法律法规禁止的其他行为。
-/

/- 建设控制地带的水体保护。建设控制地带禁止侵占河道或污染水体。 -/
def bufferWaterBan (buffer encroachment pollution : Bool) : Bool := buffer && (encroachment || pollution)

theorem bufferWaterBanTest : bufferWaterBan true true false = true := by decide

example : bufferWaterBan true true false = true := by decide
example : bufferWaterBan true false false = false := by decide

/- 原文
第二十九条　海龙屯保护范围内，除适用本条例第二十八条规定外，还禁止下列行为：
（一）设置户外商业广告；
（二）猎捕、采集动植物资源；
（三）建坟、立碑、打井、修渠；
（四）野炊、烧灰、烧炭、烧窑等野外违规用火；
（五）经营、运输或者储存爆炸性、易燃性、放射性、毒害性、腐蚀性物品；
（六）刻划、涂污、张贴、攀爬或者以其他形式损坏文物；
（七）损坏文物保护设施、监测设施和展示设施;
（八）法律法规禁止的其他行为。
-/

/- 遗产区户外商业广告。保护范围内禁止设置户外商业广告。 -/
def heritageAdvertisingBan (heritage outdoor commercial placed : Bool) : Bool := heritage && outdoor && commercial && placed

theorem heritageAdvertisingBanTest : heritageAdvertisingBan true true true true = true := by decide

example : heritageAdvertisingBan true true true true = true := by decide
example : heritageAdvertisingBan true true false true = false := by decide

/- 原文
第三十八条　违反本条例第二十九条规定的，由海龙屯管理机构按照下列规定予以处罚：
1.  建坟、立碑、打井、修渠的，责令停止违法行为，可以并处2000元以上1万元以下罚款；
（二）野炊、烧灰、烧炭、烧窑等野外违规用火以及非法猎捕、采集动植物资源的，责令停止违法行为，可以并处2000元以上1万元以下罚款；
（三）刻划、涂污、张贴、攀爬或者以其他形式损坏文物尚不严重的，予以警告，可以并处200元以下罚款；情节较重尚不构成犯罪的，处2000元以上1万元以下罚款；
（四）损坏文物保护设施、监测设施、展示设施的，予以警告，可以并处200元以下罚款；情节严重的，处2000元以上1万元以下罚款。
-/

/- 损坏保护设施的罚款。损坏保护、监测或展示设施，非严重时可并处二百元以下罚款，严重时处二千元至一万元罚款。 -/
def heritageFacilityFine (serious : Bool) (yuan : Nat) : Bool := if serious then decide (2000 ≤ yuan ∧ yuan ≤ 10000) else decide (0 < yuan ∧ yuan ≤ 200)

theorem heritageFacilityFineTest : heritageFacilityFine true 2000 = true := by decide

example : heritageFacilityFine true 2000 = true := by decide
example : heritageFacilityFine true 1999 = false := by decide

/- 原文
第四十条　违反本条例规定，造成海龙屯文物本体和设施破坏、损毁、灭失的，依法承担民事责任；构成违反治安管理行为的，由公安机关依法给予治安管理处罚。
-/

/- 文物本体及设施的民事责任。违反条例且造成文物本体或设施破坏、损毁、灭失的，依法承担民事责任。 -/
def heritageCivilLiability (violation damage destruction loss : Bool) : Bool := violation && (damage || destruction || loss)

theorem heritageCivilLiabilityTest : heritageCivilLiability true false false true = true := by decide

example : heritageCivilLiability true false false true = true := by decide
example : heritageCivilLiability false false false true = false := by decide

end LocalLaw.«贵州省».«遵义市».«遵义市海龙屯保护条例»
