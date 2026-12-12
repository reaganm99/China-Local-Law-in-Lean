import Std

/- 《广西壮族自治区野生动物保护条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2023-05-26，施行日 2023-07-01
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a8db40b612154
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区野生动物保护条例»

/- 原文
第九条　自治区人民政府根据野生动物及其栖息地的分布状况，依法将野生动物重要栖息地划入国家公园、自然保护区等自然保护地，保护、恢复和改善野生动物生存环境。
对不具备划定自然保护地条件的，县级以上人民政府可以采取划定禁猎（渔）区、特定野生动物栖息地或者规定禁猎（渔）期等措施予以保护。
禁猎（渔）区、特定野生动物栖息地所在地的县级以上人民政府应当根据主要保护对象，明确保护范围，制定保护措施，设立保护标志。
-/

/- 禁猎（渔）区及特定栖息地的地方行政管理。所在地县级以上人民政府应明确保护范围、制定措施并设立标志。 -/
def localSiteDuty (closedArea designatedHabitat localJurisdiction : Bool) : Bool :=
  (closedArea || designatedHabitat) && localJurisdiction

def localSiteCompliance (closedArea designatedHabitat localJurisdiction
    scopeDefined measuresMade protectionSign : Bool) : Prop :=
  (!localSiteDuty closedArea designatedHabitat localJurisdiction ||
    (scopeDefined && measuresMade && protectionSign)) = true

theorem localClosedAreaRequiresSign (habitat scopeDefined measuresMade sign : Bool)
    (compliance : localSiteCompliance true habitat true scopeDefined measuresMade sign) :
    sign = true := by
  cases sign <;> simp [localSiteCompliance, localSiteDuty] at compliance ⊢

example : localSiteCompliance false true true true true true := by unfold localSiteCompliance; decide
example : ¬ localSiteCompliance false true true true false true := by unfold localSiteCompliance; decide

/- 原文
第三十一条　县级以上人民政府野生动物保护主管部门或者其他有关部门有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：
（一）不依法核发特许猎捕证、狩猎证、人工繁育许可证、批准文件、备案文件、专用标识等的；
（二）发现违法行为或者接到对违法行为的举报、控告不依法处理的；
（三）不依法移送野生动物违法案件的；
（四）有其他玩忽职守、滥用职权、徇私舞弊行为的。
-/

/- 主管部门及其他有关部门责任人员的处分。在本条所列部门范围内，存在违法发证、未依法处理违法行为、未依法移送案件或其他列举的失职行为，依法处分直接责任人员。 -/
def disciplineApplies (coveredDepartment unlawfulIssuance failureToHandle
    failureToTransfer otherMisconduct : Bool) : Bool :=
  coveredDepartment &&
    (unlawfulIssuance || failureToHandle || failureToTransfer || otherMisconduct)

theorem failureToTransferTriggersDiscipline (issuance handling other : Bool) :
    disciplineApplies true issuance handling true other = true := by
  simp [disciplineApplies]

example : disciplineApplies true false true false false = true := by decide
example : disciplineApplies true false false false false = false := by decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区野生动物保护条例»
