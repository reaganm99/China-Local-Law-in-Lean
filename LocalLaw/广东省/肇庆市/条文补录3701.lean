import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《肇庆市供电设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f2c2042c0e5c
原文节选
第十三条（节选）　供电设施建设项目涉及征地的，征地公告发布前已有的林木、建筑物、构筑物及其他设施，需要修剪、砍伐或者拆除的，建设单位应当按照县（市、区）人民政府依法制定的补偿标准给予一次性补偿，并依法办理相关手续。
条件履责分支核对
-/
def check_0ce5bdf6fc37_13 : Rule := ⟨"供电设施建设项目涉及征地的，征地公告发布前已有的林木、建筑物、构筑物及其他设施，需要修剪、砍伐或者拆除的", .caseFact, "建设单位", .duty, "按照县（市、区）人民政府依法制定的补偿标准给予一次性补偿，并依法办理相关手续"⟩
theorem rule_0ce5bdf6fc37_13 (e : Evidence) :
    favorable (review check_0ce5bdf6fc37_13 e) ↔ supported check_0ce5bdf6fc37_13 e :=
  review_iff check_0ce5bdf6fc37_13 e
example : tests check_0ce5bdf6fc37_13 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《肇庆市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905c810def493f
原文节选
第四十二条（节选）　列入常务委员会会议议程的地方性法规案，各方面意见比较一致的，可以经两次常务委员会会议审议后交付表决；
条件授权分支核对
-/
def check_b2c79f8cedf7_42 : Rule := ⟨"列入常务委员会会议议程的地方性法规案，各方面意见比较一致的", .caseFact, "", .permission, "经两次常务委员会会议审议后交付表决"⟩
theorem rule_b2c79f8cedf7_42 (e : Evidence) :
    favorable (review check_b2c79f8cedf7_42 e) ↔ supported check_b2c79f8cedf7_42 e :=
  review_iff check_b2c79f8cedf7_42 e
example : tests check_b2c79f8cedf7_42 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《肇庆市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905c810def493f
原文节选
第四十八条（节选）　法制委员会审议地方性法规案时，应当邀请有关的专门委员会或者常务委员会工作机构的成员列席会议，发表意见。
当时履责分支核对
-/
def check_b2c79f8cedf7_48 : Rule := ⟨"法制委员会审议地方性法规案时", .atEvent, "", .duty, "邀请有关的专门委员会或者常务委员会工作机构的成员列席会议，发表意见"⟩
theorem rule_b2c79f8cedf7_48 (e : Evidence) :
    favorable (review check_b2c79f8cedf7_48 e) ↔ supported check_b2c79f8cedf7_48 e :=
  review_iff check_b2c79f8cedf7_48 e
example : tests check_b2c79f8cedf7_48 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《肇庆市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905c810def493f
原文节选
第五十三条（节选）　拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前，常务委员会法制工作机构可以对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_b2c79f8cedf7_53 : Rule := ⟨"拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前", .before, "常务委员会法制工作机构", .permission, "对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_b2c79f8cedf7_53 (e : Evidence) :
    favorable (review check_b2c79f8cedf7_53 e) ↔ supported check_b2c79f8cedf7_53 e :=
  review_iff check_b2c79f8cedf7_53 e
example : tests check_b2c79f8cedf7_53 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
