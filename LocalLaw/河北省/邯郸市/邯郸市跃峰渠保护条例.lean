import Std

/- 《邯郸市跃峰渠保护条例》
邯郸市人民代表大会常务委员会 · 索引公布日 2021-06-04，施行日 2021-07-01
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a5ff520c8257f
-/

namespace LocalLaw.«河北省».«邯郸市».«邯郸市跃峰渠保护条例»

/- 原文
第八条　跃峰渠工程管理范围内国有土地的管理权和使用权属于跃峰渠管理机构，任何单位和个人不得侵占。
-/

/- 跃峰渠工程管理范围内的国有土地。土地须同时属于国有且位于工程管理范围，跃峰渠管理机构享有管理权和使用权。 -/
inductive Article8RightsHolder where
  | canalManagementAgency
  | outsideArticleScope
  deriving DecidableEq

def article8RightsHolder (withinManagementArea stateOwned : Bool) : Article8RightsHolder :=
  if withinManagementArea && stateOwned then .canalManagementAgency else .outsideArticleScope

theorem management_and_use_rights_on_state_land :
    article8RightsHolder true true = .canalManagementAgency := rfl

example : article8RightsHolder true false = .outsideArticleScope := rfl
example : article8RightsHolder false true = .outsideArticleScope := rfl

/- 原文
第九条　在跃峰渠工程管理范围内从事工程建设活动的，建设单位或个人应当将工程建设方案报送市水行政主管部门审查同意后，方可按照基本建设程序履行审批手续。市水行政主管部门依法对施工进行监督。
穿、跨、临渠的桥梁、道路、管道、缆线、取水、排水、监测等工程设施的建设单位、产权单位或者使用单位，应当对设施进行日常检查和维护，保证其正常运行，发现危害渠道安全、妨碍渠水畅通等情况的，应当及时进行整改、消除安全隐患。
-/

/- 跃峰渠工程管理范围内建设的审批先后顺序。建设单位或个人须将工程建设方案报市水行政主管部门，获审查同意后方可按基本建设程序履行审批手续。 -/
def article9BlocksConstructionApproval
    (withinManagementArea submittedToMunicipalWaterAuthority reviewConsented : Bool) : Bool :=
  withinManagementArea && !(submittedToMunicipalWaterAuthority && reviewConsented)

theorem submitted_plan_alone_does_not_open_approval :
    article9BlocksConstructionApproval true true false = true := rfl

example : article9BlocksConstructionApproval true true true = false := rfl
example : article9BlocksConstructionApproval true false false = true := rfl
example : article9BlocksConstructionApproval false false false = false := rfl

end LocalLaw.«河北省».«邯郸市».«邯郸市跃峰渠保护条例»
