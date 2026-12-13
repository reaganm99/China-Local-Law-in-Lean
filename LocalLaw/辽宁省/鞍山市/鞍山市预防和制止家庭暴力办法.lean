import Std

/- 《鞍山市预防和制止家庭暴力办法》
鞍山市人民代表大会常务委员会 · 索引公布日 2008-06-17
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280965474b47
-/

namespace LocalLaw.«辽宁省».«鞍山市».«鞍山市预防和制止家庭暴力办法»

/- 原文
第一条　为了预防和制止家庭暴力，建立平等、和睦、文明的家庭关系，促进社会和谐，根据有关法律、法规，结合本市实际，制定本办法。
-/

/- 立法目的。家庭关系建设同时体现平等、和睦、文明 -/
def familyRelationshipPurpose (equality harmony civility : Bool) : Bool :=
  equality && harmony && civility

theorem familyRelationshipPurposeAccepts : familyRelationshipPurpose true true true = true := rfl

example : familyRelationshipPurpose true true true = true := rfl
example : familyRelationshipPurpose true true false = false := rfl

/- 原文
第五条　妇联、公安、民政、司法等部门应当相互配合，在各自的职责范围内做好预防和制止家庭暴力工作，化解家庭矛盾，为受害人提供必要的救助。
-/

/- 部门分工。部门在职责范围内相互配合 -/
def coordinatedDuty (withinDuties cooperating : Bool) : Bool :=
  withinDuties && cooperating

theorem coordinatedDutyAccepts : coordinatedDuty true true = true := rfl

example : coordinatedDuty true true = true := rfl
example : coordinatedDuty false true = false := rfl

/- 原文
第八条　公安派出所、基层妇联组织、司法所、村（居）民委员会、家庭暴力行为人所在单位、受害人所在单位对家庭暴力的投诉应当受理，保存证据；需要移送的应当移送，接收单位不得拒绝、推诿。
-/

/- 投诉移送。属于需要移送的投诉时应移送，接收单位不得拒绝或推诿 -/
def transferHandled (needed transferred refused evaded : Bool) : Bool :=
  !needed || (transferred && !refused && !evaded)

theorem transferHandledAccepts : transferHandled true true false false = true := rfl

example : transferHandled true true false false = true := rfl
example : transferHandled true true false true = false := rfl

/- 原文
第十一条　市、县（市）家庭暴力避救中心应当对遭受家庭暴力的受害人提出的避救申请进行审核，对确需避救的，应当提供食宿和必要的心理疏导、法律咨询等帮助，对受害人状况如实记录。
-/

/- 申请处理。避救中心审核申请并如实记录受害人状况 -/
def applicationHandled (reviewed accuratelyRecorded : Bool) : Bool :=
  reviewed && accuratelyRecorded

theorem applicationHandledAccepts : applicationHandled true true = true := rfl

example : applicationHandled true true = true := rfl
example : applicationHandled true false = false := rfl

/- 原文
第十二条　教育行政部门和学校、幼儿园、托儿所应当强化对未成年人监护的职责，开展预防和制止家庭暴力教育。
未成年人遭受家庭暴力的，其所在学校、幼儿园、托儿所应当提供帮助、保护和心理疏导，对家庭暴力行为人进行劝阻和教育，必要时向公安机关报案。
-/

/- 教育工作。教育行政部门及相关机构强化监护职责并开展教育 -/
def educationDuty (guardianshipStrengthened educationProvided : Bool) : Bool :=
  guardianshipStrengthened && educationProvided

theorem educationDutyAccepts : educationDuty true true = true := rfl

example : educationDuty true true = true := rfl
example : educationDuty true false = false := rfl

/- 原文
第十三条　司法所、基层妇联组织、村（居）民委员会、家庭暴力行为人所在单位、受害人所在单位，对家庭暴力的举报、控告和救助请求不及时处理，对家庭暴力行为不及时调解劝阻，或者应当向公安机关报告而不报告的，有关部门应当对责任人给予批评教育。
-/

/- 责任处理触发。三类履职缺失任一项触发批评教育 -/
def criticismGround (lateRequest lateMediation omittedRequiredReport : Bool) : Bool :=
  lateRequest || lateMediation || omittedRequiredReport

theorem criticismGroundAccepts : criticismGround false false true = true := rfl

example : criticismGround false false true = true := rfl
example : criticismGround false false false = false := rfl

/- 原文
第十四条　公安派出所家庭暴力投诉站对家庭暴力的投诉和举报不及时处理的，有关部门应当视情节轻重，给予责任人批评教育或者行政处分。
-/

/- 处理机关程序。投诉站不及时处理时，按情节选择批评教育或行政处分 -/
def responseToDelay (late weighedSeverity criticism sanction : Bool) : Bool :=
  late && weighedSeverity && (criticism || sanction)

theorem responseToDelayAccepts : responseToDelay true true false true = true := rfl

example : responseToDelay true true false true = true := rfl
example : responseToDelay true false true false = false := rfl

/- 原文
第十五条　本办法自2008年8月1日起施行。
-/

/- 施行日。用年月日八位数比较原文施行起点。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def fromStart (date : Nat) : Bool := decide (20080801 ≤ date)

theorem startsOnDate : fromStart 20080801 = true := rfl

example : fromStart 20080801 = true := rfl
example : fromStart 20080731 = false := rfl

end LocalLaw.«辽宁省».«鞍山市».«鞍山市预防和制止家庭暴力办法»
