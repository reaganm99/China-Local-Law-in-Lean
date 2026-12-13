import Std

/- 《沧州市禁止燃放烟花爆竹规定》
沧州市人民代表大会常务委员会 · 索引公布日 2020-12-03，施行日 2021-01-01
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac822c1c21987
-/

namespace LocalLaw.«河北省».«沧州市».«沧州市禁止燃放烟花爆竹规定»

/- 原文
第六条　市、县级人民政府负责统筹协调禁止燃放烟花爆竹工作。
乡（镇）人民政府、街道办事处应当将禁止燃放烟花爆竹工作纳入基层社会治安综合治理范围，加强组织协调和指导监督。
市、县、乡级人民政府应当将禁止燃放烟花爆竹的相关经费列入同级财政预算。
-/

/- 第三款经费列入同级财政预算义务。按人民政府层级及经费用途判断第三款预算义务。 -/
inductive BudgetAuthority where
  | city | county | township | subdistrict

def relatedFundingBudgetRequired (authority : BudgetAuthority) (relatedFunding : Bool) : Bool :=
  match authority with
  | .city | .county | .township => relatedFunding
  | .subdistrict => false

theorem relatedFundingAtGovernmentLevels :
    relatedFundingBudgetRequired .city true = true ∧
    relatedFundingBudgetRequired .county true = true ∧
    relatedFundingBudgetRequired .township true = true := by decide

example : relatedFundingBudgetRequired .township true = true := by decide
example : relatedFundingBudgetRequired .subdistrict true = false := by decide
example : relatedFundingBudgetRequired .county false = false := by decide

/- 原文
第十一条　任何单位和个人对违法燃放烟花爆竹的行为，有权向公安机关举报。公安机关应设立专门的举报电话，收到举报后应当按职责权限及时调查处理或移交相关部门处理。
举报线索经调查属实的，应当给予奖励，具体办法由市、县级人民政府制定。
-/

/- 第二款举报奖励。举报线索经调查属实后触发奖励义务，奖励办法由市、县级人民政府制定。 -/
inductive LeadReview where
  | pending | unsubstantiated | confirmed

def rewardRequired (reported : Bool) (review : LeadReview) : Bool :=
  match review with
  | .confirmed => reported
  | .pending | .unsubstantiated => false

theorem confirmedLeadQualifies :
    rewardRequired true .confirmed = true ∧
    rewardRequired true .pending = false ∧
    rewardRequired true .unsubstantiated = false := by decide

example : rewardRequired true .confirmed = true := by decide
example : rewardRequired true .pending = false := by decide
example : rewardRequired false .confirmed = false := by decide

end LocalLaw.«河北省».«沧州市».«沧州市禁止燃放烟花爆竹规定»


/- 《沧州市禁止燃放烟花爆竹规定》
沧州市人民代表大会常务委员会 · 索引公布日 2020-12-03，施行日 2021-01-01
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac822c1c21987
-/

namespace LocalLaw.«河北省».«沧州市».«沧州市禁止燃放烟花爆竹规定».Extra4

/- 原文
第四条　本市行政区域内，下列地点禁止燃放烟花爆竹：
（一）机关、事业单位办公场所；
（二）文物保护单位、公共文化设施；
（三）车站、码头、飞机场等交通枢纽，高速公路、隧道、高架路、立交桥，轨道交通设施以及铁路线路安全保护区内；
（四）易燃易爆危险物品生产、储存场所；
（五）输变电设施安全保护区内；
（六）医疗机构、养老机构、幼儿园、学校、福利院、殡仪馆；
（七）森林、公共绿地等重点防火区，大中型水库管理区、饮用水水源保护区；
（八）商场、集贸市场、风景名胜区、公园等人员密集场所；
（九）市、县级人民政府规定的其他地点。
前款所列地点，市、县级人民政府应当组织设置禁止燃放烟花爆竹的统一警示标识，并做好安全提示和防范工作。
-/

/- 办公场所与公共文化设施的禁放规则及警示标识。机关和事业单位办公场所、文物保护单位和公共文化设施属于禁放地点；市、县级人民政府组织设置统一警示标识。 -/
inductive Art4Site where
  | governmentOffice | publicInstitutionOffice | protectedCulturalSite
  | publicCultureFacility | other
  deriving DecidableEq

def art4ListedSite : Art4Site → Bool
  | .governmentOffice | .publicInstitutionOffice
  | .protectedCulturalSite | .publicCultureFacility => true
  | .other => false

def art4UniformSignDue (withinCity otherStatutorySite : Bool) (site : Art4Site) : Bool :=
  withinCity && (art4ListedSite site || otherStatutorySite)

theorem publicCultureSiteIsProhibited :
    art4ListedSite .publicCultureFacility = true := rfl

example : art4UniformSignDue true false .governmentOffice = true := rfl
example : art4UniformSignDue false false .governmentOffice = false := rfl

end LocalLaw.«河北省».«沧州市».«沧州市禁止燃放烟花爆竹规定».Extra4
