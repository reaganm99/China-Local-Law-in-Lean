import Std

/- 《崇左市左江花山岩画文化景观保护条例》
崇左市人民代表大会 · 索引公布日 2018-04-16，施行日 2018-07-15
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd016653485ad1036c
-/

namespace LocalLaw.«广西壮族自治区».«崇左市».«崇左市左江花山岩画文化景观保护条例»

/- 原文
第二条　左江花山岩画文化景观的保护、管理和利用等活动，适用本条例。
左江花山岩画文化景观保护区域包括分布在宁明县、龙州县、江州区、扶绥县的左江及其支流明江的38个岩画点以及与其共同构成文化景观的山体、河流、台地等环境要素。其区域范围分为遗产区和缓冲区，具体范围见附件一、附件二。
-/

/- 区域及活动。遗产区和缓冲区的保护、管理或利用活动适用本条例。 -/
def landscapeScope (heritage buffer protection management use : Bool) : Bool := (heritage || buffer) && (protection || management || use)
theorem landscapeScopeRule (p m u : Bool) : landscapeScope false false p m u = false := by simp [landscapeScope]
example : landscapeScope false true false true false = true := by decide
example : landscapeScope true false false false false = false := by decide

/- 原文
第十一条　市、县级人民政府应当加强对左江花山岩画文化景观保护区域内森林资源的保护，采取封山育林、退耕还林、植树种草以及预防火灾、防治病虫害等措施恢复和培育森林植被，并建立相应的生态补偿机制，具体补偿办法由市人民政府另行规定。
-/

/- 森林资源行政职责。市县级政府保护森林资源、恢复培育植被并建立生态补偿机制。 -/
def forestDuties (forestProtected restoration compensation : Bool) : Bool := forestProtected && restoration && compensation
theorem forestDutiesRule (p r : Bool) : forestDuties p r false = false := by simp [forestDuties]
example : forestDuties true true true = true := by decide
example : forestDuties true true false = false := by decide

/- 原文
第十七条　在遗产区内，不得进行其他建设工程或者爆破、钻探、挖掘等作业。但是，因文物保护、小型展示等特殊情况需要进行其他建设工程或者爆破、钻探、挖掘等作业的，应当依法履行审批手续。
缓冲区内的建设项目，其设计方案应当征求保护管理机构意见，并依法履行审批手续。
-/

/- 建设审批。遗产区其他建设须有特殊需要并依法审批，缓冲区建设方案须征求意见并依法审批。 -/
def constructionApproval (heritage specialNeed consulted approved : Bool) : Bool := approved && ((heritage && specialNeed) || (!heritage && consulted))
theorem constructionApprovalRule (s c : Bool) : constructionApproval false s c true = c := by simp [constructionApproval]
example : constructionApproval true true false true = true := by decide
example : constructionApproval false true false true = false := by decide

/- 原文
第二十六条　市、县级人民政府对影响左江花山岩画文化景观环境安全的项目和设施，应当依法整治，消除安全隐患。
-/

/- 项目设施整治。项目设施影响景观环境安全时依法整治并消除隐患。 -/
def rectification (impact remediated hazardRemoved : Bool) : Bool := !impact || (remediated && hazardRemoved)
theorem rectificationRule (r : Bool) : rectification true r false = false := by simp [rectification]
example : rectification true true true = true := by decide
example : rectification true true false = false := by decide

/- 原文
第三十一条　违反本条例第十五条第三项规定，违法排放污染物或者在坡岸倾倒、堆放垃圾、丢弃废弃物等污染环境的，依照《中华人民共和国水污染防治法》的规定予以处罚。
-/

/- 污染处罚转致。触及第十五条第三项且有违法排放或污染环境的岸坡弃废行为时转致水污染防治法。 -/
def waterReferral (itemViolation illegalDischarge pollutingWaste : Bool) : Bool := itemViolation && (illegalDischarge || pollutingWaste)
theorem waterReferralRule (d w : Bool) : waterReferral false d w = false := by simp [waterReferral]
example : waterReferral true false true = true := by decide
example : waterReferral true false false = false := by decide

/- 原文
第三十五条　违反本条例第十六条第四项规定，规模化养殖畜禽的，依照《畜禽规模养殖污染防治条例》的规定予以处罚。
-/

/- 养殖处罚转致。违反第十六条第四项而规模化养殖畜禽的，适用相应污染防治条例处罚。 -/
def livestockReferral (itemViolation largeScaleLivestock : Bool) : Bool := itemViolation && largeScaleLivestock
theorem livestockReferralRule (v : Bool) : livestockReferral v false = false := by simp [livestockReferral]
example : livestockReferral true true = true := by decide
example : livestockReferral false true = false := by decide

end LocalLaw.«广西壮族自治区».«崇左市».«崇左市左江花山岩画文化景观保护条例»
