import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《荆门市民用建筑装饰装修管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bfebe28172326
原文节选
第九条（节选）　民用建筑经鉴定属于危险房屋，能够采取技术措施解除危险而未解除，或者不能够采取技术措施解除危险的，不得进行装饰装修。
条件禁令分支核对
-/
def check_b688ea95188a_9 : Rule := ⟨"民用建筑经鉴定属于危险房屋，能够采取技术措施解除危险而未解除，或者不能够采取技术措施解除危险的", .caseFact, "", .ban, "进行装饰装修"⟩
theorem rule_b688ea95188a_9 (e : Evidence) :
    favorable (review check_b688ea95188a_9 e) ↔ supported check_b688ea95188a_9 e :=
  review_iff check_b688ea95188a_9 e
example : tests check_b688ea95188a_9 =
    [.forbiddenAct, .pending, .pending, .pending, .pending, .refrained, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《荆门市民用建筑装饰装修管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bfebe28172326
原文节选
第十八条（节选）　装饰装修人对住宅进行装饰装修，需要房地产开发企业、物业服务企业、房屋管理机构提供住宅结构图或者给排水、电气、智能化等隐蔽工程竣工图的，相关单位应当予以配合。
条件履责分支核对
-/
def check_b688ea95188a_18 : Rule := ⟨"装饰装修人对住宅进行装饰装修，需要房地产开发企业、物业服务企业、房屋管理机构提供住宅结构图或者给排水、电气、智能化等隐蔽工程竣工图的", .caseFact, "相关单位", .duty, "予以配合"⟩
theorem rule_b688ea95188a_18 (e : Evidence) :
    favorable (review check_b688ea95188a_18 e) ↔ supported check_b688ea95188a_18 e :=
  review_iff check_b688ea95188a_18 e
example : tests check_b688ea95188a_18 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《荆门市长湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047689963045d
原文节选
第三十七条（节选）　市人民政府及其有关主管部门在编制涉及长湖流域保护和发展的相关规划时，应当加强与长湖流域相邻地区人民政府及其有关主管部门的沟通和协商，做好相关规划目标的协调统一和规划措施的相互衔接。
当时履责分支核对
-/
def check_855748727ad2_37 : Rule := ⟨"市人民政府及其有关主管部门在编制涉及长湖流域保护和发展的相关规划时", .atEvent, "", .duty, "加强与长湖流域相邻地区人民政府及其有关主管部门的沟通和协商，做好相关规划目标的协调统一和规划措施的相互衔接"⟩
theorem rule_855748727ad2_37 (e : Evidence) :
    favorable (review check_855748727ad2_37 e) ↔ supported check_855748727ad2_37 e :=
  review_iff check_855748727ad2_37 e
example : tests check_855748727ad2_37 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
