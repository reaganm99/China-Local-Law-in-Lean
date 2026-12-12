import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《萍乡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740e9048695480
原文节选
第二十一条（节选）　属于违法行为的，应当及时制止，通报有关行政执法部门并协助调查取证。
条件履责分支核对
-/
def check_2555d66fe92e_21 : Rule := ⟨"属于违法行为的", .caseFact, "", .duty, "及时制止，通报有关行政执法部门并协助调查取证"⟩
theorem rule_2555d66fe92e_21 (e : Evidence) :
    favorable (review check_2555d66fe92e_21 e) ↔ supported check_2555d66fe92e_21 e :=
  review_iff check_2555d66fe92e_21 e
example : tests check_2555d66fe92e_21 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《萍乡市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018653ff6cd6450b
原文节选
第二十一条（节选）　没有聘请物业服务企业或者没有管理单位的，所在地乡镇人民政府、街道办事处应当指导帮助村（居）民委员会确定电动车停放、充电消防安全管理人员，落实管理责任。
条件履责分支核对
-/
def check_4128eb28702e_21 : Rule := ⟨"没有聘请物业服务企业或者没有管理单位的", .caseFact, "所在地乡镇人民政府、街道办事处", .duty, "指导帮助村（居）民委员会确定电动车停放、充电消防安全管理人员，落实管理责任"⟩
theorem rule_4128eb28702e_21 (e : Evidence) :
    favorable (review check_4128eb28702e_21 e) ↔ supported check_4128eb28702e_21 e :=
  review_iff check_4128eb28702e_21 e
example : tests check_4128eb28702e_21 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《萍乡市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4dbbe0660b36
原文节选
第四十二条（节选）　拟提请常务委员会会议审议通过的法规案，在法制委员会提出审议结果报告前，常务委员会法制工作机构可以对法规案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_918c4982f5e0_42 : Rule := ⟨"拟提请常务委员会会议审议通过的法规案，在法制委员会提出审议结果报告前", .before, "常务委员会法制工作机构", .permission, "对法规案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_918c4982f5e0_42 (e : Evidence) :
    favorable (review check_918c4982f5e0_42 e) ↔ supported check_918c4982f5e0_42 e :=
  review_iff check_918c4982f5e0_42 e
example : tests check_918c4982f5e0_42 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
