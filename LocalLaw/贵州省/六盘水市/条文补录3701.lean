import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《六盘水市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b234a8b10c5
原文节选
第十条（节选）　涉及主管部门之间职责权限不明确，或者意见分歧较大的，市人民政府应当协调各方，明确起草主要单位和协助单位。
条件履责分支核对
-/
def check_d653614b330a_10 : Rule := ⟨"涉及主管部门之间职责权限不明确，或者意见分歧较大的", .caseFact, "市人民政府", .duty, "协调各方，明确起草主要单位和协助单位"⟩
theorem rule_d653614b330a_10 (e : Evidence) :
    favorable (review check_d653614b330a_10 e) ↔ supported check_d653614b330a_10 e :=
  review_iff check_d653614b330a_10 e
example : tests check_d653614b330a_10 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《六盘水市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b234a8b10c5
原文节选
第三十二条（节选）　列入常务委员会会议议程的法规案，各方面的意见比较一致的，可以经两次常务委员会会议审议后交付表决；
条件授权分支核对
-/
def check_d653614b330a_32 : Rule := ⟨"列入常务委员会会议议程的法规案，各方面的意见比较一致的", .caseFact, "", .permission, "经两次常务委员会会议审议后交付表决"⟩
theorem rule_d653614b330a_32 (e : Evidence) :
    favorable (review check_d653614b330a_32 e) ↔ supported check_d653614b330a_32 e :=
  review_iff check_d653614b330a_32 e
example : tests check_d653614b330a_32 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《六盘水市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b234a8b10c5
原文节选
第三十九条（节选）　拟提请常务委员会会议审议通过的法规案，在法制委员会提出审议结果报告前，法制工作机构可以对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_d653614b330a_39 : Rule := ⟨"拟提请常务委员会会议审议通过的法规案，在法制委员会提出审议结果报告前", .before, "法制工作机构", .permission, "对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_d653614b330a_39 (e : Evidence) :
    favorable (review check_d653614b330a_39 e) ↔ supported check_d653614b330a_39 e :=
  review_iff check_d653614b330a_39 e
example : tests check_d653614b330a_39 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《六盘水市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0661211fc6d50
原文节选
第十三条（节选）　因划定或者调整集中式饮用水水源保护区，对保护区内的公民、法人或者其他组织的合法权益造成损失的，应当依法补偿。
条件履责分支核对
-/
def check_057b76f6d51c_13 : Rule := ⟨"因划定或者调整集中式饮用水水源保护区，对保护区内的公民、法人或者其他组织的合法权益造成损失的", .caseFact, "", .duty, "依法补偿"⟩
theorem rule_057b76f6d51c_13 (e : Evidence) :
    favorable (review check_057b76f6d51c_13 e) ↔ supported check_057b76f6d51c_13 e :=
  review_iff check_057b76f6d51c_13 e
example : tests check_057b76f6d51c_13 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
