import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《广东省外商投资企业与来料加工企业直通港澳自货自运厂车行政许可规定》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2257c928048c
原文节选
第七条（节选）　企业凭行政许可审批机关批复通知书、直通港澳自货自运厂车审批表以及省公安部门规定的有关材料，半年内到省公安部门办理核发直通港澳自货自运厂车、驾驶员入出境批准通知书和车辆牌照等手续。
直通港澳自货自运厂车材料和期限
-/
-- 直通港澳自货自运厂车材料和期限。批复通知书、审批表及规定材料需齐备，省公安部门办理，起点核实后按整月计。
def carrierPapers_2be31e462720_7 (notice form otherMaterials provincialOffice : Bool) (months : Nat) : Bool :=
  notice && form && otherMaterials && provincialOffice && decide (months ≤ 6)
theorem rule_2be31e462720_7 : carrierPapers_2be31e462720_7 true true true true 6 = true ∧ carrierPapers_2be31e462720_7 true true true true 7 = false := by decide
example : carrierPapers_2be31e462720_7 true true true true 6 = true := by decide
example : carrierPapers_2be31e462720_7 true true true true 7 = false := by decide
example : carrierPapers_2be31e462720_7 true false true true 6 = false := by decide
example : carrierPapers_2be31e462720_7 true true true false 6 = false := by decide

end LocalLaw.Supplement
