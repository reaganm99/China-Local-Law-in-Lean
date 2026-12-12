import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《那曲市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c50201900a798a8210f3
原文节选
第六条（节选）　常务委员会举行会议，印发文件、材料时，应当使用国家通用语言文字，同时使用藏语言文字。
当时履责分支核对
-/
def check_a5cd4a92aa86_6 : Rule := ⟨"常务委员会举行会议，印发文件、材料时", .atEvent, "", .duty, "使用国家通用语言文字，同时使用藏语言文字"⟩
theorem rule_a5cd4a92aa86_6 (e : Evidence) :
    favorable (review check_a5cd4a92aa86_6 e) ↔ supported check_a5cd4a92aa86_6 e :=
  review_iff check_a5cd4a92aa86_6 e
example : tests check_a5cd4a92aa86_6 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《那曲市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f16b5303713d8
原文节选
第四十七条（节选）　拟提请市人民代表大会常务委员会会议审议通过的地方性法规案，在市人民代表大会法制委员会提出审议结果报告前，市人民代表大会常务委员会法制工作委员会可以对法规草案中主要制度的可行性、出台时机、实施的社会效果、可能出现的问题和可能影响地方性法规实施的重大因素等进行评估。
事前授权分支核对
-/
def check_ad4a4313dbf9_47 : Rule := ⟨"拟提请市人民代表大会常务委员会会议审议通过的地方性法规案，在市人民代表大会法制委员会提出审议结果报告前", .before, "市人民代表大会常务委员会法制工作委员会", .permission, "对法规草案中主要制度的可行性、出台时机、实施的社会效果、可能出现的问题和可能影响地方性法规实施的重大因素等进行评估"⟩
theorem rule_ad4a4313dbf9_47 (e : Evidence) :
    favorable (review check_ad4a4313dbf9_47 e) ↔ supported check_ad4a4313dbf9_47 e :=
  review_iff check_ad4a4313dbf9_47 e
example : tests check_ad4a4313dbf9_47 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
