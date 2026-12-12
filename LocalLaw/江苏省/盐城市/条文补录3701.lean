import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《盐城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858522e8e212c2
原文节选
第四十二条（节选）　突发公共事件应对期间，物业服务人应当执行政府依法实施的应急处置措施和其他管理措施，积极配合开展相关工作。
期间履责分支核对
-/
def check_f185a5f37f86_42 : Rule := ⟨"突发公共事件应对期间", .during, "物业服务人", .duty, "执行政府依法实施的应急处置措施和其他管理措施，积极配合开展相关工作"⟩
theorem rule_f185a5f37f86_42 (e : Evidence) :
    favorable (review check_f185a5f37f86_42 e) ↔ supported check_f185a5f37f86_42 e :=
  review_iff check_f185a5f37f86_42 e
example : tests check_f185a5f37f86_42 =
    [.pending, .pending, .pending, .pending, .performed, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《盐城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858522e8e212c2
原文节选
第五十三条（节选）　发生危及房屋安全等紧急情况，业主大会或者业主委员会未按规定对住宅共用部位、共用设施设备实施维修、更新和改造的，县（市、区）物业管理行政主管部门可以组织代修；
条件授权分支核对
-/
def check_f185a5f37f86_53 : Rule := ⟨"发生危及房屋安全等紧急情况，业主大会或者业主委员会未按规定对住宅共用部位、共用设施设备实施维修、更新和改造的", .caseFact, "县（市、区）物业管理行政主管部门", .permission, "组织代修"⟩
theorem rule_f185a5f37f86_53 (e : Evidence) :
    favorable (review check_f185a5f37f86_53 e) ↔ supported check_f185a5f37f86_53 e :=
  review_iff check_f185a5f37f86_53 e
example : tests check_f185a5f37f86_53 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《盐城市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca4c22bc166c4
原文节选
第四十七条（节选）　发生电梯事故、存在事故隐患未及时消除或者存在其他安全管理问题的，特种设备安全监督管理部门可以约谈有关单位主要负责人，要求其落实电梯安全责任，采取有效措施消除电梯安全隐患。
条件授权分支核对
-/
def check_47ce0af61449_47 : Rule := ⟨"发生电梯事故、存在事故隐患未及时消除或者存在其他安全管理问题的", .caseFact, "特种设备安全监督管理部门", .permission, "约谈有关单位主要负责人，要求其落实电梯安全责任，采取有效措施消除电梯安全隐患"⟩
theorem rule_47ce0af61449_47 (e : Evidence) :
    favorable (review check_47ce0af61449_47 e) ↔ supported check_47ce0af61449_47 e :=
  review_iff check_47ce0af61449_47 e
example : tests check_47ce0af61449_47 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
