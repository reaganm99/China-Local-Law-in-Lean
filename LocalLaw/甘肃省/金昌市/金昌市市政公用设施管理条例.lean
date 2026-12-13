import Std

/- 《金昌市市政公用设施管理条例》
金昌市人民代表大会常务委员会 · 索引公布日 2018-08-15，施行日 2018-10-01
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ed2a126b04cf
-/

namespace LocalLaw.«甘肃省».«金昌市».«金昌市市政公用设施管理条例»

/- 原文
第四条　市政公用设施管理坚持政府主导、公众参与、统筹规划、合理布局、配套建设、科学保护、安全便民的原则。
-/

/- 市政设施管理原则。政府主导与公众参与均属管理原则。 -/
def governanceParticipation (governmentLed publicParticipation : Bool) : Bool :=
  governmentLed && publicParticipation

theorem governanceParticipationBoundary (governmentLed publicParticipation : Bool) :
    governanceParticipation governmentLed publicParticipation = (governmentLed && publicParticipation) := by
  rfl

example : governanceParticipation true true = true := by decide
example : governanceParticipation true false = false := by decide

/- 原文
第十四条　鼓励和吸引社会资本采取独资、合资、合作等方式在本市投资建设、经营市政公用设施，其合法权益受法律保护。
-/

/- 社会资本投资方式。独资、合资、合作均为鼓励采用的投资经营方式。 -/
def listedInvestmentMode (sole joint cooperative : Bool) : Bool :=
  sole || joint || cooperative

theorem listedInvestmentModeBoundary (sole joint cooperative : Bool) :
    listedInvestmentMode sole joint cooperative = (sole || joint || cooperative) := by
  rfl

example : listedInvestmentMode false false true = true := by decide
example : listedInvestmentMode false false false = false := by decide

/- 原文
第二十八条　确需在市政排水、防洪设施保护范围内临时进行施工作业的，须到设施管理单位办理手续，并按排水、防洪设施保护的要求进行。
-/

/- 保护范围内确需临时作业。到设施管理单位办理手续且按保护要求作业。 -/
def temporaryWorkProcedure (filedWithManager followsProtection : Bool) : Bool :=
  filedWithManager && followsProtection

theorem temporaryWorkProcedureBoundary (filedWithManager followsProtection : Bool) :
    temporaryWorkProcedure filedWithManager followsProtection = (filedWithManager && followsProtection) := by
  rfl

example : temporaryWorkProcedure true true = true := by decide
example : temporaryWorkProcedure true false = false := by decide

/- 原文
第二十九条　从事工业、建筑、餐饮、医疗等活动的企事业单位和个体工商户、新建居民小区向城市排水设施排放污水的，须经市政公用设施行政主管部门批准并发给污水排入排水管网许可证后，方可排放。
-/

/- 列举主体向城市排水设施排放污水。须经主管部门批准且发给许可证。 -/
def sewageDischargePermission (approved licenseIssued : Bool) : Bool :=
  approved && licenseIssued

theorem sewageDischargePermissionBoundary (approved licenseIssued : Bool) :
    sewageDischargePermission approved licenseIssued = (approved && licenseIssued) := by
  rfl

example : sewageDischargePermission true true = true := by decide
example : sewageDischargePermission true false = false := by decide

/- 原文
第五十一条　本条例所称下列用语是指：
（一）市政道路设施：机动车和非机动车道、人行道、隔车带、路肩、广场、街头空地、代征道路用地、退让道路用地及其附属设施；
（二）市政桥涵设施：桥梁、涵洞、立交桥、高架桥、人行天桥、地下通道、隧道及其附属设施；
（三）市政道路照明设施：道路、桥梁、隧道、地下通道、广场和公共绿地等处的路灯配电室（箱）、地上地下输电线、变压器、检查井、灯具、灯杆及其附属设施；
（四）市政供水设施：净水厂、配水站、输配水管网、阀门阀件、消火栓、检查井、专用输配电、通讯、自控设备及其附属设施；
（五）市政排水设施：雨水管道、污水管道、检查井、明渠、暗渠、泵站、中水管道、污水处理厂及其附属设施；
（六）市政防洪设施：防洪道、堤防、护岸、防洪墙、排洪渠、涵闸及其附属设施。
（七）市政供热设施：换热站、管道、泵站、机房、检查井、阀门井、阀门室、计量表具及其附属设施；
-/

/- 道路设施定义。机动车道、非机动车道和人行道是市政道路设施的明列项目。 -/
def listedRoadLane (motorLane nonMotorLane sidewalk : Bool) : Bool :=
  motorLane || nonMotorLane || sidewalk

theorem listedRoadLaneBoundary (motorLane nonMotorLane sidewalk : Bool) :
    listedRoadLane motorLane nonMotorLane sidewalk = (motorLane || nonMotorLane || sidewalk) := by
  rfl

example : listedRoadLane false false true = true := by decide
example : listedRoadLane false false false = false := by decide

/- 原文
第五十二条　本条例所称市政公用设施以外的其他市政公用设施的管理，依照国家有关法律、法规的规定执行；没有相关规定的，可参照本条例执行。
-/

/- 其他市政公用设施。先依照有关国家法律法规，缺少相关规定时可参照本条例。 -/
def referenceLocalRegulation (otherFacility nationalRuleExists : Bool) : Bool :=
  otherFacility && !nationalRuleExists

theorem referenceLocalRegulationBoundary (otherFacility nationalRuleExists : Bool) :
    referenceLocalRegulation otherFacility nationalRuleExists = (otherFacility && !nationalRuleExists) := by
  rfl

example : referenceLocalRegulation true false = true := by decide
example : referenceLocalRegulation true true = false := by decide

end LocalLaw.«甘肃省».«金昌市».«金昌市市政公用设施管理条例»
