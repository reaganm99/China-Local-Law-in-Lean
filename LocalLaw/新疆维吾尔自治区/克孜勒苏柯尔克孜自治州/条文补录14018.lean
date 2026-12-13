import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《克孜勒苏柯尔克孜自治州城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808181835a53bb01835a5fb29d00da
原文节选
第三十四条（节选）　热用户应当正确使用供热设施，禁止实施下列行为：（一）擅自连接、隔断、改动、增减供热管线、供热设施；（二）擅自安装过水热、放水阀、循环泵；（三）擅自开启、调节、移动、拆除公共供热阀门及铅封等供热设施；（四）排放和取用供热设施内的热水；（五）擅自扩大供热面积、增设散热器或改变供热系统；（六）其他影响供热设施正常运行和供热质量的行为。
逐项禁止与行为发生核对
-/
def check_787e04958ef7_34 : Rule :=
  ⟨"热用户应当正确使用供热设施，禁止实施下列行为：", .ban, "擅自连接、隔断、改动、增减供热管线、供热设施", "擅自安装过水热、放水阀、循环泵", ["擅自开启、调节、移动、拆除公共供热阀门及铅封等供热设施",
   "排放和取用供热设施内的热水",
   "擅自扩大供热面积、增设散热器或改变供热系统",
   "其他影响供热设施正常运行和供热质量的行为"]⟩
theorem rule_787e04958ef7_34 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_787e04958ef7_34 s xs = hit check_787e04958ef7_34.mode ↔
      s = .yes ∧ xs.length = count check_787e04958ef7_34 ∧ witness check_787e04958ef7_34.mode ∈ xs :=
  hit_iff check_787e04958ef7_34 s xs
example : tests check_787e04958ef7_34 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .prohibited, .clear, .prohibited, .prohibited, .prohibited, .pending, .prohibited, .clear] := by rfl

end LocalLaw.Supplement
