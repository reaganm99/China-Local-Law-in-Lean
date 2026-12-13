import Std

/- 《滨州市工程建设项目并联审批管理规定》
滨州市人民代表大会常务委员会 · 索引公布日 2020-06-16，施行日 2020-07-01
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732d5ff94239d6
-/

namespace LocalLaw.«山东省».«滨州市».«滨州市工程建设项目并联审批管理规定»

/- 原文
第三条　本规定所称工程建设项目并联审批（以下简称并联审批），是指工程建设项目在立项用地规划许可、工程建设许可、施工许可、竣工验收各阶段，依法需要由多个部门办理的具有关联性的审批事项，分别由发展改革、自然资源规划、行政审批服务和住房城乡建设部门牵头负责，组织协调相关部门联合办理或者集中办理，限时办结的审批方式。
-/

/- 并联审批各阶段的牵头部门。四个审批阶段依次由发展改革、自然资源规划、行政审批服务、住房城乡建设部门牵头。 -/
inductive ApprovalStage where | planning | projectPermit | constructionPermit | acceptance
inductive StageLead where | development | resources | approval | housing deriving DecidableEq
def leadFor : ApprovalStage → StageLead
  | .planning => .development
  | .projectPermit => .resources
  | .constructionPermit => .approval
  | .acceptance => .housing
theorem constructionPermitLead : leadFor .constructionPermit = .approval := by rfl
example : leadFor .planning = .development := by decide
example : leadFor .acceptance ≠ .approval := by decide

/- 原文
第四条　行政审批服务部门是本级人民政府并联审批工作的主管部门，应当承担以下职责：
1.  具体负责工程建设项目审批管理系统的建设、运行和管理，并根据审批需求创新优化系统功能；
2.  负责跨越两个以上审批阶段和同时涉及市、县（市、区）两级审批权限相关事项的协调办理；
3.  负责项目办事流程咨询、申报引导及电子签章、电子签名采集等工作；
4.  在政务服务区域设置综合服务窗口，公布审批流程、事项清单及办事指南；
5.  其他需要主管部门办理的事项。
-/

/- 主管部门综合服务窗口公示。综合服务窗口公开审批流程、事项清单与办事指南。 -/
def windowPublicationComplete (process itemList guide : Bool) : Bool :=
  process && itemList && guide
theorem itemListRequired (process guide : Bool) :
    windowPublicationComplete process false guide = false := by cases process <;> cases guide <;> decide
example : windowPublicationComplete true true true = true := by decide
example : windowPublicationComplete true true false = false := by decide

/- 原文
第五条　发展改革、自然资源规划、行政审批服务和住房城乡建设作为相应阶段的并联审批牵头部门，应当承担以下责任：
1.  主持和协调相关部门具体组织实施本阶段并联审批工作；
2.  负责本阶段窗口受理、信息录入和转送申报材料及提供咨询服务；
3.  明确告知承诺、容缺受理事项清单和承诺办结时限；
4.  组织相关部门进行后台审核、并联审查，向申请人一次性告知补充材料；
5.  督促相关部门及时作出审批决定，统一颁发、送达许可证件；
6.  根据需要组织联合会审、联合勘验、联合验收；
7.  其他需要牵头部门办理的事项。
-/

/- 向申请人一次性告知补充材料。需补材料时，牵头部门须一次性告知申请人。 -/
def meetsSupplementNoticeRule (needed : Bool) (notices : Nat) : Bool :=
  !needed || notices == 1
theorem twoNoticesInsufficient : meetsSupplementNoticeRule true 2 = false := by decide
example : meetsSupplementNoticeRule true 1 = true := by decide
example : meetsSupplementNoticeRule true 0 = false := by decide

/- 原文
第六条　教育、工业和信息化、公安、民政、生态环境、交通运输、水利、文化和旅游、卫生健康、应急管理、城市管理、气象等并联审批相关部门，应当按照牵头部门确定的并联审批流程提供相关材料，参加相关的联合会审、联合勘验、联合验收，在审批时间节点内完成审批。
-/

/- 相关部门材料提交及审批时限。相关部门按照牵头部门确定的流程提供材料，在规定节点内完成审批。 -/
def meetsMaterialAndDeadlineRule (followsProcess suppliesMaterials : Bool)
    (completed deadline : Nat) : Bool :=
  followsProcess && suppliesMaterials && decide (completed ≤ deadline)
theorem lateApprovalFails (completed deadline : Nat) (late : deadline < completed) :
    meetsMaterialAndDeadlineRule true true completed deadline = false := by
  unfold meetsMaterialAndDeadlineRule
  simp [Nat.not_le_of_gt late]
example : meetsMaterialAndDeadlineRule true true 4 4 = true := by decide
example : meetsMaterialAndDeadlineRule true true 5 4 = false := by decide

/- 原文
第十五条　并联审批事项同时涉及市和县（市、区）审批权限的，两级阶段牵头部门均应当按照申请人意愿受理，并由最初受理的牵头部门通过审批管理系统推送至两级相关部门办理。
-/

/- 跨市县两级权限事项推送。跨两级权限时由最初受理的牵头部门通过审批系统向两级相关部门推送。 -/
def crossLevelRoutingComplete (firstReceiver viaSystem sentToCity sentToCounty : Bool) : Bool :=
  firstReceiver && viaSystem && sentToCity && sentToCounty
theorem firstReceiverRoutesBothLevels :
    crossLevelRoutingComplete true true true true = true := by decide
example : crossLevelRoutingComplete true true true false = false := by decide
example : crossLevelRoutingComplete false true true true = false := by decide

/- 原文
第十七条　并联审批事项及其相关工作需要审批部门内设的多个机构办理的，该审批部门应当实行并联办理，限时办结。
-/

/- 部门内多个机构并联限时办理。需要部门内设多个机构办理时，实行并联办理并限时办结。 -/
def meetsInternalProcessingRule (unitCount : Nat) (parallelProcessing onTime : Bool) : Bool :=
  if unitCount ≥ 2 then parallelProcessing && onTime else true
theorem parallelAloneInsufficient : meetsInternalProcessingRule 2 true false = false := by decide
example : meetsInternalProcessingRule 3 true true = true := by decide
example : meetsInternalProcessingRule 3 false true = false := by decide

end LocalLaw.«山东省».«滨州市».«滨州市工程建设项目并联审批管理规定»
