import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《北海市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0222c2a996722
原文节选
第十七条（节选）　经批准临时利用广场等公共场地举办庆典、宣传、促销、表演等活动的，举办单位或者个人应当设置临时环境卫生设施，保持场地的卫生整洁，并在活动结束后及时清除临时设施和废弃物。
条件履责分支核对
-/
def check_1a2c3b94b74e_17 : Rule := ⟨"经批准临时利用广场等公共场地举办庆典、宣传、促销、表演等活动的", .caseFact, "举办单位或者个人", .duty, "设置临时环境卫生设施，保持场地的卫生整洁，并在活动结束后及时清除临时设施和废弃物"⟩
theorem rule_1a2c3b94b74e_17 (e : Evidence) :
    favorable (review check_1a2c3b94b74e_17 e) ↔ supported check_1a2c3b94b74e_17 e :=
  review_iff check_1a2c3b94b74e_17 e
example : tests check_1a2c3b94b74e_17 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《北海市矿产资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172cc3a5d180c24
原文节选
第二十条（节选）　勘查、开采矿产资源，造成生态环境损害的，应当依法承担生态环境损害赔偿责任；
条件履责分支核对
-/
def check_acc68d3d4573_20 : Rule := ⟨"勘查、开采矿产资源，造成生态环境损害的", .caseFact, "", .duty, "依法承担生态环境损害赔偿责任"⟩
theorem rule_acc68d3d4573_20 (e : Evidence) :
    favorable (review check_acc68d3d4573_20 e) ↔ supported check_acc68d3d4573_20 e :=
  review_iff check_acc68d3d4573_20 e
example : tests check_acc68d3d4573_20 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《北海市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2516bcde73ce
原文节选
第三十七条（节选）　列入常务委员会会议议程的法规案，各方面的意见比较一致的，可以经过两次常务委员会会议审议后交付表决；
条件授权分支核对
-/
def check_321b9ca12ad7_37 : Rule := ⟨"列入常务委员会会议议程的法规案，各方面的意见比较一致的", .caseFact, "", .permission, "经过两次常务委员会会议审议后交付表决"⟩
theorem rule_321b9ca12ad7_37 (e : Evidence) :
    favorable (review check_321b9ca12ad7_37 e) ↔ supported check_321b9ca12ad7_37 e :=
  review_iff check_321b9ca12ad7_37 e
example : tests check_321b9ca12ad7_37 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《北海市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2516bcde73ce
原文节选
第四十九条（节选）　拟提请常务委员会会议审议通过的法规案，在监察和司法法律委员会提出审议结果报告前，常务委员会法制工作机构可以对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_321b9ca12ad7_49 : Rule := ⟨"拟提请常务委员会会议审议通过的法规案，在监察和司法法律委员会提出审议结果报告前", .before, "常务委员会法制工作机构", .permission, "对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_321b9ca12ad7_49 (e : Evidence) :
    favorable (review check_321b9ca12ad7_49 e) ↔ supported check_321b9ca12ad7_49 e :=
  review_iff check_321b9ca12ad7_49 e
example : tests check_321b9ca12ad7_49 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
