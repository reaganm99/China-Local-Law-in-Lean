import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《三门峡市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44ae017d509beb270c7b
原文节选
第十四条（节选）　符合下列条件之一的山体，应当列入重点保护名录：（一）位于黄河干流及其重要支流一定范围内的；（二）位于风景名胜区核心景区、饮用水水源一级保护区、省级以上自然保护地、国家重要湿地、Ⅰ级保护林地以及一级国家公益林范围内的；（三）地质灾害危险区、水土流失严重以及生态环境敏感脆弱区域范围内的；（四）位于国家地质公园、地质遗迹和历史文化遗产保护区内的；（五）位于高速公路、国道、铁路沿线两侧一定距离内的；（六）对城市生态安全、景观或者居民生活具有重要影响的；（七）根据法律、法规规定需要列入重点保护名录的山体。
择一事由和适用性核对
-/
def check_1f33dbecf7bf_14 : Rule :=
  ⟨"符合下列条件之一的山体，应当列入重点保护名录：", .trigger, "位于黄河干流及其重要支流一定范围内的", "位于风景名胜区核心景区、饮用水水源一级保护区、省级以上自然保护地、国家重要湿地、Ⅰ级保护林地以及一级国家公益林范围内的", ["地质灾害危险区、水土流失严重以及生态环境敏感脆弱区域范围内的",
   "位于国家地质公园、地质遗迹和历史文化遗产保护区内的",
   "位于高速公路、国道、铁路沿线两侧一定距离内的",
   "对城市生态安全、景观或者居民生活具有重要影响的",
   "根据法律、法规规定需要列入重点保护名录的山体"]⟩
theorem rule_1f33dbecf7bf_14 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_1f33dbecf7bf_14 s xs = hit check_1f33dbecf7bf_14.mode ↔
      s = .yes ∧ xs.length = count check_1f33dbecf7bf_14 ∧ witness check_1f33dbecf7bf_14.mode ∈ xs :=
  hit_iff check_1f33dbecf7bf_14 s xs
example : tests check_1f33dbecf7bf_14 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《三门峡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0804181b21a1a
原文节选
第十三条（节选）　公民应当文明旅游，自觉遵守下列规定：（一）尊重当地风俗习惯、文化传统和宗教信仰；（二）爱护文物古迹、风景名胜和景区景点公共设施等旅游资源；（三）服从景区景点管理；（四）维护景区和露营地安全，不违规野外用火；（五）法律、法规的其他规定。
逐项履行和适用性核对
-/
def check_dfe6c882ef56_13 : Rule :=
  ⟨"公民应当文明旅游，自觉遵守下列规定：", .joint, "尊重当地风俗习惯、文化传统和宗教信仰", "爱护文物古迹、风景名胜和景区景点公共设施等旅游资源", ["服从景区景点管理",
   "维护景区和露营地安全，不违规野外用火",
   "法律、法规的其他规定"]⟩
theorem rule_dfe6c882ef56_13 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_dfe6c882ef56_13 s xs = hit check_dfe6c882ef56_13.mode ↔
      s = .yes ∧ xs.length = count check_dfe6c882ef56_13 ∧ witness check_dfe6c882ef56_13.mode ∈ xs :=
  hit_iff check_dfe6c882ef56_13 s xs
example : tests check_dfe6c882ef56_13 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

end LocalLaw.Supplement
