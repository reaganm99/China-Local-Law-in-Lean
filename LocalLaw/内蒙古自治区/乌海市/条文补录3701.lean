import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《乌海市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909a3e70271834
原文节选
第四十一条（节选）　拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前，常务委员会有关工作机构可以对地方性法规草案中主要制度规范的可行性、地方性法规出台时机、地方性法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_41f2a22450c3_41 : Rule := ⟨"拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前", .before, "常务委员会有关工作机构", .permission, "对地方性法规草案中主要制度规范的可行性、地方性法规出台时机、地方性法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_41f2a22450c3_41 (e : Evidence) :
    favorable (review check_41f2a22450c3_41 e) ↔ supported check_41f2a22450c3_41 e :=
  review_iff check_41f2a22450c3_41 e
example : tests check_41f2a22450c3_41 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《乌海市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0573abf017fb8
原文节选
第十三条（节选）　鼓励采矿单位或者建设单位采取回收利用等技术措施，优先利用疏干排水，未能全部利用的，应当处理达标后排放，防止污染地下水。
条件履责分支核对
-/
def check_219fd1f3191a_13 : Rule := ⟨"鼓励采矿单位或者建设单位采取回收利用等技术措施，优先利用疏干排水，未能全部利用的", .caseFact, "", .duty, "处理达标后排放，防止污染地下水"⟩
theorem rule_219fd1f3191a_13 (e : Evidence) :
    favorable (review check_219fd1f3191a_13 e) ↔ supported check_219fd1f3191a_13 e :=
  review_iff check_219fd1f3191a_13 e
example : tests check_219fd1f3191a_13 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《乌海市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194009c94800eb5
原文节选
第十八条（节选）　未取得建设工程规划许可证，或者未按建设工程规划许可建设的，不得进行建设施工。
条件禁令分支核对
-/
def check_86381279d0c8_18 : Rule := ⟨"未取得建设工程规划许可证，或者未按建设工程规划许可建设的", .caseFact, "", .ban, "进行建设施工"⟩
theorem rule_86381279d0c8_18 (e : Evidence) :
    favorable (review check_86381279d0c8_18 e) ↔ supported check_86381279d0c8_18 e :=
  review_iff check_86381279d0c8_18 e
example : tests check_86381279d0c8_18 =
    [.forbiddenAct, .pending, .pending, .pending, .pending, .refrained, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
