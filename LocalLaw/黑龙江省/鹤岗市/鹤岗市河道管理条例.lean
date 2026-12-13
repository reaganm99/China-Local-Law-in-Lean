import Std

/- 《鹤岗市河道管理条例》
鹤岗市人民代表大会常务委员会 · 索引公布日 2026-09-22，施行日 2026-09-22
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143c812de6cd1
-/

namespace LocalLaw.«黑龙江省».«鹤岗市».«鹤岗市河道管理条例»

/- 原文
第十三条　河道管理范围内从事下列活动，应当经市、县水行政主管部门审查批准，涉及其他部门的，由水行政主管部门会同有关部门批准：
（一）采砂、取土、淘金、弃置砂石或者淤泥；
（二）爆破、钻探、挖筑鱼塘；
（三）在河道滩地存放物料、开采地下资源及进行考古发掘；
（四）法律、法规规定的其他情形。
-/

/- 河道管理范围内考古发掘的审批。在河道管理范围内进行考古发掘须经水行政主管部门审查批准，涉及其他部门时须会同有关部门批准。 -/
def archaeologyApprovalSatisfied (inRiverArea otherDepartmentsInvolved
    waterAuthorityApproved jointApproval : Bool) : Bool :=
  !inRiverArea || (waterAuthorityApproved && (!otherDepartmentsInvolved || jointApproval))

theorem soleApprovalInsufficientWhenOtherDepartmentsInvolved :
    archaeologyApprovalSatisfied true true true false = false := by decide

example : archaeologyApprovalSatisfied true true true true = true := by decide
example : archaeologyApprovalSatisfied true false false false = false := by decide

/- 原文
第二十一条　河道采砂管理实行政府行政首长负责制，严格执行规划制度、许可制度。
建立属地主管、行业监管的河道采砂监管机制，由水行政主管部门牵头，会同自然资源、交通运输、公安、海事等行政主管部门负责本行政区域内的河道采砂执法监管工作。
-/

/- 河道采砂的规划和许可。河道采砂管理应同时严格执行规划制度和许可制度。 -/
def sandMiningSystemsImplemented (planning licensing : Bool) : Bool :=
  planning && licensing

theorem planningAloneInsufficientForSandMiningManagement :
    sandMiningSystemsImplemented true false = false := by decide

example : sandMiningSystemsImplemented true true = true := by decide
example : sandMiningSystemsImplemented false true = false := by decide

end LocalLaw.«黑龙江省».«鹤岗市».«鹤岗市河道管理条例»
