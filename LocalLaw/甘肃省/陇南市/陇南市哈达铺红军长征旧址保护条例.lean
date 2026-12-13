import Std

/- 《陇南市哈达铺红军长征旧址保护条例》
陇南市人民代表大会常务委员会 · 索引公布日 2023-04-07，施行日 2023-07-01
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187ee96cb2f7a1a
-/

namespace LocalLaw.«甘肃省».«陇南市».«陇南市哈达铺红军长征旧址保护条例»

/- 原文
第三条　哈达铺红军长征旧址保护的对象：
（一）哈达铺会议旧址毛泽东住室（义和昌药铺）、邮政代办所、红军干部会议旧址（关帝庙）、红二方面军总指挥部、红一方面军司令部等全国重点文物保护单位；
（二）红四方面军三十军军部旧址、哈达铺游击队司令部旧址、哈达铺苏维埃政府旧址等县级文物保护单位；
（三）哈达铺红军长征旧址所在的红军街；
（四）哈达铺红军长征纪念场馆及其藏品等；
（五）其他依法应当保护的对象。
-/

/- 适用的保护对象。纪念场馆及其藏品均是明列的保护对象。 -/
def isMemorialProtected (memorialVenue memorialCollection : Bool) : Bool :=
  memorialVenue || memorialCollection

theorem isMemorialProtectedRule (memorialVenue memorialCollection : Bool) :
    isMemorialProtected memorialVenue memorialCollection = (memorialVenue || memorialCollection) := by
  rfl

example : isMemorialProtected false true = true := by decide
example : isMemorialProtected false false = false := by decide

/- 原文
第五条　建立党委领导下的陇南市和宕昌县两级组织、宣传、党史研究、档案、发改、教育、公安、民政、财政、自然资源、住建、交通、退役军人事务管理、应急救援、市场监管等部门和机构为主要成员单位的联席会议机制，由联席会议负责统筹、协调和推动哈达铺红军长征旧址保护、传承利用工作，研究决定哈达铺红军长征旧址保护、传承利用的重大事项。
联席会议办事机构设在同级文物主管部门，具体负责联席会议的组织工作，推进落实哈达铺红军长征旧址保护、传承利用相关工作的综合协调、督促检查。
-/

/- 联席会议办事机构。联席会议办事机构设在同级文物主管部门。 -/
def isJointMeetingOfficeHost (heritageDepartment sameLevel : Bool) : Bool :=
  heritageDepartment && sameLevel

theorem isJointMeetingOfficeHostRule (heritageDepartment sameLevel : Bool) :
    isJointMeetingOfficeHost heritageDepartment sameLevel = (heritageDepartment && sameLevel) := by
  rfl

example : isJointMeetingOfficeHost true true = true := by decide
example : isJointMeetingOfficeHost false false = false := by decide

/- 原文
第九条　哈达铺红军长征纪念馆为哈达铺红军长征旧址保护管理机构，其主要职责是：
（一）建立健全管理制度，开展日常巡查排查，配合文物主管部门进行检查，及时发现和上报安防、消防隐患险情；
（二）制定地震、暴雨、山洪、泥石流等自然灾害的应急预案并组织演练，落实防火、防盗、防灾等安全措施；
（三）及时开展修缮、环境整治、卫生防疫、物品陈列展示工作，做好相关设施和物件的日常保养、维护等；
（四）开展有关的知识产权保护和传承利用工作；
（五）法律、法规规定的其他职责。
-/

/- 纪念馆职责。保护管理机构负责知识产权保护和传承利用工作。 -/
def hasMemorialDuty (isMemorialMuseum intellectualProperty heritageUse : Bool) : Bool :=
  isMemorialMuseum && (intellectualProperty || heritageUse)

theorem hasMemorialDutyRule (isMemorialMuseum intellectualProperty heritageUse : Bool) :
    hasMemorialDuty isMemorialMuseum intellectualProperty heritageUse = (isMemorialMuseum && (intellectualProperty || heritageUse)) := by
  rfl

