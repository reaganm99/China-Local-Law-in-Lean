import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《深圳市义工服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e631332551
原文节选
第七条（节选）　市、区人民政府应当把义工服务纳入精神文明建设的范畴，为义工服务提供必要的资助和支持。
适用语境与履行义务
-/
def check_859ead5dff3e_7 : Rule :=
  ⟨"市、区人民政府", "市、区人民政府", "", "把义工服务纳入精神文明建设的范畴，为义工服务提供必要的资助和支持", .duty⟩
theorem rule_859ead5dff3e_7 (e : Evidence) :
    review check_859ead5dff3e_7 e = outcome check_859ead5dff3e_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_859ead5dff3e_7.context = .yes ∧ e.party check_859ead5dff3e_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_859ead5dff3e_7.action = .yes ∧ qualification check_859ead5dff3e_7 e = .yes :=
  review_iff check_859ead5dff3e_7 e
example : tests check_859ead5dff3e_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《深圳市学校安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285562dc14c7
原文节选
第二十八条（节选）　学校区域内的锅炉等特种设备、特殊训练场地、器械等设施、设备应当符合国家规定，建立专项管理制度。
适用语境与履行义务
-/
def check_63f3a9233628_28 : Rule :=
  ⟨"学校区域内的锅炉等特种设备、特殊训练场地、器械等设施、设备", "学校区域内的锅炉等特种设备、特殊训练场地、器械等设施、设备", "", "符合国家规定，建立专项管理制度", .duty⟩
theorem rule_63f3a9233628_28 (e : Evidence) :
    review check_63f3a9233628_28 e = outcome check_63f3a9233628_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_63f3a9233628_28.context = .yes ∧ e.party check_63f3a9233628_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_63f3a9233628_28.action = .yes ∧ qualification check_63f3a9233628_28 e = .yes :=
  review_iff check_63f3a9233628_28 e
example : tests check_63f3a9233628_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《深圳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017405e622eb4e3c
原文节选
第十七条（节选）　市、区主管部门应当公布废弃的家具、电器电子产品、年花年桔和其他花卉绿植收集单位的名单、联系方式和收费标准。
适用语境与履行义务
-/
def check_c9757f2a337c_17 : Rule :=
  ⟨"市、区主管部门", "市、区主管部门", "", "公布废弃的家具、电器电子产品、年花年桔和其他花卉绿植收集单位的名单、联系方式和收费标准", .duty⟩
theorem rule_c9757f2a337c_17 (e : Evidence) :
    review check_c9757f2a337c_17 e = outcome check_c9757f2a337c_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_c9757f2a337c_17.context = .yes ∧ e.party check_c9757f2a337c_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c9757f2a337c_17.action = .yes ∧ qualification check_c9757f2a337c_17 e = .yes :=
  review_iff check_c9757f2a337c_17 e
example : tests check_c9757f2a337c_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《深圳市资源综合利用条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740ffef7055bb1
原文节选
第二十三条（节选）　司法机关和行政执法部门拍卖没收的生产性废旧金属和报废机动车，竞买人应当具备相应的经营资格。
适用语境与履行义务
-/
def check_b8df6aa54308_23 : Rule :=
  ⟨"司法机关和行政执法部门拍卖没收的生产性废旧金属和报废机动车", "竞买人", "", "具备相应的经营资格", .duty⟩
theorem rule_b8df6aa54308_23 (e : Evidence) :
    review check_b8df6aa54308_23 e = outcome check_b8df6aa54308_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_b8df6aa54308_23.context = .yes ∧ e.party check_b8df6aa54308_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b8df6aa54308_23.action = .yes ∧ qualification check_b8df6aa54308_23 e = .yes :=
  review_iff check_b8df6aa54308_23 e
example : tests check_b8df6aa54308_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
