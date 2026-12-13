import Std

/- 《贵阳市烟花爆竹安全管理办法》
贵阳市人民代表大会常务委员会 · 索引公布日 2021-06-07，施行日 2021-06-07
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d1f6a379a1
-/

namespace LocalLaw.«贵州省».«贵阳市».«贵阳市烟花爆竹安全管理办法»

/- 原文
第五条　各级人民政府、街道办事处、居（村）委会、机关、团体、企业事业单位，应当开展依法、安全燃放烟花爆竹的宣传、教育活动。
中小学校应当对学生进行安全燃放烟花爆竹的教育。
广播、电视、报刊等新闻媒体，应当做好烟花爆竹安全管理的宣传工作。
-/

/- 宣传与教育职责。将一般组织、中小学和新闻媒体对应到各自的宣教职责 -/
inductive OutreachActor where
  | publicBodyOrOrganization | primaryOrSecondarySchool | newsMedia
deriving DecidableEq
inductive OutreachDuty where
  | generalEducation | studentEducation | mediaPublicity
deriving DecidableEq
def outreachDuty : OutreachActor → OutreachDuty
  | .publicBodyOrOrganization => .generalEducation
  | .primaryOrSecondarySchool => .studentEducation
  | .newsMedia => .mediaPublicity
theorem schoolsTeachStudents : outreachDuty .primaryOrSecondarySchool = .studentEducation := rfl
example : outreachDuty .newsMedia = .mediaPublicity := rfl
example : outreachDuty .publicBodyOrOrganization ≠ .studentEducation := by decide

/- 原文
第七条　禁止在下列地点燃放烟花爆竹：
（一）林区、风景名胜区、文物保护区内；
（二）车站、飞机场等交通枢纽；
（三）加油站、燃气站等易燃易爆物品生产、储存单位以及周边100米范围内；
（四）重要军事设施、通信、输变电设施安全保护区内；
（五）医疗机构、幼儿园、学校、敬老院、疗养院；
（六）县级以上人民政府禁止燃放烟花爆竹的其他地点。
前款规定单位、区域的所有权人或者管理人，应当设置明显的禁止燃放烟花爆竹的警示标志，并且负责监管。
-/

/- 禁放点所有权人或管理人的警示标志和监管职责。禁放点中，任何一项职责未履行均不满足两项义务 -/
def performsProhibitedSiteDuties (clearWarningPosted oversightProvided : Bool) : Bool :=
  clearWarningPosted && oversightProvided
theorem signAloneDoesNotSuffice (sign : Bool) :
    performsProhibitedSiteDuties sign false = false := by cases sign <;> rfl
example : performsProhibitedSiteDuties true true = true := rfl
example : performsProhibitedSiteDuties false true = false := rfl

/- 原文
第八条　本市南明区、云岩区、观山湖区和市人民政府确定的区域为限制燃放烟花爆竹区域。
在本市限制燃放烟花爆竹区域内，下列时间可以燃放烟花爆竹：
（一）农历除夕至正月初一；
（二）正月初二至正月十五每日的8时至24时。
前款规定以外的时间，本市限制燃放烟花爆竹区域内禁止燃放烟花爆竹。
限制燃放烟花爆竹区域内的少数边远村寨，经区人民政府报
请市人民政府批准，可以暂不禁止燃放烟花爆竹。
-/

/- 限制区域内少数边远村寨暂不禁止的审批。边远村寨范围、区政府报请与市政府批准共同构成暂不禁止的行政前提 -/
def satisfiesVillageApproval (eligibleVillage districtRequest cityApproval : Bool) : Bool :=
  eligibleVillage && districtRequest && cityApproval
theorem districtRequestNeedsCityApproval (eligible : Bool) :
    satisfiesVillageApproval eligible true false = false := by cases eligible <;> rfl
example : satisfiesVillageApproval true true true = true := rfl
example : satisfiesVillageApproval true false true = false := rfl

/- 原文
第十一条　本市限制燃放烟花爆竹区域内禁止生产烟花爆竹。
-/

/- 限制区域内禁止生产。按地点和行为判定是否触及本条生产禁令 -/
def violatesProductionBan (inRestrictedArea producesFireworks : Bool) : Bool :=
  inRestrictedArea && producesFireworks
theorem productionInRestrictedAreaProhibited : violatesProductionBan true true = true := rfl
example : violatesProductionBan true true = true := rfl
example : violatesProductionBan false true = false := rfl

/- 原文
第十三条　在本市限制燃放烟花爆竹区域内的规定地点，农历十二月二十六日至正月十五日，可以销售符合规定品种和规格
的烟花爆竹。
除前款规定时间、地点外，本市限制燃放烟花爆竹区域内禁止销售烟花爆竹。
可以销售、燃放的烟花爆竹的品种和规格，由市公安、应急、市场监管等主管部门共同核定并且向社会公布。
-/

/- 品种及规格的核定和信息公开。市有关主管部门共同核定品种和规格并向社会公布 -/
def satisfiesCategoryAdministration (jointDetermination publicAnnouncement : Bool) : Bool :=
  jointDetermination && publicAnnouncement
theorem publicationRequiresJointDetermination :
    satisfiesCategoryAdministration false true = false := rfl
example : satisfiesCategoryAdministration true true = true := rfl
example : satisfiesCategoryAdministration true false = false := rfl

/- 原文
第十四条　烟花爆竹零售网点应当按照统一规划、总量控制、保障安全的原则合理布设。
经应急主管部门许可销售烟花爆竹的烟花爆竹批发企业和零售网点，由市应急主管部门向社会公布。
-/

/- 零售网点布局原则与许可主体公示。布局同时遵循三个原则，持证批发企业和零售网点由市应急主管部门公布 -/
inductive SellerKind where
  | wholesaler | retailSite | other
def satisfiesLayoutPrinciples (uniformPlanning quantityControl safetyEnsured : Bool) : Bool :=
  uniformPlanning && quantityControl && safetyEnsured
def cityEmergencyDepartmentMustPublish (kind : SellerKind) (licensed : Bool) : Bool :=
  match kind with
  | .wholesaler | .retailSite => licensed
  | .other => false
theorem licensedRetailSiteMustBePublished :
    cityEmergencyDepartmentMustPublish .retailSite true = true := rfl
example : cityEmergencyDepartmentMustPublish .wholesaler true = true := rfl
example : cityEmergencyDepartmentMustPublish .retailSite false = false := rfl
example : satisfiesLayoutPrinciples true false true = false := rfl

/- 原文
第二十六条　烟花爆竹安全管理相关部门及其工作人员不履行法定职责或者违法行使职权、徇私舞弊尚不构成犯罪的，对负有直接责任的主管人员和其他责任人员，依法给予处分。
-/

/- 未构成犯罪时直接责任人员的处分。相关部门和工作人员有列举的违法失职且未构成犯罪时，对直接责任人员依法处分 -/
def disciplineRequired
    (neglectedDuties unlawfulExercise favoritism constitutesCrime directlyResponsible : Bool) : Bool :=
  (neglectedDuties || unlawfulExercise || favoritism) && !constitutesCrime && directlyResponsible
theorem crimeFallsOutsideDisciplineRule (neglect abuse favoritism responsible : Bool) :
    disciplineRequired neglect abuse favoritism true responsible = false := by
  simp [disciplineRequired]
example : disciplineRequired false true false false true = true := rfl
example : disciplineRequired true false false false false = false := rfl

end LocalLaw.«贵州省».«贵阳市».«贵阳市烟花爆竹安全管理办法»
