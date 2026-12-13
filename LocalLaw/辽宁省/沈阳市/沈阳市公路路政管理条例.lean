import Std

/- 《沈阳市公路路政管理条例》
沈阳市人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161285e7e251db1
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e7e251db1
-/

namespace LocalLaw.«辽宁省».«沈阳市».«沈阳市公路路政管理条例»

/- 原文
第十五条　除农业机械因当地田间作业需要在公路上短距离行驶外，铁轮车、履带车和其他可能损害公路路面的机具，不得在公路上行驶。确需行驶的，按照管理权限，经交通行政主管部门同意，采取有效的防护措施，并按照公安机关指定的时间、路线行驶。对公路造成损坏的，应当按照损坏程度给予补偿。
-/

/- 可能损害公路路面的车辆机具通行。按农业机械例外或确需通行的条件判断 -/
def mayTravel (localFarmShortTrip necessary approved hasProtection followsPoliceTime followsPoliceRoute : Bool) : Bool :=
  localFarmShortTrip || (necessary && approved && hasProtection && followsPoliceTime && followsPoliceRoute)

theorem travel_requires_protection_without_exception
    (necessary approved followsPoliceTime followsPoliceRoute : Bool) :
    mayTravel false necessary approved false followsPoliceTime followsPoliceRoute = false := by
  simp [mayTravel]

example : mayTravel true false false false false false = true := by decide
example : mayTravel false true true true true false = false := by decide
example : mayTravel false true true true true true = true := by decide

/- 原文
第四十三条　当事人对交通行政主管部门作出的行政处罚决定不服的，可以按照《中华人民共和国行政复议法》《中华人民共和国行政诉讼法》的规定申请行政复议或者提起行政诉讼，逾期不申请行政复议、不提起行政诉讼又不履行行政处罚决定的，由作出行政处罚决定的行政机关申请人民法院强制执行。
-/

/- 交通行政处罚决定的强制执行申请。以逾期未申请复议、未提起诉讼且未履行处罚决定为条件 -/
def enforcementApplicationRequired (deadlinePassed reviewRequested lawsuitFiled complied : Bool) : Bool :=
  deadlinePassed && !reviewRequested && !lawsuitFiled && !complied

theorem lawsuit_precludes_application_under_article (deadlinePassed reviewRequested complied : Bool) :
    enforcementApplicationRequired deadlinePassed reviewRequested true complied = false := by
  simp [enforcementApplicationRequired]

example : enforcementApplicationRequired true false false false = true := by decide
example : enforcementApplicationRequired true true false false = false := by decide
example : enforcementApplicationRequired false false false false = false := by decide

end LocalLaw.«辽宁省».«沈阳市».«沈阳市公路路政管理条例»


/- 《沈阳市公路路政管理条例》
沈阳市人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161285e7e251db1
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e7e251db1
-/

namespace LocalLaw.«辽宁省».«沈阳市».«沈阳市公路路政管理条例».Extra22

/- 原文
第二十二条　本条例所称公路两侧建筑控制区是指公路边沟外缘至两侧规定的范围内，除公路防护、养护需要外，禁止修建建筑物、地面构筑物和其他设施的区域。
-/

/- 公路建筑控制区禁止建设及例外。公路边沟外缘起的法定范围内禁止条列建设，公路防护养护需要除外 -/
def roadsideConstructionControlBan (insideStatutoryRoadsideZone constructionOfListedStructure neededForRoadProtectionOrMaintenance : Bool) : Bool :=
  insideStatutoryRoadsideZone && constructionOfListedStructure && !neededForRoadProtectionOrMaintenance

theorem roadsideConstructionControlBanBoundary :
    roadsideConstructionControlBan true true false = true ∧ roadsideConstructionControlBan true true true = false := by decide

example : roadsideConstructionControlBan true true false = true := by decide
example : roadsideConstructionControlBan true true true = false := by decide

end LocalLaw.«辽宁省».«沈阳市».«沈阳市公路路政管理条例».Extra22
