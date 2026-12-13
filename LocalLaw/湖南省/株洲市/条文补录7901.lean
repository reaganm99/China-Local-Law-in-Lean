import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《株洲市农村村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18aa775c2512b
原文节选
第十二条（节选）　符合下列条件之一的农村村民，可以在村庄规划区内申请宅基地：（一）符合分户条件且无宅基地的；（二）现有住房用地明显低于规定标准，需要新建住房或者扩大宅基地面积的；（三）因发生或者防御自然灾害，需要搬迁的；（四）向中心村、乡镇或者农村住宅小区集居且退出原有宅基地的；（五）法律法规规定的其他情形。
择一事由和适用性核对
-/
def check_ae0edef0af31_12 : Rule :=
  ⟨"符合下列条件之一的农村村民，可以在村庄规划区内申请宅基地：", .trigger, "符合分户条件且无宅基地的", "现有住房用地明显低于规定标准，需要新建住房或者扩大宅基地面积的", ["因发生或者防御自然灾害，需要搬迁的",
   "向中心村、乡镇或者农村住宅小区集居且退出原有宅基地的",
   "法律法规规定的其他情形"]⟩
theorem rule_ae0edef0af31_12 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_ae0edef0af31_12 s xs = hit check_ae0edef0af31_12.mode ↔
      s = .yes ∧ xs.length = count check_ae0edef0af31_12 ∧ witness check_ae0edef0af31_12.mode ∈ xs :=
  hit_iff check_ae0edef0af31_12 s xs
example : tests check_ae0edef0af31_12 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

end LocalLaw.Supplement
