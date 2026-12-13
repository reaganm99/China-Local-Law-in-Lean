import Std

/- 《保定市定窑文化保护传承利用条例》
保定市人民代表大会常务委员会 · 索引公布日 2024-10-10，施行日 2024-11-01
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae561e120b42
-/

namespace LocalLaw.«河北省».«保定市».«保定市定窑文化保护传承利用条例»

/- 原文
第十条　下列与定窑文化相关的资源，由市人民政府文化和旅游主管部门直接列入保护名录草案，报市人民政府核准公布：
（一）已经公布的不可移动文物；
（二）已经认定的可移动文物；
（三）已经公布为历史建筑的建筑物、构筑物；
（四）已经公布为工业遗产的窑址、厂址、矿场等工业文化遗存；
（五）已经公布的非物质文化遗产代表性项目及其代表性传承人、工艺美术大师；
（六）法律、法规规定需要保护的其他定窑文化资源。
-/

/- 直接列入保护名录草案。与定窑文化相关且属于法定六类之一的资源，由市文旅部门直接列入名录草案，报市政府核准公布 -/
def directDraftListing
    (related publishedImmovable recognizedMovable publishedHistoricBuilding
      publishedIndustrialHeritage publishedIntangibleEntryOrBearerOrMaster
      otherwiseProtectedByLaw : Bool) : Bool :=
  related && (publishedImmovable || recognizedMovable || publishedHistoricBuilding ||
    publishedIndustrialHeritage || publishedIntangibleEntryOrBearerOrMaster ||
    otherwiseProtectedByLaw)

theorem publishedImmovableRelicRequiresDingKilnLink
    (related movable building industrial intangible other : Bool) :
    directDraftListing related true movable building industrial intangible other = related := by
  simp [directDraftListing]

example : directDraftListing true false true false false false false = true := by decide
example : directDraftListing true false false false false false false = false := by decide
example : directDraftListing false true false false false false false = false := by decide

/- 原文
第十三条　定窑文化资源保护名录实行动态管理。已列入保护名录的定窑文化资源，有下列情形之一的，应当退出保护名录：
（一）定窑文化资源灭失或者丧失保护价值的；
（二）非物质文化遗产代表性传承人、技艺代表人、工艺美术大师被依法取消资格的；
（三）其他应当退出保护名录的情形。
有上述情形之一的，由定窑文化资源所在地县级人民政府文化和旅游主管部门核实，经市人民政府文化和旅游主管部门审查，报请市人民政府核准后退出保护名录，并向社会公布。
-/

/- 退出保护名录并公布。已列入名录的资源有灭失、丧失保护价值、有关人员资格依法取消或其他应退出情形之一时应退出。退出手续须经县级文旅部门核实、市级文旅部门审查和市政府核准，退出后向社会公布 -/
def requiresRemoval
    (listed destroyed lostValue qualificationLegallyCancelled otherGround : Bool) : Bool :=
  listed && (destroyed || lostValue || qualificationLegallyCancelled || otherGround)

def mayRemoveAndPublish
    (listed destroyed lostValue qualificationLegallyCancelled otherGround
      countyVerification cityReview cityApproval : Bool) : Bool :=
  requiresRemoval listed destroyed lostValue qualificationLegallyCancelled otherGround &&
    countyVerification && cityReview && cityApproval

theorem destroyedResourceStillRequiresCityApproval :
    mayRemoveAndPublish true true false false false true true false = false := by
  decide

example : mayRemoveAndPublish true false false true false true true true = true := by decide
example : mayRemoveAndPublish false true false false false true true true = false := by decide
example : mayRemoveAndPublish true false true false false false true true = false := by decide

end LocalLaw.«河北省».«保定市».«保定市定窑文化保护传承利用条例»
