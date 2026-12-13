import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《遂宁市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427dc0735481
原文节选
第五十二条（节选）　巡游出租汽车应当为乘客提供安全、便捷、舒适的服务，并遵守下列规定：（一）保持车辆设施、设备完好，车容整洁；（二）驾驶员衣着整洁，语言文明，服务热情；（三）按照合理路线或者乘客要求的路线行驶，不得拒载、议价、途中甩客、故意绕道行驶；（四）在机场、车站、港口、公共交通枢纽等客流集散地载客时应当文明排队，服从调度，不得违反规定在非指定区域揽客；（五）未经乘客同意不得搭载其他乘客；（六）按规定使用计程计价设备，执行收费标准并主动出具有效车费票据；（七）符合有关巡游出租汽车服务规范的其他要求。
逐项履行和适用性核对
-/
def check_7a4e2b8569ae_52 : Rule :=
  ⟨"巡游出租汽车应当为乘客提供安全、便捷、舒适的服务，并遵守下列规定：", .joint, "保持车辆设施、设备完好，车容整洁", "驾驶员衣着整洁，语言文明，服务热情", ["按照合理路线或者乘客要求的路线行驶，不得拒载、议价、途中甩客、故意绕道行驶",
   "在机场、车站、港口、公共交通枢纽等客流集散地载客时应当文明排队，服从调度，不得违反规定在非指定区域揽客",
   "未经乘客同意不得搭载其他乘客",
   "按规定使用计程计价设备，执行收费标准并主动出具有效车费票据",
   "符合有关巡游出租汽车服务规范的其他要求"]⟩
theorem rule_7a4e2b8569ae_52 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_7a4e2b8569ae_52 s xs = hit check_7a4e2b8569ae_52.mode ↔
      s = .yes ∧ xs.length = count check_7a4e2b8569ae_52 ∧ witness check_7a4e2b8569ae_52.mode ∈ xs :=
  hit_iff check_7a4e2b8569ae_52 s xs
example : tests check_7a4e2b8569ae_52 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

end LocalLaw.Supplement
