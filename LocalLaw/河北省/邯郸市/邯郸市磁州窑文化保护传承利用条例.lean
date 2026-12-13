import Std

/- 《邯郸市磁州窑文化保护传承利用条例》
邯郸市人民代表大会常务委员会 · 索引公布日 2024-10-10，施行日 2024-11-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ae5d5a396664
-/

namespace LocalLaw.«河北省».«邯郸市».«邯郸市磁州窑文化保护传承利用条例»

/- 原文
第十条　下列与磁州窑文化相关的资源，由市人民政府文化和旅游主管部门直接列入保护名录草案，报市人民政府核准公布：
（一）已经公布的不可移动文物；
（二）已经认定的可移动文物；
（三）已经公布为历史建筑的建筑物、构筑物；
（四）已经公布为工业遗产的窑址、厂址、矿场等工业文化遗存；
（五）已经公布的非物质文化遗产代表性项目及其代表性传承人、工艺美术大师；
（六）法律、法规规定应当保护的其他磁州窑文化资源。
-/

/- 直接列入保护名录草案的范围。资源须与磁州窑文化相关，并属于所列六类之一 -/
def directDraftEntry (related : Bool)
    (immovable movable building industrial intangible statutory : Bool) : Bool :=
  related && (immovable || movable || building || industrial || intangible || statutory)

theorem directDraftOfRecognizedMovable (immovable building industrial intangible statutory : Bool) :
    directDraftEntry true immovable true building industrial intangible statutory = true := by
  cases immovable <;> rfl

example : directDraftEntry true false false true false false false = true := by decide
example : directDraftEntry false false true false false false false = false := by decide

/- 原文
第十三条　磁州窑文化资源保护名录实行动态管理。已列入保护名录的磁州窑文化资源，有下列情形之一的，应当退出保护名录：
（一）磁州窑文化资源灭失或者丧失保护价值的；
（二）非物质文化遗产代表性传承人、技艺代表人或者工艺美术大师被依法取消资格的；
（三）其他应当退出保护名录的情形。
有上述情形之一的，由磁州窑文化资源所在地县级人民政府文化和旅游主管部门核实，经市人民政府文化和旅游主管部门审查，报请市人民政府核准后退出保护名录，并向社会公布。
-/

/- 退出保护名录与审批。已列入保护名录且存在灭失、丧失保护价值、依法取消资格或其他退出事由时应退出，经所在地县级主管部门核实、市级主管部门审查及市政府核准后执行退出并公布 -/
def requiredExit (listed lost lostValue qualificationRemoved otherGround : Bool) : Bool :=
  listed && (lost || lostValue || qualificationRemoved || otherGround)

def exitAndPublish (required countyVerified cityReviewed cityApproved : Bool) : Prop :=
  required = true ∧ countyVerified = true ∧ cityReviewed = true ∧ cityApproved = true

theorem exitRequiresCityApproval (required countyVerified cityReviewed cityApproved : Bool)
    (ready : exitAndPublish required countyVerified cityReviewed cityApproved) :
    cityApproved = true := ready.2.2.2

example : exitAndPublish (requiredExit true true false false false) true true true := by
  unfold exitAndPublish requiredExit
  decide
example : ¬ exitAndPublish (requiredExit true false true false false) true true false := by
  unfold exitAndPublish requiredExit
  decide

end LocalLaw.«河北省».«邯郸市».«邯郸市磁州窑文化保护传承利用条例»
