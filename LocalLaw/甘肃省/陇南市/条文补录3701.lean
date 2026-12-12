import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《陇南市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196c226605b295f
原文节选
第三十三条（节选）　列入常务委员会会议议程的法规案，各方面意见比较一致的，可以经两次常务委员会会议审议后交付常务委员会会议表决。
条件授权分支核对
-/
def check_344d81a25f43_33 : Rule := ⟨"列入常务委员会会议议程的法规案，各方面意见比较一致的", .caseFact, "", .permission, "经两次常务委员会会议审议后交付常务委员会会议表决"⟩
theorem rule_344d81a25f43_33 (e : Evidence) :
    favorable (review check_344d81a25f43_33 e) ↔ supported check_344d81a25f43_33 e :=
  review_iff check_344d81a25f43_33 e
example : tests check_344d81a25f43_33 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《陇南市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196c226605b295f
原文节选
第四十一条（节选）　拟提请常务委员会会议审议通过的法规案，在法制委员会提出审议结果报告前，常务委员会法制工作机构可以对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_344d81a25f43_41 : Rule := ⟨"拟提请常务委员会会议审议通过的法规案，在法制委员会提出审议结果报告前", .before, "常务委员会法制工作机构", .permission, "对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_344d81a25f43_41 (e : Evidence) :
    favorable (review check_344d81a25f43_41 e) ↔ supported check_344d81a25f43_41 e :=
  review_iff check_344d81a25f43_41 e
example : tests check_344d81a25f43_41 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《陇南市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196c226605b295f
原文节选
第六十七条（节选）　经立法后评估认为需要对地方性法规进行修改、废止的，可以由有提案权的提案人依照法定程序向市人民代表大会或者常务委员会提出修改、废止的议案。
条件授权分支核对
-/
def check_344d81a25f43_67 : Rule := ⟨"经立法后评估认为需要对地方性法规进行修改、废止的", .caseFact, "", .permission, "由有提案权的提案人依照法定程序向市人民代表大会或者常务委员会提出修改、废止的议案"⟩
theorem rule_344d81a25f43_67 (e : Evidence) :
    favorable (review check_344d81a25f43_67 e) ↔ supported check_344d81a25f43_67 e :=
  review_iff check_344d81a25f43_67 e
example : tests check_344d81a25f43_67 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《陇南市哈达铺红军长征旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187ee96cb2f7a1a
原文节选
第二十二条（节选）　在哈达铺红军长征旧址内拍摄制作影像作品的，拍摄制作单位或者个人应当采取保护措施确保文物安全，并遵守保护管理相关规定，自觉接受监督。
条件履责分支核对
-/
def check_df932d460ccb_22 : Rule := ⟨"在哈达铺红军长征旧址内拍摄制作影像作品的", .caseFact, "拍摄制作单位或者个人", .duty, "采取保护措施确保文物安全，并遵守保护管理相关规定，自觉接受监督"⟩
theorem rule_df932d460ccb_22 (e : Evidence) :
    favorable (review check_df932d460ccb_22 e) ↔ supported check_df932d460ccb_22 e :=
  review_iff check_df932d460ccb_22 e
example : tests check_df932d460ccb_22 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《陇南市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a54b6c9f3cd0
原文节选
第三十条（节选）　利用业主共有部分产生的收益由物业服务人管理的，应当单独列账，独立核算，定期向业主大会、业主委员会报告收支情况。
条件履责分支核对
-/
def check_7c74d41aef51_30 : Rule := ⟨"利用业主共有部分产生的收益由物业服务人管理的", .caseFact, "", .duty, "单独列账，独立核算，定期向业主大会、业主委员会报告收支情况"⟩
theorem rule_7c74d41aef51_30 (e : Evidence) :
    favorable (review check_7c74d41aef51_30 e) ↔ supported check_7c74d41aef51_30 e :=
  review_iff check_7c74d41aef51_30 e
example : tests check_7c74d41aef51_30 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《陇南市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a54b6c9f3cd0
原文节选
第三十二条（节选）　物业服务合同期限届满九十日前，业主委员会应当组织召开业主大会，依法共同决定续聘或者选聘新的物业服务人。
事前履责分支核对
-/
def check_7c74d41aef51_32 : Rule := ⟨"物业服务合同期限届满九十日前", .before, "业主委员会", .duty, "组织召开业主大会，依法共同决定续聘或者选聘新的物业服务人"⟩
theorem rule_7c74d41aef51_32 (e : Evidence) :
    favorable (review check_7c74d41aef51_32 e) ↔ supported check_7c74d41aef51_32 e :=
  review_iff check_7c74d41aef51_32 e
example : tests check_7c74d41aef51_32 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
