import Std

/- 《烟台市养犬管理条例》
烟台市人民代表大会常务委员会 · 索引公布日 2021-09-30，施行日 2022-01-01
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d36570fc33f08
-/

namespace LocalLaw.«山东省».«烟台市».«烟台市养犬管理条例»

/- 原文
第七条　任何单位和个人有权劝阻、监督或者通过12345、110电话和政务服务平台举报违反本条例的行为。
受理举报的部门应当对举报人信息予以保密，保护举报人的合法权益。
-/

/- 举报渠道。单位和个人可通过12345、110电话和政务服务平台举报。 -/
def listedReportingChannel (channel : Nat) : Bool := channel == 12345 || channel == 110 || channel == 0
theorem governmentPlatformSupportsReporting : listedReportingChannel 0 = true := by decide
example : listedReportingChannel 12345 = true := by decide
example : listedReportingChannel 119 = false := by decide

/- 原文
第十条　在重点管理区内养犬的，每户限养一只。
重点管理区内，除本条例第二条第二款所列情形外，其他单位不得养犬。
-/

/- 重点管理区住户数量。重点管理区每户限养一只。 -/
def exceedsHouseholdLimit (keyArea : Bool) (dogs : Nat) : Bool := keyArea && 1 < dogs
theorem twoDogsExceedHouseholdLimit : exceedsHouseholdLimit true 2 = true := by decide
example : exceedsHouseholdLimit true 3 = true := by decide
example : exceedsHouseholdLimit true 1 = false := by decide

/- 原文
第十四条　养犬登记证的有效期为一年。期满需要继续养犬的，在有效期届满前三十日内，养犬人应当凭犬只狂犬病免疫证明和养犬登记证，办理犬只续养手续。
-/

/- 换证申请时段。期满继续养犬的，办理犬只续养手续的期间为有效期届满前三十日内。 -/
def renewalWindow (daysBeforeExpiry : Nat) : Bool := 0 < daysBeforeExpiry && daysBeforeExpiry ≤ 30
theorem thirtyDaysBeforeExpiryInWindow : renewalWindow 30 = true := by decide
example : renewalWindow 1 = true := by decide
example : renewalWindow 31 = false := by decide

/- 原文
第十五条　在重点管理区内，养犬登记和办理犬只续养手续应当向公安机关交纳养犬管理服务费。养犬管理服务费的收取按照有关规定报省有关部门批准后执行。
-/

/- 服务费收取程序。养犬管理服务费的收取须经省有关部门批准后执行。 -/
def feeCollectionProcedureSatisfied (applicationFiled provincialApproval : Bool) : Bool := applicationFiled && provincialApproval
theorem approvalRequiredBeforeFeeCollection (filed : Bool) : feeCollectionProcedureSatisfied filed false = false := by cases filed <;> rfl
example : feeCollectionProcedureSatisfied true true = true := by decide
example : feeCollectionProcedureSatisfied true false = false := by decide

/- 原文
第十七条　下列场所，除专门为犬只提供服务的区域外，禁止饲养犬只和携犬进入：
（一）机关办公、医疗保健、教育培训、金融机构、烈士陵园等；
（二）图书馆、博物馆、体育场馆、纪念馆、科技馆、美术馆、少年宫、文化宫、影剧院、会展中心、海水浴场等；
（三）饭店、宾馆、商场、超市等；
（四）除出租车以外的公共交通工具，候车（机、船）室；
（五）法律、法规规定的其他场所。
前款规定场所的经营管理者，应当设置禁止携犬进入的明显标识。其他场所的经营管理者，可以禁止携犬进入。
盲人携带导盲犬不受第一款、第二款的限制。
-/

/- 场所管理者设置标识。所列场所的经营管理者设置禁止携犬进入的明显标识，专为犬只提供服务的区域除外。 -/
def mustDisplayDogEntrySign (listedPremises dogServiceArea : Bool) : Bool := listedPremises && !dogServiceArea
theorem dogServiceAreaExemptFromSignRule (listed : Bool) : mustDisplayDogEntrySign listed true = false := by cases listed <;> rfl
example : mustDisplayDogEntrySign true false = true := by decide
example : mustDisplayDogEntrySign false false = false := by decide

/- 原文
第二十九条　本条例规定的行政处罚，按照相对集中行政处罚权的有关规定，应当由综合行政执法部门处罚的，依照其规定。
-/

/- 处罚权相对集中。有关规定将行政处罚权相对集中至综合行政执法部门的，依照相应规定。 -/
def applyConcentratedEnforcement (ordinancePenalty centralizedAssignment : Bool) : Bool := ordinancePenalty && centralizedAssignment
theorem centralizedAssignmentApplies : applyConcentratedEnforcement true true = true := by decide
example : applyConcentratedEnforcement true true = true := by decide
example : applyConcentratedEnforcement true false = false := by decide

end LocalLaw.«山东省».«烟台市».«烟台市养犬管理条例»
