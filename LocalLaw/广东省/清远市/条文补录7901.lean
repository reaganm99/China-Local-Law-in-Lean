import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《清远市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f4d1b5aa1636f
原文节选
第六十七条（节选）　地方性法规有以下情况之一的，由市人民代表大会常务委员会解释：（一）地方性法规的规定需要进一步明确具体含义的；（二）地方性法规公布施行后出现新的情况，需要明确适用法规依据的。
择一事由和适用性核对
-/
def check_90a8829823c6_67 : Rule :=
  ⟨"地方性法规有以下情况之一的，由市人民代表大会常务委员会解释：", .trigger, "地方性法规的规定需要进一步明确具体含义的", "地方性法规公布施行后出现新的情况，需要明确适用法规依据的", []⟩
theorem rule_90a8829823c6_67 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_90a8829823c6_67 s xs = hit check_90a8829823c6_67.mode ↔
      s = .yes ∧ xs.length = count check_90a8829823c6_67 ∧ witness check_90a8829823c6_67.mode ∈ xs :=
  hit_iff check_90a8829823c6_67 s xs
example : tests check_90a8829823c6_67 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《清远市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740af5a89a5331
原文节选
第三十三条（节选）　有下列情形之一的，经村民会议或者村民代表会议通过后，并报原批准用地的人民政府批准，拥有宅基地所有权的集体经济组织可以收回宅基地使用权:（一）建设公共设施和公益事业需要使用土地的；（二）违反批准用途，经催告在合理期限内仍未改正的；（三）因相关批准、许可文件失效，或者迁移等停止使用宅基地的；（四）法律法规规定的其他情形。
择一事由和适用性核对
-/
def check_410b59294965_33 : Rule :=
  ⟨"有下列情形之一的，经村民会议或者村民代表会议通过后，并报原批准用地的人民政府批准，拥有宅基地所有权的集体经济组织可以收回宅基地使用权:", .trigger, "建设公共设施和公益事业需要使用土地的", "违反批准用途，经催告在合理期限内仍未改正的", ["因相关批准、许可文件失效，或者迁移等停止使用宅基地的",
   "法律法规规定的其他情形"]⟩
theorem rule_410b59294965_33 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_410b59294965_33 s xs = hit check_410b59294965_33.mode ↔
      s = .yes ∧ xs.length = count check_410b59294965_33 ∧ witness check_410b59294965_33.mode ∈ xs :=
  hit_iff check_410b59294965_33 s xs
example : tests check_410b59294965_33 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《清远市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967fa5ce823a3a
原文节选
第十条（节选）　非物质文化遗产代表性项目的保护单位享有下列权利：（一）依法使用项目名称；（二）申请项目补助经费；（三）对保护工作提出建议；（四）法律、法规规定的其他权利。
逐项权利行使核对
-/
def check_c8746c05a9b6_10 : Rule :=
  ⟨"非物质文化遗产代表性项目的保护单位享有下列权利：", .right, "依法使用项目名称", "申请项目补助经费", ["对保护工作提出建议",
   "法律、法规规定的其他权利"]⟩
theorem rule_c8746c05a9b6_10 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_c8746c05a9b6_10 s xs = hit check_c8746c05a9b6_10.mode ↔
      s = .yes ∧ xs.length = count check_c8746c05a9b6_10 ∧ witness check_c8746c05a9b6_10.mode ∈ xs :=
  hit_iff check_c8746c05a9b6_10 s xs
example : tests check_c8746c05a9b6_10 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .exercised, .notExercised, .exercised, .exercised, .exercised, .pending, .exercised, .notExercised] := by rfl

end LocalLaw.Supplement
