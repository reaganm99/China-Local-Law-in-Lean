import Std

/- 《呼和浩特市爱国卫生工作条例》
呼和浩特市人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161282003126189
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282003126189
-/

namespace LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市爱国卫生工作条例»

/- 原文
第五条　 市和旗县区爱国卫生运动委员会(以下简称爱卫会)在同级人民政府的领导下,组织开展辖区内的爱国卫生工作。
呼和浩特经济技术开发区和呼和浩特金山高新技术产业开发区，负责所辖区域内的爱国卫生工作。
-/

/- 行政组织职责。市及旗县区爱卫会在同级政府领导下组织辖区工作，两开发区负责所辖区域工作。 -/
def committeeOrganizes (municipalOrCountyCommittee inJurisdiction underPeerGovernment : Bool) : Bool :=
  municipalOrCountyCommittee && inJurisdiction && underPeerGovernment

theorem municipal_organization_requires_local_scope_and_leadership
    (localArea leadership : Bool) (h : committeeOrganizes true localArea leadership = true) :
    localArea = true ∧ leadership = true := by
  cases localArea <;> cases leadership <;> simp_all [committeeOrganizes]

example : committeeOrganizes true true true = true := by decide
example : committeeOrganizes true false true = false := by decide

/- 原文
第十四条　 实行市容环境卫生责任区制度的区域，责任人应当包市容环境卫生、包绿化美化、包管理，严格落实“门前三包”责任。
-/

/- 环境卫生责任区制度。制度适用区域的责任人须履行市容环境卫生、绿化美化和管理三项责任。 -/
def fulfilsAreaDuties (covered sanitation landscaping management : Bool) : Bool :=
  !covered || (sanitation && landscaping && management)

theorem all_three_duties_apply_in_covered_area
    (sanitation landscaping management : Bool)
    (h : fulfilsAreaDuties true sanitation landscaping management = true) :
    sanitation = true ∧ landscaping = true ∧ management = true := by
  cases sanitation <;> cases landscaping <;> cases management <;>
    simp_all [fulfilsAreaDuties]

example : fulfilsAreaDuties true true true true = true := by decide
example : fulfilsAreaDuties true true false true = false := by decide

end LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市爱国卫生工作条例»
