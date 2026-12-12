import Std

/- 《温州市家政服务条例》
温州市人民代表大会 · 索引公布日 2021-04-07，施行日 2021-08-01
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc94143d4966
-/

namespace LocalLaw.«浙江省».«温州市».«温州市家政服务条例»

/- 原文
第十八条　鼓励发展员工制家政服务机构，支持员工制家政服务机构加强品牌建设和连锁发展。
市、县（市、区）人民政府以及有关单位可以采取下列措施，促进员工制家政服务机构的发展：
（一）提供免费的职业培训；
（二）优先支持建设职工集体宿舍或者提供园区配建的职工宿舍；
（三）对已签订劳动合同且符合其他法定条件的，可以经批准实行特殊工时工作制度；
（四）按照规定给予社会保险和商业保险补贴；
（五）支持拓展多元化融资渠道，鼓励金融机构加大金融和保险扶持力度，降低融资及参保成本；
（六）其他相关促进措施。
-/

/- 第三项特殊工时促进措施。员工制家政机构的特殊工时安排要求劳动合同、其他法定条件和批准 -/
def specialHoursAllowed (employeeBased signed otherLegal approved : Bool) : Prop :=
  employeeBased = true ∧ signed = true ∧ otherLegal = true ∧ approved = true

theorem specialHoursRequiresAllConditions {employeeBased signed otherLegal approved : Bool}
    (h : specialHoursAllowed employeeBased signed otherLegal approved) :
    signed = true ∧ otherLegal = true ∧ approved = true :=
  h.2

example : specialHoursAllowed true true true true := by
  unfold specialHoursAllowed
  decide
example : ¬ specialHoursAllowed true true true false := by
  unfold specialHoursAllowed
  decide

/- 原文
第二十九条　在月子中心、养老服务机构等固定场所集中开展相关服务的，参照本条例执行。
-/

/- 相关服务的参照执行范围。对固定场所集中开展的相关服务设定参照执行规则 -/
def appliesByReference (relatedService fixedSite centralizedDelivery : Bool) : Prop :=
  relatedService = true ∧ fixedSite = true ∧ centralizedDelivery = true

theorem referenceRequiresCentralizedDelivery {relatedService fixedSite : Bool} :
    ¬ appliesByReference relatedService fixedSite false := by
  intro h
  exact Bool.noConfusion h.2.2

example : appliesByReference true true true := by
  unfold appliesByReference
  decide
example : ¬ appliesByReference true false true := by
  unfold appliesByReference
  decide

end LocalLaw.«浙江省».«温州市».«温州市家政服务条例»
