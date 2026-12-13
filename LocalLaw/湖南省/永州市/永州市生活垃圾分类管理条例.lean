import Std

/- 《永州市生活垃圾分类管理条例》
永州市人民代表大会常务委员会 · 索引公布日 2026-08-06，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0610d560905c4
-/

namespace LocalLaw.«湖南省».«永州市».«永州市生活垃圾分类管理条例»

/- 原文
第十三条　生活垃圾分类投放实行管理责任人制度。管理责任人按照下列规定确定：
（一）国家机关、企事业单位等的办公和生产经营场所，委托物业服务企业管理的，物业服务企业为管理责任人；由单位自行管理的，单位为管理责任人；
（二）城镇住宅区，实行物业管理的，物业服务企业为管理责任人；未实行物业管理的，居民委员会或者业主委员会为管理责任人；
（三）农村集中居住区，村民委员会为管理责任人；
（四）机场、车站、码头、广场、道路、公园、旅游景点、公共绿地等公共场所，经营单位或者管理单位为管理责任人；
（五）建设工程的施工现场，施工单位为管理责任人；尚未施工或者工程停工的，建设单位为管理责任人；
（六）大型群众性活动，场地管理单位为管理责任人。
按照前款规定无法确定管理责任人的，由所在地的乡镇人民政府（街道办事处）确定。
-/

/- 第一款第五项。建设工程施工现场由施工单位担任管理责任人，尚未施工或者停工的由建设单位担任 -/
inductive ConstructionResponsibleParty where
  | contractor
  | projectOwner
  deriving DecidableEq

def siteResponsibility (started suspended : Bool) : ConstructionResponsibleParty :=
  if suspended || !started then .projectOwner else .contractor

theorem suspendedSiteResponsibility (started : Bool) :
    siteResponsibility started true = .projectOwner := rfl

example : siteResponsibility false false = .projectOwner := by decide
example : siteResponsibility true false = .contractor := by decide

/- 原文
第三十三条　城市管理和综合执法部门未派驻执法机构或者执法人员的乡镇辖区内，由乡镇人民政府对本条例规定的违法行为实施行政处罚。
-/

/- 乡镇辖区处罚职责。在本乡镇辖区内未派驻执法机构或执法人员时，由乡镇人民政府对条例规定的违法行为实施行政处罚 -/
def townshipPenaltyDuty (localViolation assignedAgency assignedPersonnel : Bool) : Bool :=
  !(assignedAgency || assignedPersonnel) && localViolation

theorem assignedEnforcementExcludesTownshipDuty
    (localViolation assignedAgency assignedPersonnel : Bool)
    (assigned : (assignedAgency || assignedPersonnel) = true) :
    townshipPenaltyDuty localViolation assignedAgency assignedPersonnel = false := by
  unfold townshipPenaltyDuty
  rw [assigned]
  rfl

example : townshipPenaltyDuty true false false = true := by decide
example : townshipPenaltyDuty true true false = false := by decide

end LocalLaw.«湖南省».«永州市».«永州市生活垃圾分类管理条例»