example : hasMemorialDuty true false true = true := by decide
example : hasMemorialDuty false false false = false := by decide

/- 原文
第十六条　哈达铺红军长征旧址保护范围内不得进行与保护无关的建设工程或者爆破、钻探、挖掘等作业。因特殊情况需要进行其他建设工程或者爆破、钻探、挖掘等作业的，必须保证文物保护单位本体安全，并按照相应审批权限和程序申报批准后实施。
在哈达铺红军长征旧址保护范围文物保护单位建设控制地带内进行建设工程，不得破坏文物保护单位的历史风貌；工程设计方案应当经相应的文物主管部门同意后申报城乡建设规划部门批准。
-/

/- 建设控制地带设计方案审批。在建设控制地带内，工程设计方案应先取得相应文物主管部门同意，再申报城乡建设规划部门批准，且工程不得破坏历史风貌。 -/
def meetsDesignApprovalRequirements (heritageConsentBeforeFiling planningApproval preservesHistoricalCharacter : Bool) : Bool :=
  heritageConsentBeforeFiling && planningApproval && preservesHistoricalCharacter

theorem meetsDesignApprovalRequirementsRule (heritageConsentBeforeFiling planningApproval preservesHistoricalCharacter : Bool) :
    meetsDesignApprovalRequirements heritageConsentBeforeFiling planningApproval preservesHistoricalCharacter = (heritageConsentBeforeFiling && planningApproval && preservesHistoricalCharacter) := by
  rfl

example : meetsDesignApprovalRequirements true true true = true := by decide
example : meetsDesignApprovalRequirements false false false = false := by decide

/- 原文
第三十二条　哈达铺红军长征旧址的传承利用应当防止过度商业化、娱乐化，禁止低俗化。
-/

/- 传承利用的低俗化禁令。传承利用不得低俗化。 -/
def violatesVulgarizationBan (isHeritageUse isVulgarized : Bool) : Bool :=
  isHeritageUse && isVulgarized

theorem violatesVulgarizationBanRule (isHeritageUse isVulgarized : Bool) :
    violatesVulgarizationBan isHeritageUse isVulgarized = (isHeritageUse && isVulgarized) := by
  rfl

example : violatesVulgarizationBan true true = true := by decide
example : violatesVulgarizationBan false false = false := by decide

/- 原文
第三十三条　损毁、私自出售或者私自赠送、倒卖哈达铺红军长征旧址文物，抢夺、窃取哈达铺红军长征旧址国家所有的档案，构成犯罪的，依照法律规定追究刑事责任。
-/

/- 刑事责任的程序触发。对本条列举的行为，经判断构成犯罪的，依照法律追究刑事责任。 -/
def triggersCriminalLiability (listedConduct constitutesCrime : Bool) : Bool :=
  listedConduct && constitutesCrime

theorem triggersCriminalLiabilityRule (listedConduct constitutesCrime : Bool) :
    triggersCriminalLiability listedConduct constitutesCrime = (listedConduct && constitutesCrime) := by
  rfl

example : triggersCriminalLiability true true = true := by decide
example : triggersCriminalLiability false false = false := by decide

/- 原文
第三十六条　违反本条例第十六条、第二十三条规定，造成损失的，依法承担民事责任。
-/

/- 民事责任。违反第十六条或第二十三条且造成损失的，依法承担民事责任。 -/
def triggersCivilLiability (violatesArticle16 violatesArticle23 causedLoss : Bool) : Bool :=
  (violatesArticle16 || violatesArticle23) && causedLoss

theorem triggersCivilLiabilityRule (violatesArticle16 violatesArticle23 causedLoss : Bool) :
    triggersCivilLiability violatesArticle16 violatesArticle23 causedLoss = ((violatesArticle16 || violatesArticle23) && causedLoss) := by
  rfl

example : triggersCivilLiability false true true = true := by decide
example : triggersCivilLiability false false false = false := by decide

end LocalLaw.«甘肃省».«陇南市».«陇南市哈达铺红军长征旧址保护条例»
