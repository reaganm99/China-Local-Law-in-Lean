import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《海口市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282722bc69d4
原文节选
第四十八条（节选）　本市地方性法规有以下情况之一的，由市人大常委会解释：（一）地方性法规的规定需要进一步明确具体含义的；（二）地方性法规制定后出现新的情况，需要明确适用地方性法规依据的。
择一事由和适用性核对
-/
def check_8857ef91bd5b_48 : Rule :=
  ⟨"本市地方性法规有以下情况之一的，由市人大常委会解释：", .trigger, "地方性法规的规定需要进一步明确具体含义的", "地方性法规制定后出现新的情况，需要明确适用地方性法规依据的", []⟩
theorem rule_8857ef91bd5b_48 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_8857ef91bd5b_48 s xs = hit check_8857ef91bd5b_48.mode ↔
      s = .yes ∧ xs.length = count check_8857ef91bd5b_48 ∧ witness check_8857ef91bd5b_48.mode ∈ xs :=
  hit_iff check_8857ef91bd5b_48 s xs
example : tests check_8857ef91bd5b_48 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《海口市志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b9d32f674292e
原文节选
第二十五条（节选）　有下列情形之一的，志愿者、志愿服务组织、志愿服务对象应当签订书面志愿服务协议：（一）开展可能发生人身伤害风险的志愿服务活动的;（二）志愿服务期限在一个月以上的；（三）组织志愿者在本行政区域以外开展志愿服务活动的；（四）其他法律、法规规定应当签订书面协议的。
择一事由和适用性核对
-/
def check_fd2b0c6a2d57_25 : Rule :=
  ⟨"有下列情形之一的，志愿者、志愿服务组织、志愿服务对象应当签订书面志愿服务协议：", .trigger, "开展可能发生人身伤害风险的志愿服务活动的", "志愿服务期限在一个月以上的", ["组织志愿者在本行政区域以外开展志愿服务活动的",
   "其他法律、法规规定应当签订书面协议的"]⟩
theorem rule_fd2b0c6a2d57_25 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_fd2b0c6a2d57_25 s xs = hit check_fd2b0c6a2d57_25.mode ↔
      s = .yes ∧ xs.length = count check_fd2b0c6a2d57_25 ∧ witness check_fd2b0c6a2d57_25.mode ∈ xs :=
  hit_iff check_fd2b0c6a2d57_25 s xs
example : tests check_fd2b0c6a2d57_25 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

end LocalLaw.Supplement
