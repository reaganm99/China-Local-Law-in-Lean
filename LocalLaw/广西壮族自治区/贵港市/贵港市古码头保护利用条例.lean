import Std

/- 《贵港市古码头保护利用条例》
贵港市人民代表大会常务委员会 · 索引公布日 2023-04-11，施行日 2023-05-01
https://flk.npc.gov.cn/detail?id=ff80818187c296200187f0934c5f7983
-/

namespace LocalLaw.«广西壮族自治区».«贵港市».«贵港市古码头保护利用条例»

/- 原文
第三条　本条例所称的古码头，是指本市行政区域内具有保护价值，能够反映历史风貌和地方特色的码头，包括：
（一）桂平市的北江码头、清风楼码头、大关码头、四清码头、太平街口码头、南木圩码头、大湟江码头、石咀码头、社步码头、白沙旧圩码头、白沙人渡码头、大湾塘码头、下湾猪花码头;
（二）平南县的大安古码头、武林码头、丹竹码头、白马墟西堂码头、上渡旧街将军码头、思界三圣宫码头、思旺旧圩码头、同和大旺圩码头;
（三）港北区的武乐江头码头、大东码头遗址;
（四）港南区的南江古码头、南江村鸡仓码头、瓦塘香江码头、东津渡口码头;
（五）覃塘区的大岭刘公圩旧码头。
古码头伴生历史文化遗存主要包括纳入古码头保护范围内的会馆、庙宇、碑刻、牌坊、古桥、古道、古城墙、古塔等建（构）筑物。
-/

/- 古码头定义。本市码头具有保护价值且能反映历史风貌和地方特色，方满足本条概括定义。 -/
def historicWharfDefinition (withinCity preservationValue historicCharacter localCharacter : Bool) : Bool :=
  withinCity && preservationValue && historicCharacter && localCharacter

theorem historicWharfDefinitionPositive : historicWharfDefinition true true true true = true := by decide

example : historicWharfDefinition true true true true = true := by decide
example : historicWharfDefinition true true false true = false := by decide

/- 原文
第四条　本条例第三条规定以外的码头，符合下列条件之一的，可以确定为古码头，纳入本条例保护和管理。
（一）能够体现本市码头历史文化、某一特定时期经济社会建设成就；
（二）与重要历史事件、历史名人相关联，具有纪念、教育等历史文化意义；
（三）代表一定时期建筑设计风格和艺术特征；
（四）建筑材料、结构、施工工艺代表一定时期的建造科学与技术或者代表了传统建造技艺的传承；
（五）在一定地域内具有标志性或者象征性，具有群体心理认同感。
-/

/- 增列资格。第三条所列以外的码头具备本条五类条件之一，即可确定为古码头。 -/
def wharfDesignationEligible (unlisted historicAchievements commemorative artistic construction symbolic : Bool) : Bool :=
  unlisted && (historicAchievements || commemorative || artistic || construction || symbolic)

theorem wharfDesignationEligiblePositive : wharfDesignationEligible true false false false true false = true := by decide

example : wharfDesignationEligible true false false false true false = true := by decide
example : wharfDesignationEligible true false false false false false = false := by decide

/- 原文
第十四条　对保护名录中尚未核定公布为不可移动文物的古码头，市、县（市、区）文化旅游行政主管部门应当适时组织评估，并视其历史、艺术、科学价值，依法登记为文物保护点并予以公布；符合文物保护单位条件的，依法报相应级别的人民政府予以公布。
-/

/- 评估触发。保护名录中尚未核定公布为不可移动文物的古码头，应适时组织评估。 -/
def wharfAssessmentRequired (listed publishedAsImmovable : Bool) : Bool :=
  listed && !publishedAsImmovable

theorem wharfAssessmentRequiredPositive : wharfAssessmentRequired true false = true := by decide

example : wharfAssessmentRequired true false = true := by decide
example : wharfAssessmentRequired true true = false := by decide

/- 原文
第二十条　古码头保护范围内不得进行与古码头保护利用无关的建设工程或者爆破、钻探、挖掘等作业。因特殊情况需要进行上述作业的，应当符合古码头保护规划，建设单位除按照法定程序报批外，还应当同时制定古码头保护方案。有关部门在审批时，应当事先征求同级文化旅游行政主管部门的意见。
-/

/- 无关建设工程例外程序。保护范围内确因特殊情况需要进行无关建设工程时，须符合规划、依法报批、制定保护方案，审批前征求文旅部门意见。 -/
def wharfConstructionException (special conforms approved protectionPlan consulted : Bool) : Bool :=
  special && conforms && approved && protectionPlan && consulted

theorem wharfConstructionExceptionPositive : wharfConstructionException true true true true true = true := by decide

example : wharfConstructionException true true true true true = true := by decide
example : wharfConstructionException true true true false true = false := by decide

end LocalLaw.«广西壮族自治区».«贵港市».«贵港市古码头保护利用条例»
