import Std

/- 《青岛市禁止燃放烟花爆竹规定》
青岛市人民代表大会常务委员会 · 索引公布日 2019-09-27，施行日 2020-01-01
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e1045dd8b07b3
-/

namespace LocalLaw.«山东省».«青岛市».«青岛市禁止燃放烟花爆竹规定»

/- 原文
第三条　本市行政区域内，下列场所禁止燃放烟花爆竹：
（一）机关办公场所；
（二）文物保护单位；
（三）机场、车站、码头等交通枢纽以及铁路线路安全保护区；
（四）医疗机构、学校、幼儿园、老年人休养场所；
（五）建筑物的楼顶、阳台、楼梯、走廊、窗口；
（六）林地、绿地等重点防火区；
（七）易燃易爆物品生产、储存单位；
（八）储备可燃的重要物资的仓库、基地；
（九）输变电设施安全保护区；
（十）区（市）人民政府划定的其他场所。
前款所列场所，区（市）人民政府应当组织设置禁止燃放烟花爆竹的警示标识，并做好安全提示和防范工作。
-/

/- 第二款禁放场所警示标识。区（市）人民政府应组织在第一款所列场所设置警示标识 -/
inductive NoticeActor where
  | districtGovernment | municipalGovernment | venueOperator

def mustOrganiseSigns (actor : NoticeActor) (coveredSite : Bool) : Bool :=
  match actor with
  | .districtGovernment => coveredSite
  | _ => false

theorem districtPostsAtCoveredSite :
    mustOrganiseSigns .districtGovernment true = true := rfl

example : mustOrganiseSigns .districtGovernment false = false := rfl
example : mustOrganiseSigns .venueOperator true = false := rfl

/- 原文
第四条　本市行政区域内，禁止制作烟花爆竹。
-/

/- 本市行政区域内的制作禁令。按活动地点判断本条禁令的适用地域 -/
inductive FireworkActivity where
  | manufacture | sale

def barredByArticle4 (withinCity : Bool) (activity : FireworkActivity) : Bool :=
  match activity with
  | .manufacture => withinCity
  | .sale => false

theorem localManufactureBarred : barredByArticle4 true .manufacture = true := rfl

example : barredByArticle4 false .manufacture = false := rfl
example : barredByArticle4 true .sale = false := rfl

/- 原文
第五条　在禁止燃放烟花爆竹区域、场所内，不得销售烟花爆竹。
在禁止燃放烟花爆竹区域、场所之外，不得销售或者燃放拉炮、摔炮、砸炮以及其他危险性较大的烟花爆竹。
-/

/- 第一款的销售禁令。已属禁止燃放的区域或场所时，禁止销售烟花爆竹 -/
def saleBarredInCoveredPlace (coveredArea coveredSite : Bool) : Bool :=
  coveredArea || coveredSite

theorem coveredSiteBarsSale (coveredArea : Bool) :
    saleBarredInCoveredPlace coveredArea true = true := by
  simp [saleBarredInCoveredPlace]

example : saleBarredInCoveredPlace true false = true := by decide
example : saleBarredInCoveredPlace false false = false := by decide

/- 原文
第八条　居民委员会、村民委员会、物业服务企业应当协助有关部门做好禁止燃放烟花爆竹的相关工作，加强对居民、村民、业主的宣传教育引导。
-/

/- 基层组织和物业的协助及宣传义务。列明居民委员会、村民委员会、物业服务企业承担本条协助及宣传教育引导义务 -/
inductive AssistanceActor where
  | residentsCommittee | villagersCommittee | propertyService | other

def hasAssistanceDuty : AssistanceActor → Bool
  | .residentsCommittee | .villagersCommittee | .propertyService => true
  | .other => false

theorem propertyServiceHasDuty : hasAssistanceDuty .propertyService = true := rfl

example : hasAssistanceDuty .villagersCommittee = true := rfl
example : hasAssistanceDuty .other = false := rfl

/- 原文
第九条　市、区（市）人民政府及其有关部门和街道办事处、镇人民政府，应当加强禁止燃放烟花爆竹的宣传工作。
广播、电视、报刊、网络等新闻媒体，应当开展禁止燃放烟花爆竹的公益宣传和舆论监督。
机关、企业、事业单位和其他社会组织，应当在本单位、本行业进行禁止燃放烟花爆竹的宣传教育。
学校和未成年人的监护人，应当对未成年人进行烟花爆竹安全知识和禁止燃放烟花爆竹教育。
-/

/- 各主体的禁放宣传分工。用宣传活动类别表达新闻媒体公益宣传和舆论监督、组织内部宣传以及未成年人教育等不同任务 -/
inductive PublicityActor where
  | localGovernment | media | organisation | school | guardian

inductive PublicityTask where
  | publicOutreach | publicInterestOutreach | publicOversight
  | internalEducation | minorEducation

def mustConductPublicity : PublicityActor → PublicityTask → Bool
  | .localGovernment, .publicOutreach => true
  | .media, .publicInterestOutreach | .media, .publicOversight => true
  | .organisation, .internalEducation | .school, .internalEducation => true
  | .school, .minorEducation | .guardian, .minorEducation => true
  | _, _ => false

theorem mediaHasBothDuties :
    mustConductPublicity .media .publicInterestOutreach = true ∧
    mustConductPublicity .media .publicOversight = true := ⟨rfl, rfl⟩

example : mustConductPublicity .guardian .minorEducation = true := rfl
example : mustConductPublicity .guardian .publicOversight = false := rfl

/- 原文
第十二条　对违法制作、销售、运输、携带、邮寄烟花爆竹或者未经批准进行大型焰火燃放活动的，由相关行政执法部门依照《烟花爆竹安全管理条例》的规定予以处罚。
对没收的非法烟花爆竹以及被弃置的烟花爆竹,由公安机关组织销毁、处置。
-/

/- 第二款处置组织权限。公安机关组织处置没收的非法烟花爆竹或被弃置的烟花爆竹，保留第一款异法转介和处置技术于原文 -/
def publicSecurityOrganisesDisposal (confiscatedIllegal abandoned : Bool) : Bool :=
  confiscatedIllegal || abandoned

theorem abandonedItemPublicSecurity (confiscatedIllegal : Bool) :
    publicSecurityOrganisesDisposal confiscatedIllegal true = true := by
  simp [publicSecurityOrganisesDisposal]

example : publicSecurityOrganisesDisposal true false = true := by decide
example : publicSecurityOrganisesDisposal false false = false := by decide

end LocalLaw.«山东省».«青岛市».«青岛市禁止燃放烟花爆竹规定»
