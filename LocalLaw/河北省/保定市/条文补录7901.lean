import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《保定市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176990e08cc2ba0
原文节选
第二十六条（节选）　城市公共汽车客运企业应当遵守下列规定：（一）建立、健全管理制度，执行相关行业标准、规范;（二）按照规定的线路、时间、站点、班次组织运营;（三）公布执行规定的票价标准;（四）对从业人员进行业务培训;（五）建立智能化信息管理系统，并且按照要求与行业信息管理系统互联互通;（六）依法向相关部门提供所需的信息和数据;（七）城市公共汽车客运的其他规范和标准。
逐项履行和适用性核对
-/
def check_5d78b5f33c4b_26 : Rule :=
  ⟨"城市公共汽车客运企业应当遵守下列规定：", .joint, "建立、健全管理制度，执行相关行业标准、规范", "按照规定的线路、时间、站点、班次组织运营", ["公布执行规定的票价标准",
   "对从业人员进行业务培训",
   "建立智能化信息管理系统，并且按照要求与行业信息管理系统互联互通",
   "依法向相关部门提供所需的信息和数据",
   "城市公共汽车客运的其他规范和标准"]⟩
theorem rule_5d78b5f33c4b_26 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_5d78b5f33c4b_26 s xs = hit check_5d78b5f33c4b_26.mode ↔
      s = .yes ∧ xs.length = count check_5d78b5f33c4b_26 ∧ witness check_5d78b5f33c4b_26.mode ∈ xs :=
  hit_iff check_5d78b5f33c4b_26 s xs
example : tests check_5d78b5f33c4b_26 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《保定市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979b9e5f4d6314
原文节选
第十四条（节选）　物业权利人在城市更新活动中，享有下列权利：（一）向本级人民政府及其有关部门提出更新需求和建议；（二）自行或者委托进行更新，也可以与经营主体合作进行更新；（三）城市更新实施过程中对物业共用部位、共用设施设备和相关场地使用情况享有知情权和监督权；（四）法律、法规规定的其他权利。
逐项权利行使核对
-/
def check_37a0abc9ece6_14 : Rule :=
  ⟨"物业权利人在城市更新活动中，享有下列权利：", .right, "向本级人民政府及其有关部门提出更新需求和建议", "自行或者委托进行更新，也可以与经营主体合作进行更新", ["城市更新实施过程中对物业共用部位、共用设施设备和相关场地使用情况享有知情权和监督权",
   "法律、法规规定的其他权利"]⟩
theorem rule_37a0abc9ece6_14 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_37a0abc9ece6_14 s xs = hit check_37a0abc9ece6_14.mode ↔
      s = .yes ∧ xs.length = count check_37a0abc9ece6_14 ∧ witness check_37a0abc9ece6_14.mode ∈ xs :=
  hit_iff check_37a0abc9ece6_14 s xs
example : tests check_37a0abc9ece6_14 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .exercised, .notExercised, .exercised, .exercised, .exercised, .pending, .exercised, .notExercised] := by rfl

end LocalLaw.Supplement
