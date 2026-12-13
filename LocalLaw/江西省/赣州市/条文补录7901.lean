import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《赣州市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018538ff6c994235
原文节选
第十六条（节选）　农村村民符合下列条件之一的，可以以户为单位向本农村集体经济组织或者村民委员会申请建设住房：（一）共同生活居住在同一住址的农村家庭成员，具备分户条件需要建设住宅的；（二）无农村自有住房或者现有人均住房面积低于县（市、区）人民政府规定标准的；（三）现有住房属于危旧房需要拆除重建的；（四）原有住房因灾害等原因损毁需要重建的；（五）因国家、集体建设需要迁建或者按照政策实行移民搬迁的；（六）因保护文物、革命遗址、古建筑等原因，原有住房已经被依法保护需要另行安置的；（七）为改善住房条件，需要改建、扩建或者拆旧建新的；（八）法律、法规规定的其他条件。
择一事由和适用性核对
-/
def check_714b3f54f059_16 : Rule :=
  ⟨"农村村民符合下列条件之一的，可以以户为单位向本农村集体经济组织或者村民委员会申请建设住房：", .trigger, "共同生活居住在同一住址的农村家庭成员，具备分户条件需要建设住宅的", "无农村自有住房或者现有人均住房面积低于县（市、区）人民政府规定标准的", ["现有住房属于危旧房需要拆除重建的",
   "原有住房因灾害等原因损毁需要重建的",
   "因国家、集体建设需要迁建或者按照政策实行移民搬迁的",
   "因保护文物、革命遗址、古建筑等原因，原有住房已经被依法保护需要另行安置的",
   "为改善住房条件，需要改建、扩建或者拆旧建新的",
   "法律、法规规定的其他条件"]⟩
theorem rule_714b3f54f059_16 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_714b3f54f059_16 s xs = hit check_714b3f54f059_16.mode ↔
      s = .yes ∧ xs.length = count check_714b3f54f059_16 ∧ witness check_714b3f54f059_16.mode ∈ xs :=
  hit_iff check_714b3f54f059_16 s xs
example : tests check_714b3f54f059_16 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《赣州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825c3466830
原文节选
第五十四条（节选）　法规有以下情形之一的，由常务委员会解释：（一）法规的规定需要进一步明确具体含义的；（二）法规制定后出现新的情况，需要明确适用法规依据的；（三）其他需要解释的情形。
择一事由和适用性核对
-/
def check_b2672f70f034_54 : Rule :=
  ⟨"法规有以下情形之一的，由常务委员会解释：", .trigger, "法规的规定需要进一步明确具体含义的", "法规制定后出现新的情况，需要明确适用法规依据的", ["其他需要解释的情形"]⟩
theorem rule_b2672f70f034_54 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_b2672f70f034_54 s xs = hit check_b2672f70f034_54.mode ↔
      s = .yes ∧ xs.length = count check_b2672f70f034_54 ∧ witness check_b2672f70f034_54.mode ∈ xs :=
  hit_iff check_b2672f70f034_54 s xs
example : tests check_b2672f70f034_54 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

end LocalLaw.Supplement
