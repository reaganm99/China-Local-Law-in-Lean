import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《定西市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019416651c4a560a
原文节选
第三十六条（节选）　列入市人民代表大会常务委员会会议议程的法规案，各方面的意见比较一致的，可以经两次会议审议即交付表决。
条件授权分支核对
-/
def check_fe4c05c628f2_36 : Rule := ⟨"列入市人民代表大会常务委员会会议议程的法规案，各方面的意见比较一致的", .caseFact, "", .permission, "经两次会议审议即交付表决"⟩
theorem rule_fe4c05c628f2_36 (e : Evidence) :
    favorable (review check_fe4c05c628f2_36 e) ↔ supported check_fe4c05c628f2_36 e :=
  review_iff check_fe4c05c628f2_36 e
example : tests check_fe4c05c628f2_36 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《定西市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019416651c4a560a
原文节选
第四十六条（节选）　拟提请市人民代表大会常务委员会会议表决的法规案，在市人民代表大会法制委员会提出审议结果报告前，市人民代表大会常务委员会工作机构可以对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题及可控性等进行评估。
事前授权分支核对
-/
def check_fe4c05c628f2_46 : Rule := ⟨"拟提请市人民代表大会常务委员会会议表决的法规案，在市人民代表大会法制委员会提出审议结果报告前", .before, "市人民代表大会常务委员会工作机构", .permission, "对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题及可控性等进行评估"⟩
theorem rule_fe4c05c628f2_46 (e : Evidence) :
    favorable (review check_fe4c05c628f2_46 e) ↔ supported check_fe4c05c628f2_46 e :=
  review_iff check_fe4c05c628f2_46 e
example : tests check_fe4c05c628f2_46 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《定西市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b728a6836cff
原文节选
第十四条（节选）　物业服务人擅自承接未经查验的物业，因物业共用部位、共用设施设备缺陷给业主造成损害的，物业服务人应当承担相应的赔偿责任。
条件履责分支核对
-/
def check_a5538cdc7801_14 : Rule := ⟨"物业服务人擅自承接未经查验的物业，因物业共用部位、共用设施设备缺陷给业主造成损害的", .caseFact, "物业服务人", .duty, "承担相应的赔偿责任"⟩
theorem rule_a5538cdc7801_14 (e : Evidence) :
    favorable (review check_a5538cdc7801_14 e) ↔ supported check_a5538cdc7801_14 e :=
  review_iff check_a5538cdc7801_14 e
example : tests check_a5538cdc7801_14 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
