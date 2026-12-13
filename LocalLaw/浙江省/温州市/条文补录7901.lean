import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《温州市企业商业秘密保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f127601931a7ad2b109cc
原文节选
第八条（节选）　任何单位和个人不得实施下列侵犯企业商业秘密的行为：（一）擅自接触、占有或者复制由企业控制、尚未为公众所知悉的，包含商业秘密或者能从中推导出商业秘密的文件、物品、材料、原料、电子数据等获取企业商业秘密；（二）未经授权或者超越授权使用计算机信息系统获取企业商业秘密；（三）通过高薪聘请或者提供财物、无形利益等方式，贿赂企业员工或者他人获取企业商业秘密；（四）通过人身威胁、设计陷阱等方式，胁迫、骗取企业员工或者他人获取企业商业秘密；（五）采取其他违反诚信原则或者商业道德的不正当手段获取企业商业秘密的行为；（六）法律、法规规定的其他侵犯企业商业秘密的行为。
逐项禁止与行为发生核对
-/
def check_6d815f93018e_8 : Rule :=
  ⟨"任何单位和个人不得实施下列侵犯企业商业秘密的行为：", .ban, "擅自接触、占有或者复制由企业控制、尚未为公众所知悉的，包含商业秘密或者能从中推导出商业秘密的文件、物品、材料、原料、电子数据等获取企业商业秘密", "未经授权或者超越授权使用计算机信息系统获取企业商业秘密", ["通过高薪聘请或者提供财物、无形利益等方式，贿赂企业员工或者他人获取企业商业秘密",
   "通过人身威胁、设计陷阱等方式，胁迫、骗取企业员工或者他人获取企业商业秘密",
   "采取其他违反诚信原则或者商业道德的不正当手段获取企业商业秘密的行为",
   "法律、法规规定的其他侵犯企业商业秘密的行为"]⟩
theorem rule_6d815f93018e_8 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_6d815f93018e_8 s xs = hit check_6d815f93018e_8.mode ↔
      s = .yes ∧ xs.length = count check_6d815f93018e_8 ∧ witness check_6d815f93018e_8.mode ∈ xs :=
  hit_iff check_6d815f93018e_8 s xs
example : tests check_6d815f93018e_8 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .prohibited, .clear, .prohibited, .prohibited, .prohibited, .pending, .prohibited, .clear] := by rfl

end LocalLaw.Supplement
