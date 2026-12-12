import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《宜春市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce868e9143ff9
原文节选
第三十四条（节选）　生活垃圾处置单位在接收生活垃圾收集、运输单位交付的生活垃圾时，发现不符合分类要求的，可以要求生活垃圾收集、运输单位进行分拣；
条件授权分支核对
-/
def check_7f6cc3eec192_34 : Rule := ⟨"生活垃圾处置单位在接收生活垃圾收集、运输单位交付的生活垃圾时，发现不符合分类要求的", .caseFact, "", .permission, "要求生活垃圾收集、运输单位进行分拣"⟩
theorem rule_7f6cc3eec192_34 (e : Evidence) :
    favorable (review check_7f6cc3eec192_34 e) ↔ supported check_7f6cc3eec192_34 e :=
  review_iff check_7f6cc3eec192_34 e
example : tests check_7f6cc3eec192_34 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《宜春市立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101630b6a558f28b7
原文节选
第二十九条（节选）　列入常务委员会会议议程的法规案，各方面意见比较一致的，可以经两次常务委员会会议审议后交付表决。
条件授权分支核对
-/
def check_c51bdda93d44_29 : Rule := ⟨"列入常务委员会会议议程的法规案，各方面意见比较一致的", .caseFact, "", .permission, "经两次常务委员会会议审议后交付表决"⟩
theorem rule_c51bdda93d44_29 (e : Evidence) :
    favorable (review check_c51bdda93d44_29 e) ↔ supported check_c51bdda93d44_29 e :=
  review_iff check_c51bdda93d44_29 e
example : tests check_c51bdda93d44_29 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《宜春市立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101630b6a558f28b7
原文节选
第三十七条（节选）　拟提请常务委员会会议审议通过的法规案，在法制委员会提出审议结果报告前，常务委员会法制工作机构可以对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_c51bdda93d44_37 : Rule := ⟨"拟提请常务委员会会议审议通过的法规案，在法制委员会提出审议结果报告前", .before, "常务委员会法制工作机构", .permission, "对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_c51bdda93d44_37 (e : Evidence) :
    favorable (review check_c51bdda93d44_37 e) ↔ supported check_c51bdda93d44_37 e :=
  review_iff check_c51bdda93d44_37 e
example : tests check_c51bdda93d44_37 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《宜春市立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101630b6a558f28b7
原文节选
第五十五条（节选）　本市法规生效后，国家和本省制定、修改、废止相应的法律、法规，本市法规与其相抵触的，应当及时予以修改或者废止。
条件履责分支核对
-/
def check_c51bdda93d44_55 : Rule := ⟨"本市法规生效后，国家和本省制定、修改、废止相应的法律、法规，本市法规与其相抵触的", .caseFact, "", .duty, "及时予以修改或者废止"⟩
theorem rule_c51bdda93d44_55 (e : Evidence) :
    favorable (review check_c51bdda93d44_55 e) ↔ supported check_c51bdda93d44_55 e :=
  review_iff check_c51bdda93d44_55 e
example : tests check_c51bdda93d44_55 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
