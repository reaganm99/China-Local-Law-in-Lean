import Std

/- 《昌吉回族自治州城乡规划条例》
昌吉回族自治州人民代表大会 · 国家库快照版本 4028abcc6127779301612826db9c697e
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826db9c697e
-/

namespace LocalLaw.«新疆维吾尔自治区».«昌吉回族自治州».«昌吉回族自治州城乡规划条例»

/- 原文
第一条　为科学制定城乡规划，加强城乡规划管理，保障城乡规划的有效实施，根据《中华人民共和国城乡规划法》、《新疆维吾尔自治区实施\<中华人民共和国城乡规划法\>办法》及其他有关法律法规，结合自治州实际，制定本条例。
-/

/- 立法目的。规划制定、管理与实施保障为立法目的 -/
def planningPurposesRule (formulation management implementation : Bool) : Bool :=
  formulation && management && implementation

theorem planningPurposes (a b : Bool) : planningPurposesRule a b false = false := by
  cases a <;> cases b <;> rfl

example : planningPurposesRule true true true = true := by decide
example : planningPurposesRule true true false = false := by decide

/- 原文
第二条　自治州行政区域内的城市、镇、乡、村和城乡规划区以外居民聚居的特定区域，制定和实施城乡规划，在规划区内进行建设活动，应当遵守本条例。
本条例所称城乡规划区以外居民聚居的特定区域（以下简称特定区域）包括边境口岸、工业园、农业园、矿区、农场、林场和牧场等独立场区。
-/

/- 建设活动适用范围。自治州行政区域内，规划区内建设活动适用条例 -/
def planningAppliesRule (inPrefecture inPlanningArea construction : Bool) : Bool :=
  inPrefecture && inPlanningArea && construction

theorem planningApplies : planningAppliesRule true true true = true := by
  rfl

example : planningAppliesRule true true true = true := by decide
example : planningAppliesRule true false true = false := by decide

/- 原文
第五条　自治州、县（市）人民政府城乡规划委员会研究和审议城乡规划工作中的重大事项，为本级人民政府制定和实施城乡规划提供决策依据。
-/

/- 重大规划事项。州、县市城乡规划委员会研究审议规划重大事项 -/
def committeeReviewRule (planningWork majorMatter : Bool) : Bool :=
  planningWork && majorMatter

theorem committeeReview : committeeReviewRule true true = true := by
  rfl

example : committeeReviewRule true true = true := by decide
example : committeeReviewRule true false = false := by decide

/- 原文
第三十条　有下列情形之一的，城乡规划主管部门不得做出建设工程规划许可：
（一）擅自改变城乡规划用地性质的；
（二）建筑间距不符合规定标准的；
（三）压占城市主干管线的；
（四）影响军事设施安全的；
（五）影响航空安全和破坏测量标志的；
（六）占用行洪通道，影响河道综合治理的；
（七）影响气象探测环境的；
（八）在县（市）人民政府确定并公告的整体搬迁或者改造的城中村内申请建设的；
（九）公共建筑及居住区不能满足规划条件要求设置停车泊位的；
（十）绿化指标未达到规划条件的；
（十一）毁坏历史文物和近代具有保护价值的建筑物、构筑物和古树名木的；
（十二）侵占有林地的；
（十三）其他不符合法律法规规定和城乡规划标准、技术规范的。
-/

/- 停车泊位与绿化两项禁止许可情形。公共建筑或居住区泊位不满足规划条件，或绿化指标不满足规划条件时不得许可 -/
def denyPlanningPermitRule (publicOrResidential insufficientParking insufficientGreenery : Bool) : Bool :=
  (publicOrResidential && insufficientParking) || insufficientGreenery

theorem denyPlanningPermit (a b : Bool) : denyPlanningPermitRule a b true = true := by
  cases a <;> cases b <;> rfl

example : denyPlanningPermitRule true true false = true := by decide
example : denyPlanningPermitRule false true false = false := by decide

/- 原文
第四十六条　未取得建设工程规划许可证，在城市和县人民政府所在地镇规划区内进行建设，有下列情形之一的，由县（市）人民政府城乡规划主管部门责令停止建设并限期拆除；不停止建设和逾期不拆除的，县（市）人民政府可以责成有关部门查封施工现场并强制拆除；拆除所需费用由违法建设单位或者个人承担。不能拆除的，没收实物或者违法收入，可以并处违法建设工程的单项工程总造价10%以下的罚款：
（一）在县（市）人民政府确定并公告的整体搬迁或者改造的城中村内违法修建的各类建筑物、构筑物；
（二）在居住小区内私搭乱建、侵占公共空间的；
（三）在城市道路两侧搭建建筑物、构筑物的；
（四）在沿街两侧或者公共地带、绿地放置电话亭、书报亭和其他构筑物的。
-/

