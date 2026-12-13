import Std

/- 《伊春市城乡规划条例》
伊春市人民代表大会常务委员会 · 索引公布日 2018-10-25，施行日 2020-01-01
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e91cba713703d
-/

namespace LocalLaw.«黑龙江省».«伊春市».«伊春市城乡规划条例»

/- 原文
第四十八条　对县（市）城乡规划主管部门违法审批的建设项目，市城乡规划主管部门可以直接撤销或者责令其自行撤销行政许可或者批准决定。
县（市）城乡规划主管部门依法应当作出行政许可或者批准决定而未作出的，市城乡规划主管部门有权责令其作出准予行政许可决定或者批准决定，也可以建议县（市）人民政府责令其作出准予行政许可或者批准决定。
-/

/- 县（市）城乡规划主管部门作出违法审批或遗漏依法应作决定。违法审批可以由市主管部门直接撤销或责令县（市）主管部门撤销，遗漏决定可以由市主管部门责令作出或建议县（市）政府责令作出 -/
inductive Article48Response where
  | revokeDirectly
  | orderRevocation
  | orderApproval
  | recommendGovernmentOrder

def article48Authorized (unlawfulApproval omittedRequiredApproval : Bool) :
    Article48Response → Bool
  | .revokeDirectly | .orderRevocation => unlawfulApproval
  | .orderApproval | .recommendGovernmentOrder => omittedRequiredApproval

theorem article48DirectRevocationRequiresUnlawfulApproval
    (unlawfulApproval omittedRequiredApproval : Bool)
    (h : article48Authorized unlawfulApproval omittedRequiredApproval .revokeDirectly = true) :
    unlawfulApproval = true := h

example : article48Authorized false true .recommendGovernmentOrder = true := by decide
example : article48Authorized false true .revokeDirectly = false := by decide

/- 原文
第五十四条　违反本条例，在市、县（市）、镇规划区内，建设单位或者个人未取得建设工程规划许可证或者未按照建设工程规划许可证规定进行建设的，由县级以上人民政府城管执法部门责令停止建设。
违法建设工程尚可采取改正措施消除对规划实施影响的，由县级以上人民政府城管执法部门责令限期改正，并处建设工程造价百分之五以上百分之十以下的罚款，改正后应当及时补办相关手续；无法采取改正措施消除影响的，由县级以上人民政府城管执法部门责令限期拆除，逾期不拆除的，由政府责成相关部门依法强制拆除，并处建设工程造价百分之十的罚款；不能拆除的，没收实物或者违法收入，可以并处建设工程造价百分之五以上百分之十以下的罚款。
前款所称无法采取改正措施消除影响的情形包括：
（一）占用历史文化街区、各级文物保护单位保护范围用地进行建设的；
（二）违反建筑间距、建筑退让城市道路红线、建筑退让用地边界等城市规划管理技术规定或者控制性详细规划确定的强制性内容的；
（三）擅自在建筑物楼顶、退层平台、住宅底层院内进行建设的；
（四）未按照控制性详细规划建设基础设施、公共服务设施而建设其他设施的；
（五）法律、法规规定的无法采取改正措施消除影响的其他情形。
-/

/- 规划区内不符合许可条件的建设在可改正时的补办手续。无许可证或未按许可证建设，且可改正消除规划影响时，改正后应及时补办 -/
def article54MustCompleteFormalities
    (inPlanningArea hasPermit followedPermit canCorrect corrected : Bool) : Bool :=
  inPlanningArea && (!hasPermit || !followedPermit) && canCorrect && corrected

theorem article54FilingFollowsCorrection (inPlanningArea hasPermit followedPermit canCorrect : Bool) :
    article54MustCompleteFormalities inPlanningArea hasPermit followedPermit canCorrect false = false := by
  simp [article54MustCompleteFormalities]

example : article54MustCompleteFormalities true true false true true = true := by decide
example : article54MustCompleteFormalities true true false true false = false := by decide

end LocalLaw.«黑龙江省».«伊春市».«伊春市城乡规划条例»
