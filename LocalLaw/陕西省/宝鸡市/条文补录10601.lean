import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《宝鸡市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e5494dceb7a34
原文节选
第十条（节选）　市容环卫责任区的具体范围和责任人，由市容环卫行政主管部门会同街道办事处或者镇人民政府确定，并予以公布。
明列事项的承办核对
-/
def check_17caea9dfeb5_10 : Rule :=
  ⟨"市容环卫责任区的具体范围和责任人", .matter, "市容环卫行政主管部门会同街道办事处或者镇人民政府确定，并予以公布"⟩
theorem rule_17caea9dfeb5_10 (e : Evidence) :
    review check_17caea9dfeb5_10 e = .recorded ↔ e.scope check_17caea9dfeb5_10.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_17caea9dfeb5_10 e = .yes ∧ e.office check_17caea9dfeb5_10.handling = .yes ∧
      e.action check_17caea9dfeb5_10.handling = .yes :=
  recorded_iff check_17caea9dfeb5_10 e
example : tests check_17caea9dfeb5_10 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《宝鸡市市区餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd65a71c44b66
原文节选
第二十八条（节选）　餐厨废弃物处置单位将餐厨废弃物中提取的油脂作为食用油销售，或者利用餐厨废弃物中提取的油脂加工食用油，或者将餐厨废弃物作为原料生产食品，由市场监督管理主管部门依据《中华人民共和国食品安全法》有关规定查处。
明列事项的承办核对
-/
def check_61bfda2ad365_28 : Rule :=
  ⟨"餐厨废弃物处置单位将餐厨废弃物中提取的油脂作为食用油销售，或者利用餐厨废弃物中提取的油脂加工食用油，或者将餐厨废弃物作为原料生产食品", .matter, "市场监督管理主管部门依据《中华人民共和国食品安全法》有关规定查处"⟩
theorem rule_61bfda2ad365_28 (e : Evidence) :
    review check_61bfda2ad365_28 e = .recorded ↔ e.scope check_61bfda2ad365_28.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_61bfda2ad365_28 e = .yes ∧ e.office check_61bfda2ad365_28.handling = .yes ∧
      e.action check_61bfda2ad365_28.handling = .yes :=
  recorded_iff check_61bfda2ad365_28 e
example : tests check_61bfda2ad365_28 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《宝鸡市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd65abfc13502
原文节选
第三十一条（节选）　跨县（区）的饮用水水源地保护监督管理工作，由市人民政府按照属地管理原则，明确到有关县（区）或者有关单位，并建立饮用水水源地上游的重点流域跨界断面水质保护机制。
明列事项的承办核对
-/
def check_5fac70c1f092_31 : Rule :=
  ⟨"跨县（区）的饮用水水源地保护监督管理工作", .matter, "市人民政府按照属地管理原则，明确到有关县（区）或者有关单位，并建立饮用水水源地上游的重点流域跨界断面水质保护机制"⟩
theorem rule_5fac70c1f092_31 (e : Evidence) :
    review check_5fac70c1f092_31 e = .recorded ↔ e.scope check_5fac70c1f092_31.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_5fac70c1f092_31 e = .yes ∧ e.office check_5fac70c1f092_31.handling = .yes ∧
      e.action check_5fac70c1f092_31.handling = .yes :=
  recorded_iff check_5fac70c1f092_31 e
example : tests check_5fac70c1f092_31 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
