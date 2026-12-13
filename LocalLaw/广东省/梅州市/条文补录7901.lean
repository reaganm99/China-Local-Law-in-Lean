import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《梅州市农村生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce707a58f5d0d
原文节选
第十三条（节选）　农村生活垃圾分类投放管理责任人应当履行以下职责：（一）建立生活垃圾分类日常管理制度，合理确定生活垃圾的投放时间和投放地点；（二）根据生活垃圾产生量、产生地点和体积、类型等特点，按照就近便利原则和分类标准、分类标志设置生活垃圾分类收集点或者收集容器，保持生活垃圾收集设施的正常使用和周边清洁；（三）开展生活垃圾分类知识宣传，组织、指导和监督生活垃圾的分类投放，对不符合规定的投放行为或者混合收集、运输已分类的生活垃圾的行为予以劝阻；（四）检查生活垃圾的分类情况，把已分类的生活垃圾交由符合规定的单位收集、运输、处理；（五）及时发现并报告生活垃圾管理工作中存在的问题，协助有关部门做好监督管理工作；（六）法律法规规定的其他职责。
逐项履行和适用性核对
-/
def check_cf4c0f4f1741_13 : Rule :=
  ⟨"农村生活垃圾分类投放管理责任人应当履行以下职责：", .joint, "建立生活垃圾分类日常管理制度，合理确定生活垃圾的投放时间和投放地点", "根据生活垃圾产生量、产生地点和体积、类型等特点，按照就近便利原则和分类标准、分类标志设置生活垃圾分类收集点或者收集容器，保持生活垃圾收集设施的正常使用和周边清洁", ["开展生活垃圾分类知识宣传，组织、指导和监督生活垃圾的分类投放，对不符合规定的投放行为或者混合收集、运输已分类的生活垃圾的行为予以劝阻",
   "检查生活垃圾的分类情况，把已分类的生活垃圾交由符合规定的单位收集、运输、处理",
   "及时发现并报告生活垃圾管理工作中存在的问题，协助有关部门做好监督管理工作",
   "法律法规规定的其他职责"]⟩
theorem rule_cf4c0f4f1741_13 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_cf4c0f4f1741_13 s xs = hit check_cf4c0f4f1741_13.mode ↔
      s = .yes ∧ xs.length = count check_cf4c0f4f1741_13 ∧ witness check_cf4c0f4f1741_13.mode ∈ xs :=
  hit_iff check_cf4c0f4f1741_13 s xs
example : tests check_cf4c0f4f1741_13 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

end LocalLaw.Supplement
