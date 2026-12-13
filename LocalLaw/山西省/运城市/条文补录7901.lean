import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《运城市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019305b2a8ac1604
原文节选
第二十一条（节选）　互联网租赁电动自行车企业应当履行安全生产主体责任，依法规范经营，维护道路交通安全和市容环境，并遵守下列规定：（一）投放的电动自行车符合强制性国家标准；（二）随车提供符合相关国家标准的安全头盔；（三）按照市、县（市、区）人民政府有关行政主管部门确定的投放区域和数量进行投放；（四）加强电动自行车的日常保养和维护；（五）加强停放管理，及时清理占用道路、绿地等公共场所的电动自行车；（六）法律、法规的其他规定。
逐项履行和适用性核对
-/
def check_d2a646298fb4_21 : Rule :=
  ⟨"互联网租赁电动自行车企业应当履行安全生产主体责任，依法规范经营，维护道路交通安全和市容环境，并遵守下列规定：", .joint, "投放的电动自行车符合强制性国家标准", "随车提供符合相关国家标准的安全头盔", ["按照市、县（市、区）人民政府有关行政主管部门确定的投放区域和数量进行投放",
   "加强电动自行车的日常保养和维护",
   "加强停放管理，及时清理占用道路、绿地等公共场所的电动自行车",
   "法律、法规的其他规定"]⟩
theorem rule_d2a646298fb4_21 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_d2a646298fb4_21 s xs = hit check_d2a646298fb4_21.mode ↔
      s = .yes ∧ xs.length = count check_d2a646298fb4_21 ∧ witness check_d2a646298fb4_21.mode ∈ xs :=
  hit_iff check_d2a646298fb4_21 s xs
example : tests check_d2a646298fb4_21 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

end LocalLaw.Supplement
