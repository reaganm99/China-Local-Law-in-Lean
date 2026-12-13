import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《贵阳市农村村民住宅建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190805f008965ef
原文节选
第十二条（节选）　符合下列条件之一的，村级组织应当受理：（一）无宅基地的；（二）原有宅基地被依法征收且征收方案明确可以异地建设的；（三）发生或者防御自然灾害需迁建的；（四）子女依法登记结婚的。
择一事由和适用性核对
-/
def check_bb6772669a0f_12 : Rule :=
  ⟨"符合下列条件之一的，村级组织应当受理：", .trigger, "无宅基地的", "原有宅基地被依法征收且征收方案明确可以异地建设的", ["发生或者防御自然灾害需迁建的",
   "子女依法登记结婚的"]⟩
theorem rule_bb6772669a0f_12 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_bb6772669a0f_12 s xs = hit check_bb6772669a0f_12.mode ↔
      s = .yes ∧ xs.length = count check_bb6772669a0f_12 ∧ witness check_bb6772669a0f_12.mode ∈ xs :=
  hit_iff check_bb6772669a0f_12 s xs
example : tests check_bb6772669a0f_12 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《贵阳市违法建设查处规定》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188f01454d04fed
原文节选
第八条（节选）　相关部门和公共服务单位在获知违法建设信息后，应当遵守下列规定：（一）住房城乡建设主管部门不得为违法建（构）筑物办理相关交易手续，不得为违法建设的房屋办理租赁备案;（二）市场监管部门不得将违法建（构）筑物作为市场主体注册登记的住所或者经营场所;（三）供水、供电等经营服务企业不得为违法建设提供供水、供电服务；（四）法律、法规规定的其他规定。
逐项履行和适用性核对
-/
def check_00a22f5ba829_8 : Rule :=
  ⟨"相关部门和公共服务单位在获知违法建设信息后，应当遵守下列规定：", .joint, "住房城乡建设主管部门不得为违法建（构）筑物办理相关交易手续，不得为违法建设的房屋办理租赁备案", "市场监管部门不得将违法建（构）筑物作为市场主体注册登记的住所或者经营场所", ["供水、供电等经营服务企业不得为违法建设提供供水、供电服务",
   "法律、法规规定的其他规定"]⟩
theorem rule_00a22f5ba829_8 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_00a22f5ba829_8 s xs = hit check_00a22f5ba829_8.mode ↔
      s = .yes ∧ xs.length = count check_00a22f5ba829_8 ∧ witness check_00a22f5ba829_8.mode ∈ xs :=
  hit_iff check_00a22f5ba829_8 s xs
example : tests check_00a22f5ba829_8 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

end LocalLaw.Supplement
