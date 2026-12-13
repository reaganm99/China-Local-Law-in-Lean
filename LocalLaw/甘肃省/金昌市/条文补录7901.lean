import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《金昌市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d36ddf54623
原文节选
第十八条（节选）　从事生活垃圾分类收集、运输的单位，应当具备相应的资质条件，并遵守下列规定：（一）配备符合要求的收集、运输设备，并保持运输工具功能完好、标识明显、外观整洁；（二）按照规定的时间、频次、路线和要求分类收集、运输生活垃圾，避免或者减少噪声扰民，防止遗撒生活垃圾、滴漏污水；（三）及时将生活垃圾运送至集中收集设施或者符合规定的中转、处置场所，做到日产日清；（四）及时复位收集设施，清理作业场地，保持收集设施和周边环境干净整洁；（五）运输过程中不得随意倾倒、丢弃、遗撒生活垃圾；（六）法律、法规的其他规定。
逐项履行和适用性核对
-/
def check_640436e9e365_18 : Rule :=
  ⟨"从事生活垃圾分类收集、运输的单位，应当具备相应的资质条件，并遵守下列规定：", .joint, "配备符合要求的收集、运输设备，并保持运输工具功能完好、标识明显、外观整洁", "按照规定的时间、频次、路线和要求分类收集、运输生活垃圾，避免或者减少噪声扰民，防止遗撒生活垃圾、滴漏污水", ["及时将生活垃圾运送至集中收集设施或者符合规定的中转、处置场所，做到日产日清",
   "及时复位收集设施，清理作业场地，保持收集设施和周边环境干净整洁",
   "运输过程中不得随意倾倒、丢弃、遗撒生活垃圾",
   "法律、法规的其他规定"]⟩
theorem rule_640436e9e365_18 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_640436e9e365_18 s xs = hit check_640436e9e365_18.mode ↔
      s = .yes ∧ xs.length = count check_640436e9e365_18 ∧ witness check_640436e9e365_18.mode ∈ xs :=
  hit_iff check_640436e9e365_18 s xs
example : tests check_640436e9e365_18 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

end LocalLaw.Supplement
