import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《海西蒙古族藏族自治州城镇管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282936256c08
原文节选
第二十五条（节选）　城镇建筑工地施工现场应当遵守以下规定：（一）施工场地周边应当按有关标准设置实体围挡；（二）施工场地内主要道路及出入口应当进行硬化处理，并保持清洁整齐，防止扬尘污染；（三）工程竣工后至验收前应当及时清理和平整场地，并对周边因施工损坏的公共设施、绿地及时进行修复；（四）任何单位和个人不得擅自进入查封的施工现场施工；（五）法律法规的其他有关规定。
逐项履行和适用性核对
-/
def check_0a398d4df8c8_25 : Rule :=
  ⟨"城镇建筑工地施工现场应当遵守以下规定：", .joint, "施工场地周边应当按有关标准设置实体围挡", "施工场地内主要道路及出入口应当进行硬化处理，并保持清洁整齐，防止扬尘污染", ["工程竣工后至验收前应当及时清理和平整场地，并对周边因施工损坏的公共设施、绿地及时进行修复",
   "任何单位和个人不得擅自进入查封的施工现场施工",
   "法律法规的其他有关规定"]⟩
theorem rule_0a398d4df8c8_25 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_0a398d4df8c8_25 s xs = hit check_0a398d4df8c8_25.mode ↔
      s = .yes ∧ xs.length = count check_0a398d4df8c8_25 ∧ witness check_0a398d4df8c8_25.mode ∈ xs :=
  hit_iff check_0a398d4df8c8_25 s xs
example : tests check_0a398d4df8c8_25 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《海西蒙古族藏族自治州餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f12305192b43
原文节选
第十三条（节选）　餐厨垃圾收集、运输单位应当遵守下列规定：（一）按照协议约定的时间和频次收集、运输餐厨垃圾；（二）餐厨垃圾收集、运输专用车辆应当密闭、整洁，喷涂统一标识；（三）运输餐厨垃圾过程中不得出现随意倾倒、遗撒、丢弃等现象；（四）对垃圾收运人员应当定期开展安全生产培训，规范作业；（五）不得将餐厨垃圾交由未取得服务许可的单位或者个人处置；（六）法律、法规的其他规定。
逐项履行和适用性核对
-/
def check_bbb4d94bbf9f_13 : Rule :=
  ⟨"餐厨垃圾收集、运输单位应当遵守下列规定：", .joint, "按照协议约定的时间和频次收集、运输餐厨垃圾", "餐厨垃圾收集、运输专用车辆应当密闭、整洁，喷涂统一标识", ["运输餐厨垃圾过程中不得出现随意倾倒、遗撒、丢弃等现象",
   "对垃圾收运人员应当定期开展安全生产培训，规范作业",
   "不得将餐厨垃圾交由未取得服务许可的单位或者个人处置",
   "法律、法规的其他规定"]⟩
theorem rule_bbb4d94bbf9f_13 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_bbb4d94bbf9f_13 s xs = hit check_bbb4d94bbf9f_13.mode ↔
      s = .yes ∧ xs.length = count check_bbb4d94bbf9f_13 ∧ witness check_bbb4d94bbf9f_13.mode ∈ xs :=
  hit_iff check_bbb4d94bbf9f_13 s xs
example : tests check_bbb4d94bbf9f_13 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

end LocalLaw.Supplement
