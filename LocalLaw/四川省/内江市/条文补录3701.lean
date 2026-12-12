import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《内江市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d0be4ef001c
原文节选
第四十条（节选）　列入常务委员会会议议程的地方性法规案，各方面意见比较一致的，可以经两次常务委员会会议审议后交付表决。
条件授权分支核对
-/
def check_0ce8f41ab7e1_40 : Rule := ⟨"列入常务委员会会议议程的地方性法规案，各方面意见比较一致的", .caseFact, "", .permission, "经两次常务委员会会议审议后交付表决"⟩
theorem rule_0ce8f41ab7e1_40 (e : Evidence) :
    favorable (review check_0ce8f41ab7e1_40 e) ↔ supported check_0ce8f41ab7e1_40 e :=
  review_iff check_0ce8f41ab7e1_40 e
example : tests check_0ce8f41ab7e1_40 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《内江市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d0be4ef001c
原文节选
第四十九条（节选）　拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前，法制工作机构可以对地方性法规草案中主要制度规范的可行性、地方性法规出台时机、地方性法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_0ce8f41ab7e1_49 : Rule := ⟨"拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前", .before, "法制工作机构", .permission, "对地方性法规草案中主要制度规范的可行性、地方性法规出台时机、地方性法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_0ce8f41ab7e1_49 (e : Evidence) :
    favorable (review check_0ce8f41ab7e1_49 e) ↔ supported check_0ce8f41ab7e1_49 e :=
  review_iff check_0ce8f41ab7e1_49 e
example : tests check_0ce8f41ab7e1_49 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《内江市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee72e2974ab9
原文节选
第十九条（节选）　城市绿地中的树木因不可抗力危及交通、管线及公民生命、房屋安全时，有关单位可以先行修剪、扶正、移植或者砍伐，并及时报告城市园林绿化行政主管部门和绿地管理单位。
当时授权分支核对
-/
def check_01d02694f337_19 : Rule := ⟨"城市绿地中的树木因不可抗力危及交通、管线及公民生命、房屋安全时", .atEvent, "有关单位", .permission, "先行修剪、扶正、移植或者砍伐，并及时报告城市园林绿化行政主管部门和绿地管理单位"⟩
theorem rule_01d02694f337_19 (e : Evidence) :
    favorable (review check_01d02694f337_19 e) ↔ supported check_01d02694f337_19 e :=
  review_iff check_01d02694f337_19 e
example : tests check_01d02694f337_19 =
    [.pending, .pending, .pending, .permitted, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《内江市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01e4053153a1
原文节选
第十六条（节选）　城市主要街道和重点区域的建（构）筑物临街一侧需要设置隔离设施的，应当采用透景围墙或者栅栏、绿篱、花坛（池）、草坪等形式，并保持整洁、美观。
条件履责分支核对
-/
def check_3a2a65458642_16 : Rule := ⟨"城市主要街道和重点区域的建（构）筑物临街一侧需要设置隔离设施的", .caseFact, "", .duty, "采用透景围墙或者栅栏、绿篱、花坛（池）、草坪等形式，并保持整洁、美观"⟩
theorem rule_3a2a65458642_16 (e : Evidence) :
    favorable (review check_3a2a65458642_16 e) ↔ supported check_3a2a65458642_16 e :=
  review_iff check_3a2a65458642_16 e
example : tests check_3a2a65458642_16 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
