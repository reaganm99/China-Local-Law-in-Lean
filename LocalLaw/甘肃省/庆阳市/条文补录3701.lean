import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《庆阳市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181915044450191bbd9aa1069d8
原文节选
第三十三条（节选）　列入市人民代表大会常务委员会会议议程的法规案，各方面的意见比较一致的，可以经两次常务委员会会议审议后交付表决。
条件授权分支核对
-/
def check_ccda66aa0b63_33 : Rule := ⟨"列入市人民代表大会常务委员会会议议程的法规案，各方面的意见比较一致的", .caseFact, "", .permission, "经两次常务委员会会议审议后交付表决"⟩
theorem rule_ccda66aa0b63_33 (e : Evidence) :
    favorable (review check_ccda66aa0b63_33 e) ↔ supported check_ccda66aa0b63_33 e :=
  review_iff check_ccda66aa0b63_33 e
example : tests check_ccda66aa0b63_33 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《庆阳市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181915044450191bbd9aa1069d8
原文节选
第四十一条（节选）　拟提请市人民代表大会常务委员会会议表决通过的法规案，在市人民代表大会法制委员会提出审议结果报告前，常务委员会法制工作机构可以对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_ccda66aa0b63_41 : Rule := ⟨"拟提请市人民代表大会常务委员会会议表决通过的法规案，在市人民代表大会法制委员会提出审议结果报告前", .before, "常务委员会法制工作机构", .permission, "对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_ccda66aa0b63_41 (e : Evidence) :
    favorable (review check_ccda66aa0b63_41 e) ↔ supported check_ccda66aa0b63_41 e :=
  review_iff check_ccda66aa0b63_41 e
example : tests check_ccda66aa0b63_41 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《庆阳市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181915044450191bbd9aa1069d8
原文节选
第五十一条（节选）　经立法后评估认为需要对地方性法规进行修改、废止的，可以由有提案权的提案人依照法定程序向市人民代表大会或者常务委员会提出修改、废止的议案。
条件授权分支核对
-/
def check_ccda66aa0b63_51 : Rule := ⟨"经立法后评估认为需要对地方性法规进行修改、废止的", .caseFact, "", .permission, "由有提案权的提案人依照法定程序向市人民代表大会或者常务委员会提出修改、废止的议案"⟩
theorem rule_ccda66aa0b63_51 (e : Evidence) :
    favorable (review check_ccda66aa0b63_51 e) ↔ supported check_ccda66aa0b63_51 e :=
  review_iff check_ccda66aa0b63_51 e
example : tests check_ccda66aa0b63_51 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《庆阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdd7a70181d2812cff213f
原文节选
第三十二条（节选）　因建设工程需要改迁燃气设施的，应当由相应的燃气经营者负责改迁，改迁费用由建设单位承担。
条件履责分支核对
-/
def check_a9765f70e928_32 : Rule := ⟨"因建设工程需要改迁燃气设施的", .caseFact, "", .duty, "由相应的燃气经营者负责改迁，改迁费用由建设单位承担"⟩
theorem rule_a9765f70e928_32 (e : Evidence) :
    favorable (review check_a9765f70e928_32 e) ↔ supported check_a9765f70e928_32 e :=
  review_iff check_a9765f70e928_32 e
example : tests check_a9765f70e928_32 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
