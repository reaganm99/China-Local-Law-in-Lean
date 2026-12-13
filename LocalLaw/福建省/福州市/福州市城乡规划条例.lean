import Std

/- 《福州市城乡规划条例》
福州市人民代表大会常务委员会 · 国家库快照版本 4028abcc6127779301612802d94b4479
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802d94b4479
-/

namespace LocalLaw.«福建省».«福州市».«福州市城乡规划条例»

/- 原文
第一条　为了加强城乡规划管理，统筹协调城乡空间布局，改善人居环境，保护历史文化和生态环境，促进城乡经济社会全面协调可持续发展，加快建设滨海滨江现代化国际大都市，根据《中华人民共和国城乡规划法》、《福建省实施\<中华人民共和国城乡规划法\>办法》和有关法律、法规，结合本市实际，制定本条例。
-/

/- 立法目的。0至3分别表示空间布局统筹、人居环境改善、历史文化保护和生态环境保护。 -/
def rule1 (goal : Nat) : Bool := goal ≤ 3

theorem ecologicalProtectionPlanningGoal : rule1 3 = true := by decide

example : rule1 3 = true := by decide
example : rule1 4 = false := by decide

/- 原文
第七条　建立健全城乡规划制定、实施、修改和监督检查的公众参与制度，通过论证会、听证会和其他方式、渠道，广泛听取专家和公众意见。
城乡规划主管部门应当建立规划信息公开平台，及时依法公布批准的城乡规划及相关规划信息，但依法不得公开的除外。
-/

/- 获批规划公开。对已获批且依法可以公开的城乡规划应及时公布。 -/
def rule7 (approved confidentialByLaw : Bool) : Bool := approved && !confidentialByLaw

theorem approvedPlanningInformationPublished : rule7 true false = true := by decide

example : rule7 true false = true := by decide
example : rule7 true true = false := by decide

/- 原文
第二十五条　市确定的重大建设项目，确需在城乡规划确定的建设用地范围以外选址的，应当委托具有相应资质的城乡规划编制单位出具选址可行性论证报告后，由城乡规划主管部门组织论证，确定是否核发项目选址意见书。
-/

/- 建设用地范围外重大项目选址论证。确需在规划建设用地外选址的市定重大项目，需由有资质单位先出具报告，再由主管部门组织论证。 -/
def rule25 (major outsideNeeded qualifiedReport authorityReview : Bool) : Bool := major && outsideNeeded && qualifiedReport && authorityReview

theorem outsideLandProjectRequiresReport : rule25 true true true true = true := by decide

example : rule25 true true true true = true := by decide
example : rule25 true true false true = false := by decide

/- 原文
第三十五条　建设单位应当在建设工地的明显位置公示该建设项目的建设工程规划总平面图及其主要规划技术指标，建设工程竣工前不得损毁公示牌。国家保密工程、军事设施等法律、行政法规规定不得公开的除外。
-/

/- 工地公示。依法可公开时建设单位应在显著位置公示总平面图与主要技术指标。 -/
def rule35 (disclosable visible sitePlan mainIndicators : Bool) : Bool := disclosable && visible && sitePlan && mainIndicators

theorem visibleSitePlanningDisclosure : rule35 true true true true = true := by decide

example : rule35 true true true true = true := by decide
example : rule35 true true true false = false := by decide

/- 原文
第四十三条　除下列情形之外，不得修改控制性详细规划：
（一）因总体规划发生变化，对规划控制区的功能和布局产生重大影响，确需修改的；
（二）因基础设施、公共服务设施、国家和省、市重大项目建设对控制性详细规划控制区功能和布局产生重大影响，确需修改的；
（三）经评估，原控制性详细规划确需修改的；
（四）法律、法规规定的其他情形。
-/

/- 控制性详细规划修改。总体规划变化或重大建设影响均需具备重大影响和确需修改，也保留评估和法定事由。 -/
def rule43 (overallChange majorConstruction majorImpact necessary evaluationRequires statutoryGround : Bool) : Bool := ((overallChange || majorConstruction) && majorImpact && necessary) || evaluationRequires || statutoryGround

theorem evaluationSupportsPlanAmendment : rule43 false false false false true false = true := by decide

example : rule43 false false false false true false = true := by decide
example : rule43 true false true false false false = false := by decide

/- 原文
第五十条　对违反本条例规定的行为，《中华人民共和国城乡规划法》、《福建省实施\<中华人民共和国城乡规划法\>办法》等有关法律、法规已有规定的，从其规定。
城乡规划主管部门对违反本条例规定的行为实施行政处罚。依法由行使相对集中行政处罚权机关实施行政处罚的，从其规定。
-/

/- 相对集中行政处罚权。依法相对集中时由行使相对集中处罚权的机关实施，否则由规划主管部门实施。 -/
def rule50 (centralized : Bool) (authority : Nat) : Bool := if centralized then authority == 1 else authority == 0

theorem centralizedAuthorityApplies : rule50 true 1 = true := by decide

example : rule50 true 1 = true := by decide
example : rule50 true 0 = false := by decide

/- 原文
第五十一条　采取没收违法建筑物、构筑物或者违法收入处罚的，在作出没收处罚决定后，应当将没收的违法建筑物、构筑物或者违法收入按照有关规定处理。
-/

/- 没收物与收入的处置顺序。应在作出没收处罚决定后依规定处理没收对象。 -/
def rule51 (decisionTime disposalTime : Nat) (accordingToRules : Bool) : Bool := (decisionTime < disposalTime) && accordingToRules

theorem disposalFollowsConfiscationDecision : rule51 1 2 true = true := by decide

example : rule51 1 2 true = true := by decide
example : rule51 2 1 true = false := by decide

/- 原文
第五十三条　未取得建设工程规划许可证或者未按照建设工程规划许可证的规定进行建设的单位或者个人，接到城乡规划主管部门停止建设通知书或者限期拆除的决定书后，当事人不停止建设或者逾期不拆除的，由市、县（市、区）人民政府责成有关部门依法采取查封施工现场、强制拆除等强制措施。
-/

/- 政府责成执行。违建在收到相应文书后不停建或逾期不拆除时，由相应政府责成部门依法执行。 -/
def rule53 (unlawfulBuild stopNotice continues demolitionDecision overdue : Bool) : Bool := unlawfulBuild && ((stopNotice && continues) || (demolitionDecision && overdue))

theorem continuedWorkAfterNotice : rule53 true true true false false = true := by decide

example : rule53 true true true false false = true := by decide
example : rule53 true false true false false = false := by decide

/- 原文
第五十五条　本条例自2015年12月1日起施行，1997年8月29日福州市第十届人民代表大会常务委员会第三十一次会议通过，1999年10月22日福建省第九届人民代表大会常务委员会第十四次会议批准的《福州市城市规划管理条例》同时废止。
-/

/- 施行日。2015年12月1日同时触发本条例施行及原城市规划管理条例废止。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def rule55 (date : Nat) (event : Nat) : Bool := (date ≥ 20151201) && (event == 0 || event == 1)

theorem newAndFormerOrdinanceTransition : rule55 20151201 1 = true := by decide

example : rule55 20151201 1 = true := by decide
example : rule55 20151130 1 = false := by decide

end LocalLaw.«福建省».«福州市».«福州市城乡规划条例»
