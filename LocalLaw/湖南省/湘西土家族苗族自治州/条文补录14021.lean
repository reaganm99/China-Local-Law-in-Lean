import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《湘西土家族苗族自治州农村村民住房建设若干规定》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401766a443da571eb
原文节选
第十四条（节选）　农村村民住房建设活动应当遵守下列规定：（一）宅基地选址避开地质复杂、地基承载力差、地势低洼不易排涝以及易受风口、滑坡、雷电和洪水等自然灾害影响的地段；（二）建设施工选择具有相应资质的建筑企业或者经过技能培训合格的施工人员，并严格按照规划和建设用地批准的建设内容进行建设；（三）宅基地用地面积，建筑面积、层高符合州、县（市）人民政府制定的农村村民住房建设标准。
逐项履行和适用性核对
-/
def check_26d9d4c6c0ea_14 : Rule :=
  ⟨"农村村民住房建设活动应当遵守下列规定：", .joint, "宅基地选址避开地质复杂、地基承载力差、地势低洼不易排涝以及易受风口、滑坡、雷电和洪水等自然灾害影响的地段", "建设施工选择具有相应资质的建筑企业或者经过技能培训合格的施工人员，并严格按照规划和建设用地批准的建设内容进行建设", ["宅基地用地面积，建筑面积、层高符合州、县（市）人民政府制定的农村村民住房建设标准"]⟩
theorem rule_26d9d4c6c0ea_14 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_26d9d4c6c0ea_14 s xs = hit check_26d9d4c6c0ea_14.mode ↔
      s = .yes ∧ xs.length = count check_26d9d4c6c0ea_14 ∧ witness check_26d9d4c6c0ea_14.mode ∈ xs :=
  hit_iff check_26d9d4c6c0ea_14 s xs
example : tests check_26d9d4c6c0ea_14 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《湘西土家族苗族自治州边城历史文化名镇保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692d48b201692e37ae3500d9
原文节选
第十五条（节选）　保护范围内的新建、扩建活动应当符合以下要求：（一）核心保护区内新建、扩建必要的基础设施和公共服务设施的，在核发建设工程规划许可证或者乡村建设规划许可证前，应当征求文物主管部门的意见；（二）建设控制地带新建建筑物、构筑物，应当符合保护规划确定的建设控制要求；（三）依法取得建设用地规划许可证、建设工程规划许可证。
逐项履行和适用性核对
-/
def check_175780ba3bc3_15 : Rule :=
  ⟨"保护范围内的新建、扩建活动应当符合以下要求：", .joint, "核心保护区内新建、扩建必要的基础设施和公共服务设施的，在核发建设工程规划许可证或者乡村建设规划许可证前，应当征求文物主管部门的意见", "建设控制地带新建建筑物、构筑物，应当符合保护规划确定的建设控制要求", ["依法取得建设用地规划许可证、建设工程规划许可证"]⟩
theorem rule_175780ba3bc3_15 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_175780ba3bc3_15 s xs = hit check_175780ba3bc3_15.mode ↔
      s = .yes ∧ xs.length = count check_175780ba3bc3_15 ∧ witness check_175780ba3bc3_15.mode ∈ xs :=
  hit_iff check_175780ba3bc3_15 s xs
example : tests check_175780ba3bc3_15 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

end LocalLaw.Supplement
