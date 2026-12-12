import Std

/- 《广西壮族自治区农业机械化促进条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2024-11-28，施行日 2024-11-28
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e2674b2ab4
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区农业机械化促进条例»

/- 原文
第十五条　各级农业机械化技术院校应当根据农业机械化发展的需要，为拖拉机、联合收割机、插秧机等农业机械使用、维修、销售、管理等人员提供多种形式的技术培训。
从事拖拉机驾驶培训活动的单位，应当具备与其培训活动相适应的场地、设备、技术人员、规章制度，并向县级人民政府农业机械化主管部门备案。
-/

/- 第二款。拖拉机驾驶培训单位应具备相适应的场地、设备、技术人员和规章制度，并报县级农业机械化主管部门备案。 -/
def trainingCompliance (site equipment staff rules filed : Bool) : Prop :=
  site = true ∧ equipment = true ∧ staff = true ∧ rules = true ∧ filed = true

theorem trainingComplianceRequiresFiling {site equipment staff rules filed : Bool}
    (h : trainingCompliance site equipment staff rules filed) : filed = true :=
  h.2.2.2.2

example : trainingCompliance true true true true true := by
  unfold trainingCompliance
  decide

example : ¬ trainingCompliance true true false true true := by
  unfold trainingCompliance
  decide

/- 原文
第十八条　县级以上人民政府应当采取措施，鼓励、支持研究开发或者引进先进适用、节能环保并适应广西地形地貌、气候条件和产业特点的农业机械新技术、新材料、新工艺，对获得自主知识产权并有重要推广价值的农业机械科技成果安排资金予以扶持。
-/

/- 农业机械科技成果资金扶持。安排资金予以扶持的科技成果具备自主知识产权和重要推广价值。 -/
def fundingConditions (independentIP importantPromotionValue : Bool) : Prop :=
  independentIP = true ∧ importantPromotionValue = true

theorem fundingConditionsExcludeNoIndependentIP (importantPromotionValue : Bool) :
    ¬ fundingConditions false importantPromotionValue :=
  fun h => Bool.noConfusion h.1

example : fundingConditions true true := by
  unfold fundingConditions
  decide

example : ¬ fundingConditions true false := by
  unfold fundingConditions
  decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区农业机械化促进条例»
