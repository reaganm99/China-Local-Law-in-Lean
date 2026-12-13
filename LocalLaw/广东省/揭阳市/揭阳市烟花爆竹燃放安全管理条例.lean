import Std

/- 《揭阳市烟花爆竹燃放安全管理条例》
揭阳市人民代表大会常务委员会 · 索引公布日 2021-03-25，施行日 2021-06-01
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fdbb2d735312
-/

namespace LocalLaw.«广东省».«揭阳市».«揭阳市烟花爆竹燃放安全管理条例»

/- 原文
第十条　县级以上人民政府按照本条例第七条、第八条、第九条的规定，划定或者规定其他需要禁止燃放烟花爆竹的区域、场所和时间的，应当科学论证，广泛征求社会公众意见，依照法定程序确定，并向社会公布。
-/

/- 划定或者规定其他禁放范围的程序。县级以上政府增加禁放区域、场所或时段时，应科学论证、广泛征求社会公众意见、依法定程序确定并向社会公布。 -/
def additionalDesignationCompliant (evaluated publicOpinions legalProcedure published : Bool) : Bool :=
  evaluated && publicOpinions && legalProcedure && published

theorem designationRequiresPublication :
    additionalDesignationCompliant true true true false = false := by decide

example : additionalDesignationCompliant true true true true = true := by decide
example : additionalDesignationCompliant true false true true = false := by decide

/- 原文
第十九条　负有烟花爆竹燃放安全管理工作职责的部门及其工作人员有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：
（一）违法实施行政许可的；
（二）不受理、不及时核查处理举报的；
（三）不依法查处违法燃放烟花爆竹行为的；
（四）其他滥用职权、玩忽职守、徇私舞弊的行为。
-/

/- 履职责任及刑事责任。负有管理职责的部门及其工作人员有列举失职情形时，对直接责任人员依法处分；构成犯罪的依法追究刑事责任。 -/
def administrativeAccountability (officialDuty listedMisconduct criminalOffense : Bool) : Bool × Bool :=
  (officialDuty && listedMisconduct, officialDuty && listedMisconduct && criminalOffense)

theorem criminalMisconductTriggersBoth :
    administrativeAccountability true true true = (true, true) := by decide

example : administrativeAccountability true true false = (true, false) := by decide
example : administrativeAccountability true false false = (false, false) := by decide

end LocalLaw.«广东省».«揭阳市».«揭阳市烟花爆竹燃放安全管理条例»


/- 《揭阳市烟花爆竹燃放安全管理条例》
揭阳市人民代表大会常务委员会 · 索引公布日 2021-03-25，施行日 2021-06-01
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fdbb2d735312
-/

namespace LocalLaw.«广东省».«揭阳市».«揭阳市烟花爆竹燃放安全管理条例».Extra8

/- 原文
第八条　在本条例第七条规定的区域以外，禁止任何单位和个人在下列场所燃放烟花爆竹：
（一）国家机关办公场所；
（二）文物保护单位、历史文化街区、历史风貌区、历史建筑保护范围；
（三）车站、港口、码头、机场等交通枢纽，高速公路、铁路线路安全保护区，以及桥梁、隧道、停车场（库）；
（四）加油（气）站、油库等易燃易爆物品生产、经营和储存单位（场所）以及输油（气）管道安全保护区；
（五）变电站、高压线等输变电设施安全保护区；
（六）医疗机构、养老机构、幼儿园、学校；
（七）山林、苗圃等重点防火区，饮用水水源一级保护区；
（八）商场、集贸市场和公共文化设施、宗教活动等人员密集场所；
（九）县级以上人民政府规定禁止燃放的其他场所。
禁止燃放烟花爆竹的场所，其所有权人、使用权人或者管理单位应当设置禁止燃放烟花爆竹的警示标识，并做好防护工作。
-/

/- 第八条两款。第七条区域以外的列举场所对单位和个人适用燃放禁令，禁放场所的权利人或者管理单位承担警示标识和防护义务。 -/
inductive ListedSite where
  | governmentOffice | heritageProtection | transport | flammableSite
  | transmissionProtection | careOrEducation | fireOrWaterProtection
  | crowdedVenue | designatedByCountyOrAbove
  deriving DecidableEq

