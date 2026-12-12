import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《钦州市传统村落保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817a8ab219017a8e672e130431
原文节选
第十九条（节选）　传统村落建设控制地带内进行新建、改建、扩建或者重建活动，对建（构）筑物进行修缮和外部装饰装修的，应当符合传统村落保护发展规划的要求，保证建筑形式、体量、风格、色彩以及构造装饰与整体风貌协调一致。
条件履责分支核对
-/
def check_7e4f1afb9755_19 : Rule := ⟨"传统村落建设控制地带内进行新建、改建、扩建或者重建活动，对建（构）筑物进行修缮和外部装饰装修的", .caseFact, "", .duty, "符合传统村落保护发展规划的要求，保证建筑形式、体量、风格、色彩以及构造装饰与整体风貌协调一致"⟩
theorem rule_7e4f1afb9755_19 (e : Evidence) :
    favorable (review check_7e4f1afb9755_19 e) ↔ supported check_7e4f1afb9755_19 e :=
  review_iff check_7e4f1afb9755_19 e
example : tests check_7e4f1afb9755_19 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《钦州市坭兴陶土资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824dc52672c
原文节选
第二条（节选）　在本市行政区域内从事坭兴陶土资源的开采、利用和监督管理以及其他保护活动的，应当遵守本条例。
条件履责分支核对
-/
def check_5dae1cc927b7_2 : Rule := ⟨"在本市行政区域内从事坭兴陶土资源的开采、利用和监督管理以及其他保护活动的", .caseFact, "", .duty, "遵守本条例"⟩
theorem rule_5dae1cc927b7_2 (e : Evidence) :
    favorable (review check_5dae1cc927b7_2 e) ↔ supported check_5dae1cc927b7_2 e :=
  review_iff check_5dae1cc927b7_2 e
example : tests check_5dae1cc927b7_2 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《钦州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbdb700850c5b
原文节选
第十五条（节选）　起草单位在起草法规草案时，应当深入调查研究，广泛听取各方面的意见。
当时履责分支核对
-/
def check_43791976b6d3_15 : Rule := ⟨"起草单位在起草法规草案时", .atEvent, "", .duty, "深入调查研究，广泛听取各方面的意见"⟩
theorem rule_43791976b6d3_15 (e : Evidence) :
    favorable (review check_43791976b6d3_15 e) ↔ supported check_43791976b6d3_15 e :=
  review_iff check_43791976b6d3_15 e
example : tests check_43791976b6d3_15 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《钦州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbdb700850c5b
原文节选
第三十八条（节选）　列入常务委员会会议议程的法规案，各方面的意见比较一致的，可以经两次常务委员会会议审议后交付表决；
条件授权分支核对
-/
def check_43791976b6d3_38 : Rule := ⟨"列入常务委员会会议议程的法规案，各方面的意见比较一致的", .caseFact, "", .permission, "经两次常务委员会会议审议后交付表决"⟩
theorem rule_43791976b6d3_38 (e : Evidence) :
    favorable (review check_43791976b6d3_38 e) ↔ supported check_43791976b6d3_38 e :=
  review_iff check_43791976b6d3_38 e
example : tests check_43791976b6d3_38 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《钦州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbdb700850c5b
原文节选
第四十八条（节选）　拟提请常务委员会会议审议通过的法规案，在法制委员会提出审议结果报告前，常务委员会法制工作机构可以对法规草案中主要制度规范的可行性、地方性法规出台时机、地方性法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_43791976b6d3_48 : Rule := ⟨"拟提请常务委员会会议审议通过的法规案，在法制委员会提出审议结果报告前", .before, "常务委员会法制工作机构", .permission, "对法规草案中主要制度规范的可行性、地方性法规出台时机、地方性法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_43791976b6d3_48 (e : Evidence) :
    favorable (review check_43791976b6d3_48 e) ↔ supported check_43791976b6d3_48 e :=
  review_iff check_43791976b6d3_48 e
example : tests check_43791976b6d3_48 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
