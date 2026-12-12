import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《枣庄市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7b7890560e9
原文节选
第二十七条（节选）　对已经实施开发的，应当加强保护，防止传统村落过度开发。
条件履责分支核对
-/
def check_0d3a89d2005b_27 : Rule := ⟨"对已经实施开发的", .caseFact, "", .duty, "加强保护，防止传统村落过度开发"⟩
theorem rule_0d3a89d2005b_27 (e : Evidence) :
    favorable (review check_0d3a89d2005b_27 e) ↔ supported check_0d3a89d2005b_27 e :=
  review_iff check_0d3a89d2005b_27 e
example : tests check_0d3a89d2005b_27 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《枣庄市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018df94d72114d69
原文节选
第二十四条（节选）　实行市场调节价的，应当由经营管理者依据经营成本和市场供求状况，遵循合法、公平和诚实信用的原则，合理制定停车收费标准。
条件履责分支核对
-/
def check_69a74300a38c_24 : Rule := ⟨"实行市场调节价的", .caseFact, "", .duty, "由经营管理者依据经营成本和市场供求状况，遵循合法、公平和诚实信用的原则，合理制定停车收费标准"⟩
theorem rule_69a74300a38c_24 (e : Evidence) :
    favorable (review check_69a74300a38c_24 e) ↔ supported check_69a74300a38c_24 e :=
  review_iff check_69a74300a38c_24 e
example : tests check_69a74300a38c_24 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《枣庄市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed8bc42ba4b27
原文节选
第三十八条（节选）　拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前，常务委员会法制工作机构可以对地方性法规草案中主要制度规范的可行性、地方性法规出台时机、地方性法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_1a1ff0c24bb8_38 : Rule := ⟨"拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前", .before, "常务委员会法制工作机构", .permission, "对地方性法规草案中主要制度规范的可行性、地方性法规出台时机、地方性法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_1a1ff0c24bb8_38 (e : Evidence) :
    favorable (review check_1a1ff0c24bb8_38 e) ↔ supported check_1a1ff0c24bb8_38 e :=
  review_iff check_1a1ff0c24bb8_38 e
example : tests check_1a1ff0c24bb8_38 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《枣庄市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a02377df0776c2
原文节选
第十二条（节选）　大运河物质文化遗产的管理范围分为保护范围和建设控制地带，涉及大运河世界文化遗产的，应当符合世界文化遗产核心区和缓冲区的保护要求；
条件履责分支核对
-/
def check_fbddfb168f8a_12 : Rule := ⟨"大运河物质文化遗产的管理范围分为保护范围和建设控制地带，涉及大运河世界文化遗产的", .caseFact, "", .duty, "符合世界文化遗产核心区和缓冲区的保护要求"⟩
theorem rule_fbddfb168f8a_12 (e : Evidence) :
    favorable (review check_fbddfb168f8a_12 e) ↔ supported check_fbddfb168f8a_12 e :=
  review_iff check_fbddfb168f8a_12 e
example : tests check_fbddfb168f8a_12 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
