import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《常德市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176f95fb1990382
原文节选
第十四条（节选）　本集体经济组织成员符合下列条件之一的，可以申请建设住房：（一）农村无住房的；（二）现有住房属危旧房需要拆除重建或者原有住房因灾毁需要重建的;（三）具备分户取得宅基地条件的；（四）向集中居住区搬迁的；（五）法律、法规、规章规定的其他条件。
择一事由和适用性核对
-/
def check_b4cd5f3e43f3_14 : Rule :=
  ⟨"本集体经济组织成员符合下列条件之一的，可以申请建设住房：", .trigger, "农村无住房的", "现有住房属危旧房需要拆除重建或者原有住房因灾毁需要重建的", ["具备分户取得宅基地条件的",
   "向集中居住区搬迁的",
   "法律、法规、规章规定的其他条件"]⟩
theorem rule_b4cd5f3e43f3_14 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_b4cd5f3e43f3_14 s xs = hit check_b4cd5f3e43f3_14.mode ↔
      s = .yes ∧ xs.length = count check_b4cd5f3e43f3_14 ∧ witness check_b4cd5f3e43f3_14.mode ∈ xs :=
  hit_iff check_b4cd5f3e43f3_14 s xs
example : tests check_b4cd5f3e43f3_14 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《常德市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176f95fb1990382
原文节选
第十六条（节选）　农村村民建设住房应当先向当地村民委员会提出申请，并提交下列材料：（一）《农村宅基地批准书和乡村建设规划许可证申请表》；（二）申请人身份证和家庭户口簿；（三）住房建设工程设计方案或者由住房和城乡建设部门免费提供的建筑设计图；（四）异地新建房屋的，应当提交在新建房屋竣工后三个月内拆除原有住房并将宅基地交还集体经济组织的书面承诺；（五）法律、法规、规章规定的其他申请材料。
逐项履行和适用性核对
-/
def check_b4cd5f3e43f3_16 : Rule :=
  ⟨"农村村民建设住房应当先向当地村民委员会提出申请，并提交下列材料：", .joint, "《农村宅基地批准书和乡村建设规划许可证申请表》", "申请人身份证和家庭户口簿", ["住房建设工程设计方案或者由住房和城乡建设部门免费提供的建筑设计图",
   "异地新建房屋的，应当提交在新建房屋竣工后三个月内拆除原有住房并将宅基地交还集体经济组织的书面承诺",
   "法律、法规、规章规定的其他申请材料"]⟩
theorem rule_b4cd5f3e43f3_16 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_b4cd5f3e43f3_16 s xs = hit check_b4cd5f3e43f3_16.mode ↔
      s = .yes ∧ xs.length = count check_b4cd5f3e43f3_16 ∧ witness check_b4cd5f3e43f3_16.mode ∈ xs :=
  hit_iff check_b4cd5f3e43f3_16 s xs
example : tests check_b4cd5f3e43f3_16 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

end LocalLaw.Supplement
