import Std

/- 《大庆市文明行为促进条例》
大庆市人民代表大会常务委员会 · 索引公布日 2023-05-10，施行日 2023-07-01
https://flk.npc.gov.cn/detail?id=ff808181883217dd01885611675c687c
-/

namespace LocalLaw.«黑龙江省».«大庆市».«大庆市文明行为促进条例»

/- 原文
第三十条　在维护公共卫生方面，重点治理下列不文明行为：
（一）随意倾倒生活垃圾，违反垃圾分类规定；
（二）随地吐痰、便溺，乱扔烟头、果皮、饮料瓶等废弃物；
（三）在禁止吸烟场所或者区域内吸烟；
（四）在树木、建筑物、构筑物、市政设施及地面上乱喷涂、乱刻画、乱张贴；
（五）在道路及其他公共场所的护栏、电线杆、树木、绿篱等处晾晒衣物或者吊挂物品。
-/

/- 禁烟场所及区域。在禁止吸烟场所或者区域内吸烟属于公共卫生重点治理行为 -/
def smokingTarget (smoking prohibitedArea : Bool) : Bool :=
  smoking && prohibitedArea

theorem smokingInProhibitedArea : smokingTarget true true = true := by decide

example : smokingTarget true true = true := by decide
example : smokingTarget true false = false := by decide
example : smokingTarget false true = false := by decide

/- 原文
第四十三条　违反本条例规定实施不文明行为，依法应当给予行政处罚的，由相关行政执法部门依照有关法律、法规的规定，予以处罚。
-/

/- 行政处罚适用前提。违反条例实施不文明行为且依法应当给予行政处罚时由相关执法部门依法处罚 -/
def penaltyRuleApplies (ordinanceViolation legallyPunishable : Bool) : Bool :=
  ordinanceViolation && legallyPunishable

theorem penaltyRequiresLegalGround (violation : Bool) :
    penaltyRuleApplies violation false = false := by
  cases violation <;> decide

example : penaltyRuleApplies true true = true := by decide
example : penaltyRuleApplies true false = false := by decide

end LocalLaw.«黑龙江省».«大庆市».«大庆市文明行为促进条例»
