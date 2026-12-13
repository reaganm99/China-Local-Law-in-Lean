import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《菏泽市儿童友好城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d0186352026301dc8
原文节选
第十二条（节选）　市、县（区）人民政府应当在城乡社区建设改造中，建设与常住人口规模相适应的婴幼儿活动场所以及配套服务设施。
适用语境与履行义务
-/
def check_6fca230784dc_12 : Rule :=
  ⟨"市、县（区）人民政府", "市、县（区）人民政府", "", "在城乡社区建设改造中，建设与常住人口规模相适应的婴幼儿活动场所以及配套服务设施", .duty⟩
theorem rule_6fca230784dc_12 (e : Evidence) :
    review check_6fca230784dc_12 e = outcome check_6fca230784dc_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_6fca230784dc_12.context = .yes ∧ e.party check_6fca230784dc_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6fca230784dc_12.action = .yes ∧ qualification check_6fca230784dc_12 e = .yes :=
  review_iff check_6fca230784dc_12 e
example : tests check_6fca230784dc_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《菏泽市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc8207434bee
原文节选
第三条（节选）　制定地方性法规应当坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持全面依法治市，深入推进法治菏泽建设。
适用语境与履行义务
-/
def check_fa0e2ee84748_3 : Rule :=
  ⟨"制定地方性法规", "制定地方性法规", "", "坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持全面依法治市，深入推进法治菏泽建设", .duty⟩
theorem rule_fa0e2ee84748_3 (e : Evidence) :
    review check_fa0e2ee84748_3 e = outcome check_fa0e2ee84748_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_fa0e2ee84748_3.context = .yes ∧ e.party check_fa0e2ee84748_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fa0e2ee84748_3.action = .yes ∧ qualification check_fa0e2ee84748_3 e = .yes :=
  review_iff check_fa0e2ee84748_3 e
example : tests check_fa0e2ee84748_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《菏泽市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246cb9ee6b6a
原文节选
第十四条（节选）　市、县（区）人民政府农业农村部门、应当开展农用地土壤污染防治宣传和技术培训，指导农业生产者合理使用农业投入品，推广测土配方施肥和农用薄膜减量措施，提高耕地质量，保护和改善土壤环境。
适用语境与履行义务
-/
def check_b2a94ee0afa3_14 : Rule :=
  ⟨"市、县（区）人民政府农业农村部门、", "市、县（区）人民政府农业农村部门、", "", "开展农用地土壤污染防治宣传和技术培训，指导农业生产者合理使用农业投入品，推广测土配方施肥和农用薄膜减量措施，提高耕地质量，保护和改善土壤环境", .duty⟩
theorem rule_b2a94ee0afa3_14 (e : Evidence) :
    review check_b2a94ee0afa3_14 e = outcome check_b2a94ee0afa3_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_b2a94ee0afa3_14.context = .yes ∧ e.party check_b2a94ee0afa3_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b2a94ee0afa3_14.action = .yes ∧ qualification check_b2a94ee0afa3_14 e = .yes :=
  review_iff check_b2a94ee0afa3_14 e
example : tests check_b2a94ee0afa3_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《菏泽市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf7c03692f5c
原文节选
第二十五条（节选）　已建设地下综合管廊且在廊内已预留地下管线位置的区域，预留地下管线应当全部入廊。
适用语境与履行义务
-/
def check_8097b877f607_25 : Rule :=
  ⟨"已建设地下综合管廊且在廊内已预留地下管线位置的区域", "预留地下管线", "", "全部入廊", .duty⟩
theorem rule_8097b877f607_25 (e : Evidence) :
    review check_8097b877f607_25 e = outcome check_8097b877f607_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_8097b877f607_25.context = .yes ∧ e.party check_8097b877f607_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8097b877f607_25.action = .yes ∧ qualification check_8097b877f607_25 e = .yes :=
  review_iff check_8097b877f607_25 e
example : tests check_8097b877f607_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《菏泽市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf7c03692f5c
原文节选
第三十二条（节选）　城建档案管理机构应当将地下管线工程竣工后需要移交的工程档案内容和要求告知地下管线建设单位。
适用语境与履行义务
-/
def check_8097b877f607_32 : Rule :=
  ⟨"城建档案管理机构", "城建档案管理机构", "", "将地下管线工程竣工后需要移交的工程档案内容和要求告知地下管线建设单位", .duty⟩
theorem rule_8097b877f607_32 (e : Evidence) :
    review check_8097b877f607_32 e = outcome check_8097b877f607_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_8097b877f607_32.context = .yes ∧ e.party check_8097b877f607_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8097b877f607_32.action = .yes ∧ qualification check_8097b877f607_32 e = .yes :=
  review_iff check_8097b877f607_32 e
example : tests check_8097b877f607_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
