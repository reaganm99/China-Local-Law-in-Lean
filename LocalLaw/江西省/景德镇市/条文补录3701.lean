import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《景德镇市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f404f37066644
原文节选
第三十五条（节选）　确定建设综合管廊的区域，新建、改建、扩建城市道路时，应当根据综合管廊专项规划同步建设综合管廊。
当时履责分支核对
-/
def check_cb9c55c4cc90_35 : Rule := ⟨"确定建设综合管廊的区域，新建、改建、扩建城市道路时", .atEvent, "", .duty, "根据综合管廊专项规划同步建设综合管廊"⟩
theorem rule_cb9c55c4cc90_35 (e : Evidence) :
    favorable (review check_cb9c55c4cc90_35 e) ↔ supported check_cb9c55c4cc90_35 e :=
  review_iff check_cb9c55c4cc90_35 e
example : tests check_cb9c55c4cc90_35 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《景德镇市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813a9f6543e
原文节选
第二十七条（节选）　列入常务委员会会议议程的法规案，各方面意见比较一致的，可以经两次常务委员会会议审议后交付表决；
条件授权分支核对
-/
def check_f5c889cb55a4_27 : Rule := ⟨"列入常务委员会会议议程的法规案，各方面意见比较一致的", .caseFact, "", .permission, "经两次常务委员会会议审议后交付表决"⟩
theorem rule_f5c889cb55a4_27 (e : Evidence) :
    favorable (review check_f5c889cb55a4_27 e) ↔ supported check_f5c889cb55a4_27 e :=
  review_iff check_f5c889cb55a4_27 e
example : tests check_f5c889cb55a4_27 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《景德镇市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813a9f6543e
原文节选
第三十五条（节选）　拟提请常务委员会会议审议通过的法规案，在法制委员会提出审议结果报告前，常务委员会法制工作机构可以对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_f5c889cb55a4_35 : Rule := ⟨"拟提请常务委员会会议审议通过的法规案，在法制委员会提出审议结果报告前", .before, "常务委员会法制工作机构", .permission, "对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_f5c889cb55a4_35 (e : Evidence) :
    favorable (review check_f5c889cb55a4_35 e) ↔ supported check_f5c889cb55a4_35 e :=
  review_iff check_f5c889cb55a4_35 e
example : tests check_f5c889cb55a4_35 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《景德镇市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813a9f6543e
原文节选
第五十七条（节选）　本市地方性法规生效后，国家和本省制定、修改、废止相应的法律、法规，市地方性法规与其相抵触的，应当及时予以修改或者废止。
条件履责分支核对
-/
def check_f5c889cb55a4_57 : Rule := ⟨"本市地方性法规生效后，国家和本省制定、修改、废止相应的法律、法规，市地方性法规与其相抵触的", .caseFact, "", .duty, "及时予以修改或者废止"⟩
theorem rule_f5c889cb55a4_57 (e : Evidence) :
    favorable (review check_f5c889cb55a4_57 e) ↔ supported check_f5c889cb55a4_57 e :=
  review_iff check_f5c889cb55a4_57 e
example : tests check_f5c889cb55a4_57 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
