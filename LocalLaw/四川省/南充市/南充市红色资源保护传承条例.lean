import Std

/- 《南充市红色资源保护传承条例》
南充市人民代表大会常务委员会 · 索引公布日 2022-12-05，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b3f596e3f60
-/

namespace LocalLaw.«四川省».«南充市».«南充市红色资源保护传承条例»

/- 原文
第三条　本条例所称红色资源，是指五四运动以来，中国共产党领导各族人民在新民主主义革命时期、社会主义革命和建设时期、改革开放和社会主义现代化建设新时期、中国特色社会主义新时代所形成的具有历史价值、纪念意义、教育意义的下列物质资源和精神资源：
（一）重要机构、重要会议、重要事件、重要战斗的旧址、遗址、遗迹，重大工程及其设施等；
（二）重要人物和具有重要影响力的英雄烈士的出生地、故居、旧居、活动地、殉难地等；
（三）烈士陵园、烈士墓、烈士骨灰堂、烈士英名墙、纪念堂馆、纪念碑亭、纪念塔祠、纪念塑像、纪念广场等设施；
（四）与（一）（二）（三）项红色资源相关的代表性实物；
（五）重要文件、报刊、著作、手（文）稿、标语、口述历史、回忆录等资料档案；
（六）在不同历史时期形成的激发爱党爱国热情、坚定理想信念、激励斗争奋斗、促进创新创造的代表性精神资源；
（七）其他具有代表性的红色资源。
-/

/- 时间、形成背景与资源类别。五四运动以来在中国共产党领导各族人民的历史进程中形成、具有规定价值和意义且属于列举类别的资源纳入定义 -/
inductive ResourceKind where
  | site | personSite | memorial | representativeObject | archive | spiritual | otherRepresentative
def redResource (_ : ResourceKind) (sinceMayFourth led historical memorial educational : Bool) : Bool :=
  sinceMayFourth && led && historical && memorial && educational
theorem outsideLeadershipIsExcluded (kind : ResourceKind) (s h m e : Bool) :
    redResource kind s false h m e = false := by cases s <;> rfl
example : redResource .archive true true true true true = true := rfl
example : redResource .memorial false true true true true = false := rfl

/- 原文
第十四条　对存在坍塌、损毁和灭失等危险情况的红色物质资源应当进行抢救性保护。
对老党员、老干部、老战士等革命前辈的口述历史、回忆录等，应当抢救性录制、收集和保存。
-/

/- 抢救性保护及口述资料保存。面临坍塌、损毁或灭失等危险的物质资源应抢救，革命前辈口述历史等应抢救性录制、收集和保存 -/
def rescueDuties (endangeredMaterial revolutionaryOralRecord : Bool) : Bool × Bool :=
  (endangeredMaterial, revolutionaryOralRecord)
theorem oralPreservationIndependentOfPhysicalRisk (risk : Bool) :
    (rescueDuties risk true).2 = true := rfl
example : rescueDuties true true = (true, true) := rfl
example : rescueDuties false false = (false, false) := rfl

/- 原文
第十五条　对属于本条例第三条（一）（二）（三）项的红色资源并列入红色资源名录的，实行下列保护措施：
（一）建立健全安全防护和消防管理制度，落实防火、防盗、防雷、防水、防损坏等保护措施；
（二）开展日常巡查、保养维护、监测评估，发现违法活动、险情或者隐患，立即向相关部门报告，并及时采取相应控制措施；
（三）保持原有风貌和历史格局；
（四）保持庄严肃穆的氛围和整洁的环境；
（五）不得擅自改建、扩建、迁移、拆除；
（六）其他有利于保护的措施。
-/

/- 前三类入录资源的风貌、环境及变更限制。前三类入录资源应保持原有风貌和历史格局、保持庄严整洁，不得擅自改建、扩建、迁移或拆除 -/
def sitePreservationCompliant (firstThree listed style layout solemn clean unauthorizedChange : Bool) : Bool :=
  !(firstThree && listed) || (style && layout && solemn && clean && !unauthorizedChange)
theorem listedSitesRejectUnauthorizedChanges (s l m c : Bool) :
    sitePreservationCompliant true true s l m c true = false := by
  simp [sitePreservationCompliant]
example : sitePreservationCompliant true true true true true true false = true := rfl
example : sitePreservationCompliant true true true false true true false = false := rfl

/- 原文
第十八条　对属于本条例第三条（四）（五）项的红色资源并列入红色资源名录的，根据红色资源不同的属性，制定相应的保护管理制度，实行下列保护措施：
（一）配备确保安全的防火、防盗、防尘、防潮、防光、防高温、防有害生物、防有害气体的条件和设施；
（二）合理配备适应现代化管理的技术设备；
（三）对出现霉烂、虫蛀、破损、字迹褪变等问题的文献资料，以及出现粘连、发黄、褪色、磁化等问题的声像资料，及时采取有效措施进行抢救和保护；
（四）对零散的红色物质资源依法实行集中保护管理；
（五）其他有利于保护的措施。
-/

/- 入录实物与资料的分类管理。第四、五项入录资源按属性设立管理制度，零散物质资源依法集中保护管理 -/
def archiveManagementCompliant (fourthOrFifth listed tailoredPolicy scattered centralized : Bool) : Bool :=
  !(fourthOrFifth && listed) || (tailoredPolicy && (!scattered || centralized))
theorem centralizationDoesNotReplacePolicy (scattered : Bool) :
    archiveManagementCompliant true true false scattered true = false := rfl
example : archiveManagementCompliant true true true true true = true := rfl
example : archiveManagementCompliant true true true true false = false := rfl

/- 原文
第十九条　对属于本条例第三条（六）（七）项的红色精神资源，禁止下列歪曲、丑化、亵渎、否定的行为：
（一）故意破坏红色精神资源完整性；
（二）在公共场所、互联网或者利用广播电视、电影、出版物等，发表与红色精神资源内涵不一致的侮辱、诽谤言论；
（三）以戏谑、娱乐等为目的对红色精神资源作品进行改编；
（四）篡改、戏说讲解内容；
（五）用于或者变相用于商标、商业广告；
（六）其他歪曲、丑化、亵渎、否定红色精神资源的行为。
-/

/- 红色精神资源商业使用与内容篡改。属于第六、七项的红色精神资源不得用于或变相用于商标及商业广告，也不得篡改、戏说讲解内容 -/
def spiritualUseProhibited (covered trademark advertising falsifiedNarration : Bool) : Bool :=
  covered && (trademark || advertising || falsifiedNarration)
theorem advertisingAloneIsProhibited : spiritualUseProhibited true false true false = true := rfl
example : spiritualUseProhibited true true false false = true := rfl
example : spiritualUseProhibited false false true true = false := rfl

end LocalLaw.«四川省».«南充市».«南充市红色资源保护传承条例»
