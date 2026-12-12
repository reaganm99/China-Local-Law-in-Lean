import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《林芝市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193c8e130b17756
原文节选
第五条（节选）　常务委员会举行会议时，应当使用国家通用语言文字，同时使用藏语言文字。
当时履责分支核对
-/
def check_31051b4ec6b7_5 : Rule := ⟨"常务委员会举行会议时", .atEvent, "", .duty, "使用国家通用语言文字，同时使用藏语言文字"⟩
theorem rule_31051b4ec6b7_5 (e : Evidence) :
    favorable (review check_31051b4ec6b7_5 e) ↔ supported check_31051b4ec6b7_5 e :=
  review_iff check_31051b4ec6b7_5 e
example : tests check_31051b4ec6b7_5 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《林芝市出租房安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193c8dbd88c774c
原文节选
第二十七条（节选）　发生火灾时，出租人、承租人应当及时报警，积极配合做好火灾扑救、火灾事故调查工作。
当时履责分支核对
-/
def check_f4fe4f2bf951_27 : Rule := ⟨"发生火灾时", .atEvent, "出租人、承租人", .duty, "及时报警，积极配合做好火灾扑救、火灾事故调查工作"⟩
theorem rule_f4fe4f2bf951_27 (e : Evidence) :
    favorable (review check_f4fe4f2bf951_27 e) ↔ supported check_f4fe4f2bf951_27 e :=
  review_iff check_f4fe4f2bf951_27 e
example : tests check_f4fe4f2bf951_27 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《林芝市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019787572bb31d5b
原文节选
第五十二条（节选）　市人民代表大会法制委员会和有关专门委员会审议法规案时，认为需要修改或者废止其他地方性法规相关规定的，应当提出处理意见。
条件履责分支核对
-/
def check_50e926db5f3d_52 : Rule := ⟨"市人民代表大会法制委员会和有关专门委员会审议法规案时，认为需要修改或者废止其他地方性法规相关规定的", .caseFact, "", .duty, "提出处理意见"⟩
theorem rule_50e926db5f3d_52 (e : Evidence) :
    favorable (review check_50e926db5f3d_52 e) ↔ supported check_50e926db5f3d_52 e :=
  review_iff check_50e926db5f3d_52 e
example : tests check_50e926db5f3d_52 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