/- 居住小区侵占公共空间情形。适用地域内无许可证并在居住小区私搭乱建侵占公共空间的，责令停止并限期拆除 -/
def orderStopAndDismantleRule (inCoveredArea hasPermit unauthorizedEncroachment : Bool) : Bool :=
  inCoveredArea && !hasPermit && unauthorizedEncroachment

theorem orderStopAndDismantle (a b : Bool) : orderStopAndDismantleRule a true b = false := by
  cases a <;> cases b <;> rfl

example : orderStopAndDismantleRule true false true = true := by decide
example : orderStopAndDismantleRule true true true = false := by decide

/- 原文
第四十七条　未按照建设工程规划许可证的规定进行建设，有下列情形之一的，由县级以上地方人民政府城乡规划主管部门责令停止建设；采取改正措施能够消除对规划实施的影响的，限期改正，并处建设工程造价5%以上10%以下的罚款；无法采取改正措施消除影响的，限期拆除；不能拆除的，没收实物或者违法收入，可以并处建设工程造价10%以下的罚款：
（一）超越道路红线的；
（二）侵占现有或规划确定的城市公共绿地、城市广场、体育场地、城市基础设施、城市公共事业用地的；
（三）占压城市主干管线的；
（四）影响城市消防、防洪、抗震的；
（五）严重妨碍国防设施、测量标志、文物保护的；
（六）侵害规划确定的微波通道、通信、机场净空、高压供电走廊的；
（七）与规划确定的使用性质不符，通过整改仍不能达到规划要求的;
（八）临时性建（构）筑物逾期不拆除的。
-/

/- 超越道路红线且能消除规划影响的处罚程序。未按许可建设且超越道路红线，能改正消除影响的，应限期改正并处罚款 -/
def correctBeyondRoadLineRule (violatesPermit beyondRoadLine impactRemovable : Bool) : Bool :=
  violatesPermit && beyondRoadLine && impactRemovable

theorem correctBeyondRoadLine (a b : Bool) : correctBeyondRoadLineRule a b false = false := by
  cases a <;> cases b <;> rfl

example : correctBeyondRoadLineRule true true true = true := by decide
example : correctBeyondRoadLineRule true true false = false := by decide

/- 原文
第五十二条　施工单位对未取得建设工程规划许可证的项目进行建设或者未按照建设工程规划许可证的规定进行建设的，在收到城乡规划主管部门责令停止违法建设行为的通知后继续施工的，由项目所在地城乡规划主管部门处施工合同约定价格1%以上3%以下的罚款。
-/

/- 收到责令停止通知后继续施工。无证或违反许可证建设且收到责令停止通知后继续施工的，适用本条罚款 -/
def contractorFineRule (unpermitted permitViolation notified continued : Bool) : Bool :=
  (unpermitted || permitViolation) && notified && continued

theorem contractorFine (a b c : Bool) : contractorFineRule a b false c = false := by
  cases a <;> cases b <;> cases c <;> rfl

example : contractorFineRule false true true true = true := by decide
example : contractorFineRule true false false true = false := by decide

/- 原文
第五十四条　违反本条例规定，案情复杂、跨县（市）行政区域、行政处罚额度较大或者在自治州区域内影响较大的违法行为，由自治州人民政府城乡规划主管部门予以查处。
-/

/- 州规划主管部门查处。违反本条例且案情复杂、跨县市、处罚额度较大或在州内影响较大的，由州规划主管部门查处 -/
def prefectureEnforcementRule (violation complex crossCounty largePenalty substantialImpact : Bool) : Bool :=
  violation && (complex || crossCounty || largePenalty || substantialImpact)

theorem prefectureEnforcement (a b c : Bool) : prefectureEnforcementRule true a true b c = true := by
  cases a <;> rfl

example : prefectureEnforcementRule true false true false false = true := by decide
example : prefectureEnforcementRule true false false false false = false := by decide

end LocalLaw.«新疆维吾尔自治区».«昌吉回族自治州».«昌吉回族自治州城乡规划条例»
