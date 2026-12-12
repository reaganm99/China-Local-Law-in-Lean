import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《阳泉市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190a667d4dd58a3
原文节选
第四十八条（节选）　拟提请常务委员会会议审议通过的法规案，在法制委员会提出审议结果的报告前，常务委员会法制工作委员会可以对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_88a1a68cbcbc_48 : Rule := ⟨"拟提请常务委员会会议审议通过的法规案，在法制委员会提出审议结果的报告前", .before, "常务委员会法制工作委员会", .permission, "对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_88a1a68cbcbc_48 (e : Evidence) :
    favorable (review check_88a1a68cbcbc_48 e) ↔ supported check_88a1a68cbcbc_48 e :=
  review_iff check_88a1a68cbcbc_48 e
example : tests check_88a1a68cbcbc_48 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《阳泉市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1819e841e1efa
原文节选
第十条（节选）　在用重型柴油车、非道路移动机械未安装污染控制装置或者污染控制装置不符合要求，不能达标排放的，应当加装或者更换符合要求的污染控制装置。
条件履责分支核对
-/
def check_206f65518703_10 : Rule := ⟨"在用重型柴油车、非道路移动机械未安装污染控制装置或者污染控制装置不符合要求，不能达标排放的", .caseFact, "", .duty, "加装或者更换符合要求的污染控制装置"⟩
theorem rule_206f65518703_10 (e : Evidence) :
    favorable (review check_206f65518703_10 e) ↔ supported check_206f65518703_10 e :=
  review_iff check_206f65518703_10 e
example : tests check_206f65518703_10 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
