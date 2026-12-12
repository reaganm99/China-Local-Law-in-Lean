import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《双鸭山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01971ebad46b0c0d
原文节选
第五十条（节选）　拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前，常务委员会法制工作机构可以对地方性法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_51f6c3c38542_50 : Rule := ⟨"拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前", .before, "常务委员会法制工作机构", .permission, "对地方性法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_51f6c3c38542_50 (e : Evidence) :
    favorable (review check_51f6c3c38542_50 e) ↔ supported check_51f6c3c38542_50 e :=
  review_iff check_51f6c3c38542_50 e
example : tests check_51f6c3c38542_50 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《双鸭山市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be2cf84613831
原文节选
第十八条（节选）　在业主委员会任期内出现无法正常履行职责或者拒不履行职责的情况，或者业主委员会任期届满仍未组织召开业主大会会议进行换届选举的，物业所在地街道办事处或者乡镇人民政府应当组织召开业主大会会议，选举产生新一届业主委员会。
条件履责分支核对
-/
def check_a18a1f7e6601_18 : Rule := ⟨"在业主委员会任期内出现无法正常履行职责或者拒不履行职责的情况，或者业主委员会任期届满仍未组织召开业主大会会议进行换届选举的", .caseFact, "物业所在地街道办事处或者乡镇人民政府", .duty, "组织召开业主大会会议，选举产生新一届业主委员会"⟩
theorem rule_a18a1f7e6601_18 (e : Evidence) :
    favorable (review check_a18a1f7e6601_18 e) ↔ supported check_a18a1f7e6601_18 e :=
  review_iff check_a18a1f7e6601_18 e
example : tests check_a18a1f7e6601_18 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