inductive SiteRole where
  | owner | useRightsHolder | managementUnit | other
  deriving DecidableEq

def article8Prohibition (outsideArticle7 : Bool) (site : Option ListedSite) : Bool :=
  outsideArticle7 && site.isSome

def article8SignAndProtectionDuties (prohibitedSite : Bool) (role : SiteRole) : Bool :=
  prohibitedSite && !(decide (role = .other))

theorem listedSiteAndOwnerDuties (site : ListedSite) :
    article8Prohibition true (some site) = true ∧
    article8SignAndProtectionDuties (article8Prohibition true (some site)) .owner = true :=
  ⟨rfl, rfl⟩

example : article8Prohibition true (some .governmentOffice) = true := rfl
example : article8Prohibition true none = false := rfl
example : article8SignAndProtectionDuties true .useRightsHolder = true := rfl
example : article8SignAndProtectionDuties true .other = false := rfl

/- 原文
第九条　下列时间内，本市行政区域内禁止任何单位和个人燃放烟花爆竹：
（一）市人民政府发布重污染天气黄色以上预警期间；
（二）中考、高考期间；
（三）县级以上人民政府规定禁止燃放的其他时间。
市人民政府、有关部门、新闻媒体在重污染天气黄色以上预警和中考、高考期间发布相关信息时，应当提示社会公众在此期间禁止燃放烟花爆竹。
-/

/- 第九条两款。全市在市政府重污染天气黄色以上预警、中高考或县级以上政府规定的其他禁放时段适用燃放禁令，前两类时段发布相关信息的法定主体须提示公众。 -/
inductive BanPeriod where
  | cityYellowOrHigherWarning | highSchoolEntranceExam | collegeEntranceExam
  | designatedByCountyOrAbove | other
  deriving DecidableEq

inductive Publisher where
  | cityGovernment | relevantDepartment | newsMedia | other
  deriving DecidableEq

def article9Prohibition (withinCity : Bool) (period : BanPeriod) : Bool :=
  withinCity && !(decide (period = .other))

def article9NoticeDuty (publishesRelevantInformation : Bool)
    (publisher : Publisher) (period : BanPeriod) : Bool :=
  publishesRelevantInformation && !(decide (publisher = .other)) &&
    match period with
    | .cityYellowOrHigherWarning | .highSchoolEntranceExam | .collegeEntranceExam => true
    | _ => false

theorem entranceExamNotice :
    article9Prohibition true .collegeEntranceExam = true ∧
    article9NoticeDuty true .cityGovernment .collegeEntranceExam = true := by decide

example : article9NoticeDuty true .newsMedia .cityYellowOrHigherWarning = true := by decide
example : article9NoticeDuty false .relevantDepartment .collegeEntranceExam = false := by decide
example : article9NoticeDuty true .newsMedia .designatedByCountyOrAbove = false := by decide

/- 原文
第十四条　在禁止燃放烟花爆竹的区域、场所、时间之外燃放烟花爆竹的，燃放单位和个人应当在燃放后进行现场检查，及时灭除燃放遗留的火种，并妥善处理燃放的残留物。
-/

/- 第十四条燃放后管理职责。在禁放区域、场所和时间之外实施燃放的单位或个人承担燃放后的现场检查、及时灭除遗留火种、妥善处理残留物义务。 -/
def article14PostEventDuty (prohibitedArea prohibitedSite prohibitedTime
    responsibleForDischarge : Bool) : Bool :=
  responsibleForDischarge && !prohibitedArea && !prohibitedSite && !prohibitedTime

theorem prohibitedTimeOutsideArticle14 (area site actor : Bool) :
    article14PostEventDuty area site true actor = false := by
  cases area <;> cases site <;> cases actor <;> decide

example : article14PostEventDuty false false false true = true := by decide
example : article14PostEventDuty false true false true = false := by decide

end LocalLaw.«广东省».«揭阳市».«揭阳市烟花爆竹燃放安全管理条例».Extra8
