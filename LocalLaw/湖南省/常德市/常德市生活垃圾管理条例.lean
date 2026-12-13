import Std

/- 《常德市生活垃圾管理条例》
常德市人民代表大会常务委员会 · 索引公布日 2022-08-23，施行日 2022-10-01
https://flk.npc.gov.cn/detail?id=ff808181831d241801833ef715ee50ce
-/

namespace LocalLaw.«湖南省».«常德市».«常德市生活垃圾管理条例»

/- 原文
第十六条　实行生活垃圾投放管理责任人制度。投放管理责任人按照下列规定确定：
（一）城镇居住区由物业服务企业管理的，物业服务企业为投放管理责任人；业主自行管理物业的，业主委员会为投放管理责任人。
（二）公共场所、公共建筑（设施）及其管理范围，经营管理单位为投放管理责任人；无经营管理单位的，村民委员会、居民委员会为投放管理责任人。
（三）机关和企事业单位院落，委托物业服务企业实施物业管理的，物业服务企业为投放管理责任人；未委托物业服务企业实施物业管理的，单位为投放管理责任人。
（四）住宅范围内，房屋所有人或者使用人为投放管理责任人。
（五）河流、水库、城市河道、明渠水面及其沿岸地带，管理单位为投放管理责任人。
按照前款规定不能确定投放管理责任人的，由所在地乡镇人民政府、街道办事处确定。
-/

/- 城镇居住区生活垃圾投放管理。物业服务企业管理时由该企业负责，业主自行管理时由业主委员会负责 -/
inductive UrbanPropertyManagement where
  | propertyServiceCompany
  | ownersSelfManage
  deriving DecidableEq

inductive UrbanDisposalManager where
  | propertyServiceCompany
  | ownersCommittee
  deriving DecidableEq

def urbanDisposalManager : UrbanPropertyManagement → UrbanDisposalManager
  | .propertyServiceCompany => .propertyServiceCompany
  | .ownersSelfManage => .ownersCommittee

theorem urbanSelfManaged_ownersCommittee :
    urbanDisposalManager .ownersSelfManage = .ownersCommittee := rfl

example : urbanDisposalManager .propertyServiceCompany = .propertyServiceCompany := rfl
example : urbanDisposalManager .propertyServiceCompany ≠ .ownersCommittee := by decide

/- 原文
第三十二条　城市管理部门未派驻执法机构或者执法人员的乡镇辖区内，由城市管理部门依法实施的违反生活垃圾管理的行政处罚，由乡镇人民政府实施。
-/

/- 乡镇生活垃圾行政处罚权。对依法由城管部门实施的生活垃圾管理行政处罚，乡镇辖区没有派驻城管执法机构或人员时，由乡镇政府实施 -/
def townshipImplementsWastePenalty
    (withinTownship ordinarilyCityManagementPenalty postedAgency postedOfficer : Bool) : Bool :=
  withinTownship && ordinarilyCityManagementPenalty && !(postedAgency || postedOfficer)

theorem townshipActs_withoutCityManagementPosting :
    townshipImplementsWastePenalty true true false false = true := by decide

example : townshipImplementsWastePenalty true true false true = false := by decide
example : townshipImplementsWastePenalty true false false false = false := by decide

end LocalLaw.«湖南省».«常德市».«常德市生活垃圾管理条例»
