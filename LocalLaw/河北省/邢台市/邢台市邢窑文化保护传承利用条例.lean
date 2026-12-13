import Std

/- 《邢台市邢窑文化保护传承利用条例》
邢台市人民代表大会常务委员会 · 索引公布日 2024-10-09，施行日 2024-11-01
https://flk.npc.gov.cn/detail?id=ff808181927f09310192ae594c3478ef
-/

namespace LocalLaw.«河北省».«邢台市».«邢台市邢窑文化保护传承利用条例»

/- 原文
第十条　下列与邢窑文化相关的资源应当直接列入保护名录：
（一）已经公布的不可移动文物；
（二）已经认定的可移动文物；
（三）已经公布为历史建筑的建筑物、构筑物；
（四）已经公布为工业遗产的窑址、厂址、矿场等工业文化遗存；
（五）已经公布的非物质文化遗产代表性项目及其代表性传承人、工艺美术大师；
（六）法律、法规规定应当保护的其他邢窑文化资源。
-/

/- 保护名录直接列入。资源与邢窑文化相关，且符合六项所列身份或法定保护情形之一时应直接列入 -/
def shouldListDirectly (related publishedImmovable recognizedMovable publishedHistoric
    publishedIndustrial publishedIntangibleGroup otherwiseProtected : Bool) : Bool :=
  related && (publishedImmovable || recognizedMovable || publishedHistoric ||
    publishedIndustrial || publishedIntangibleGroup || otherwiseProtected)

theorem publishedHistoricBuildingQualifies
    (immovable movable industrial intangible other : Bool) :
    shouldListDirectly true immovable movable true industrial intangible other = true := by
  simp [shouldListDirectly]

example : shouldListDirectly true false true false false false false = true := by decide
example : shouldListDirectly false false true false false false false = false := by decide

/- 原文
第十三条　邢窑文化资源保护名录实行动态管理。已列入保护名录的邢窑文化资源，有下列情形之一的，应当退出保护名录：
（一）邢窑文化资源灭失或者丧失保护价值的；
（二）非物质文化遗产代表性传承人、技艺代表人或者工艺美术大师被依法取消资格的；
（三）其他应当退出保护名录的情形。
有上述情形之一的，由邢窑文化资源所在地县级人民政府文化和旅游主管部门核实，经市人民政府文化和旅游主管部门审查，报请市人民政府核准后退出保护名录，并向社会公布。
-/

/- 保护名录退出及公布。已列入的资源出现法定退出事由后，须经县级主管部门核实、市级主管部门审查及市政府核准，退出后向社会公布 -/
def shouldRemoveAndPublish (listed lost lostProtectionValue qualificationRevoked
    otherGround countyVerified cityReviewed municipalityApproved : Bool) : Bool :=
  listed && (lost || lostProtectionValue || qualificationRevoked || otherGround) &&
    countyVerified && cityReviewed && municipalityApproved

theorem municipalApprovalRequiredForRemoval
    (listed lost lostValue revoked other verified reviewed : Bool) :
    shouldRemoveAndPublish listed lost lostValue revoked other verified reviewed false = false := by
  simp [shouldRemoveAndPublish]

example : shouldRemoveAndPublish true false false true false true true true = true := by decide
example : shouldRemoveAndPublish true false false true false false true true = false := by decide

end LocalLaw.«河北省».«邢台市».«邢台市邢窑文化保护传承利用条例»
