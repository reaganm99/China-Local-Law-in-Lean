import Std

/- 《无锡市开发区人大工作条例》
无锡市人民代表大会常务委员会 · 索引公布日 2026-06-08，施行日 2026-07-01
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee6168a35df4
-/

namespace LocalLaw.«江苏省».«无锡市».«无锡市开发区人大工作条例»

/- 原文
第十一条　市、县级市、区人民代表大会常务委员会每年选择若干关系开发区改革发展稳定和群众切身利益、社会普遍关注的重大问题，有计划地安排听取和审议本级人民政府有关专项工作报告。
市、县级市、区人民代表大会常务委员会听取和审议开发区专项工作报告前，本级人民代表大会开发区委员会等有关专门委员会或者常务委员会工作机构应当进行专题调查研究，提出报告并印发常务委员会会议。
-/

/- 开发区专项工作报告审议前的准备。听取和审议前，有关机构应调查研究、提出报告并印发常委会会议。 -/
def reportPreparation (investigated submitted circulated : Bool) : Bool :=
  investigated && submitted && circulated

theorem report_preparation_requires_all_steps (investigated submitted circulated : Bool) :
    reportPreparation investigated submitted circulated = true ↔
      investigated = true ∧ submitted = true ∧ circulated = true := by
  cases investigated <;> cases submitted <;> cases circulated <;> decide

example : reportPreparation true true true = true := by decide
example : reportPreparation true true false = false := by decide

/- 原文
第二十三条　本条例所称开发区，包括经国务院批准设立的国家级经济技术开发区、高新技术产业开发区和省人民政府批准设立的省级经济开发区、高新技术产业开发区。
涉及本市行政区域内经国务院和省人民政府批准设立的其他类型园区的人大工作，可以参照本条例执行。
-/

/- 本条例所称开发区的类型。国家级经济技术开发区或高新区由国务院批准，省级经济开发区或高新区由省政府批准。 -/
inductive ZoneKind where
  | nationalEconomicTechnical | nationalHighTech | provincialEconomic
  | provincialHighTech | other

inductive Approver where
  | stateCouncil | province | other

def coveredZone : ZoneKind → Approver → Bool
  | .nationalEconomicTechnical, .stateCouncil
  | .nationalHighTech, .stateCouncil
  | .provincialEconomic, .province
  | .provincialHighTech, .province => true
  | _, _ => false

theorem high_tech_zone_requires_matching_approval :
    coveredZone .nationalHighTech .province = false ∧
    coveredZone .provincialHighTech .stateCouncil = false := by decide

example : coveredZone .provincialHighTech .province = true := by decide
example : coveredZone .other .stateCouncil = false := by decide

end LocalLaw.«江苏省».«无锡市».«无锡市开发区人大工作条例»
