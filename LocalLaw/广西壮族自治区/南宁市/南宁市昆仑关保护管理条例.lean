import Std

/- 《南宁市昆仑关保护管理条例》
南宁市人民代表大会常务委员会 · 索引公布日 2021-08-06，施行日 2021-08-06
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017baef2ca353c9b
-/

namespace LocalLaw.«广西壮族自治区».«南宁市».«南宁市昆仑关保护管理条例»

/- 原文
第一条　为了加强昆仑关的保护管理，传承昆仑关军事历史文化，弘扬爱国主义精神，根据有关法律、法规，结合本市实际，制定本条例。
-/

/- 立法目的。加强保护管理并传承昆仑关历史文化。 -/
def passConservationGoals (management heritage : Bool) : Bool := management && heritage

theorem managementAloneInsufficient (m : Bool) : passConservationGoals m false = false := by cases m <;> rfl

example : passConservationGoals true true = true := by decide

example : passConservationGoals true false = false := by decide

/- 原文
第二条　本条例所称昆仑关，是指以国务院核定公布的昆仑关战役旧址为核心，由昆仑山、抵宝山、之堪山、大象山、草帽山等山体围合而成的区域，以及国防教育基地、旅游配套服务区，总面积112.66公顷。其中，昆仑关战役旧址保护范围及其建设控制地带为重点保护区，其余为一般保护区。
昆仑关外设保护控制区，由公秀山、罗伞山、石牛岭、人形山、石人山等山体围合而成，面积1477.34公顷。
昆仑关分区保护的具体范围见附图。
-/

/- 重点保护区划分。旧址保护范围及其建设控制地带属于重点保护区。 -/
def keyProtectionZone (siteProtection constructionControl : Bool) : Bool := siteProtection || constructionControl

theorem siteControlBeltIsKeyZone (s : Bool) : keyProtectionZone s true = true := by cases s <;> rfl

example : keyProtectionZone false true = true := by decide

example : keyProtectionZone false false = false := by decide

/- 原文
第十三条　重点保护区的保护和建设等各项管理活动，适用《中华人民共和国文物保护法》等法律、法规的规定。
-/

/- 重点保护区文物管理适法。重点保护区的保护、建设等管理活动适用文物保护法等规定。 -/
def heritageManagementRules (keyZone : Bool) (activity : Nat) : Bool := keyZone && (activity == 1 || activity == 2)
-- 1 表示保护管理，2 表示建设管理。

theorem constructionManagementCovered  : heritageManagementRules true 2 = true := by decide

example : heritageManagementRules true 1 = true := by decide

example : heritageManagementRules false 2 = false := by decide

/- 原文
第二十五条　保护控制区内禁止储存爆炸、易燃、放射性、毒害性、腐蚀性物品，禁止建设与昆仑关保护功能定位不符、污染环境的项目。
-/

/- 保护控制区建设项目。禁止在保护控制区建设污染环境的项目。 -/
def pollutingProjectBan (inControlZone polluting : Bool) : Bool := inControlZone && polluting

theorem pollutingProjectProhibited  : pollutingProjectBan true true = true := by decide

example : pollutingProjectBan true true = true := by decide

example : pollutingProjectBan false true = false := by decide

/- 原文
第三十一条　违反本条例第二十二条规定的，由昆仑关管理机构责令改正，并按下列规定进行处罚：
（一）在建（构）筑物、公用设施、树木等上乱张贴、乱涂写、乱刻画、乱悬挂的，没收与违法行为有关的物品，处五十元以上五百元以下罚款；指使他人涂写、刻画、张贴、悬挂的，按对违法行为人的罚款数额的五倍予以罚款；
（二）随地吐痰、便溺，乱扔垃圾和废弃物，情节轻微的，给予警告；情节严重的，处五十元以上五百元以下罚款。
-/

/- 严重乱扔垃圾罚款。就情节严重的乱扔垃圾情形检验罚款是否位于五十元至五百元闭区间。 -/
def seriousLitterFine (amount : Nat) : Bool := decide (50 ≤ amount ∧ amount ≤ 500)

theorem litterFineIncludesMaximum  : seriousLitterFine 500 = true := by decide

example : seriousLitterFine 50 = true := by decide

example : seriousLitterFine 501 = false := by decide

end LocalLaw.«广西壮族自治区».«南宁市».«南宁市昆仑关保护管理条例»
