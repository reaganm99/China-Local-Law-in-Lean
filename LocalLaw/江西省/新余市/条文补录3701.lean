import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《新余市仙女湖水体保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168dba2cb470d13
原文节选
第二十七条（节选）　仙女湖水体保护相关主管部门未按照联席会议制度的规定履行处理仙女湖水体保护违法行为的职责，或者未按照规定履行仙女湖水体保护其他职责的，市人民政府可以约谈该部门负责人。
条件授权分支核对
-/
def check_2b5c4e9dd3b9_27 : Rule := ⟨"仙女湖水体保护相关主管部门未按照联席会议制度的规定履行处理仙女湖水体保护违法行为的职责，或者未按照规定履行仙女湖水体保护其他职责的", .caseFact, "市人民政府", .permission, "约谈该部门负责人"⟩
theorem rule_2b5c4e9dd3b9_27 (e : Evidence) :
    favorable (review check_2b5c4e9dd3b9_27 e) ↔ supported check_2b5c4e9dd3b9_27 e :=
  review_iff check_2b5c4e9dd3b9_27 e
example : tests check_2b5c4e9dd3b9_27 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《新余市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efe4022fb3
原文节选
第三十二条（节选）　列入常务委员会会议议程的地方性法规案，各方面意见比较一致的，可以经两次常务委员会会议审议后交付表决；
条件授权分支核对
-/
def check_f74f5f7998ea_32 : Rule := ⟨"列入常务委员会会议议程的地方性法规案，各方面意见比较一致的", .caseFact, "", .permission, "经两次常务委员会会议审议后交付表决"⟩
theorem rule_f74f5f7998ea_32 (e : Evidence) :
    favorable (review check_f74f5f7998ea_32 e) ↔ supported check_f74f5f7998ea_32 e :=
  review_iff check_f74f5f7998ea_32 e
example : tests check_f74f5f7998ea_32 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《新余市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efe4022fb3
原文节选
第四十一条（节选）　拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前，常务委员会工作机构可以对地方性法规草案中主要制度规范的可行性、地方性法规出台时机、地方性法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_f74f5f7998ea_41 : Rule := ⟨"拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前", .before, "常务委员会工作机构", .permission, "对地方性法规草案中主要制度规范的可行性、地方性法规出台时机、地方性法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_f74f5f7998ea_41 (e : Evidence) :
    favorable (review check_f74f5f7998ea_41 e) ↔ supported check_f74f5f7998ea_41 e :=
  review_iff check_f74f5f7998ea_41 e
example : tests check_f74f5f7998ea_41 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
