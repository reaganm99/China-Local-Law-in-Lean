import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《邵阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901951d83f3c06454
原文节选
第二十四条（节选）　列入市人民代表大会常务委员会会议议程的地方性法规案，各方面意见比较一致的，可以经两次常务委员会会议审议后交付表决。
条件授权分支核对
-/
def check_75fba41cc3e6_24 : Rule := ⟨"列入市人民代表大会常务委员会会议议程的地方性法规案，各方面意见比较一致的", .caseFact, "", .permission, "经两次常务委员会会议审议后交付表决"⟩
theorem rule_75fba41cc3e6_24 (e : Evidence) :
    favorable (review check_75fba41cc3e6_24 e) ↔ supported check_75fba41cc3e6_24 e :=
  review_iff check_75fba41cc3e6_24 e
example : tests check_75fba41cc3e6_24 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《邵阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901951d83f3c06454
原文节选
第二十九条（节选）　地方性法规案中有关问题专业性较强，需要进行可行性评价的，应当召开论证会，听取有关专家、部门和人大代表等方面的意见。
条件履责分支核对
-/
def check_75fba41cc3e6_29 : Rule := ⟨"地方性法规案中有关问题专业性较强，需要进行可行性评价的", .caseFact, "", .duty, "召开论证会，听取有关专家、部门和人大代表等方面的意见"⟩
theorem rule_75fba41cc3e6_29 (e : Evidence) :
    favorable (review check_75fba41cc3e6_29 e) ↔ supported check_75fba41cc3e6_29 e :=
  review_iff check_75fba41cc3e6_29 e
example : tests check_75fba41cc3e6_29 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《邵阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901951d83f3c06454
原文节选
第三十一条（节选）　拟提请市人民代表大会常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前，常务委员会法制工作委员会可以对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_75fba41cc3e6_31 : Rule := ⟨"拟提请市人民代表大会常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前", .before, "常务委员会法制工作委员会", .permission, "对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_75fba41cc3e6_31 (e : Evidence) :
    favorable (review check_75fba41cc3e6_31 e) ↔ supported check_75fba41cc3e6_31 e :=
  review_iff check_75fba41cc3e6_31 e
example : tests check_75fba41cc3e6_31 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《邵阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901951d83f3c06454
原文节选
第四十九条（节选）　市人民代表大会及其常务委员会制定的地方性法规，在报请省人民代表大会常务委员会批准过程中，市人民代表大会常务委员会或者其授权的主任会议可以根据省人民代表大会常务委员会的审查意见，对地方性法规个别条文进行修改。
期间授权分支核对
-/
def check_75fba41cc3e6_49 : Rule := ⟨"市人民代表大会及其常务委员会制定的地方性法规，在报请省人民代表大会常务委员会批准过程中", .during, "市人民代表大会常务委员会或者其授权的主任会议", .permission, "根据省人民代表大会常务委员会的审查意见，对地方性法规个别条文进行修改"⟩
theorem rule_75fba41cc3e6_49 (e : Evidence) :
    favorable (review check_75fba41cc3e6_49 e) ↔ supported check_75fba41cc3e6_49 e :=
  review_iff check_75fba41cc3e6_49 e
example : tests check_75fba41cc3e6_49 =
    [.pending, .pending, .pending, .pending, .permitted, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《邵阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01685ac60cbd0f32
原文节选
第十三条（节选）　本市城市、县城规划区内新建、改建、扩建工程项目的配套绿化面积，因特殊条件限制达不到规定标准的，建设单位应当按所缺面积在城市管理部门规定的地点、期限进行异地补绿。
条件履责分支核对
-/
def check_20e99a3c1324_13 : Rule := ⟨"本市城市、县城规划区内新建、改建、扩建工程项目的配套绿化面积，因特殊条件限制达不到规定标准的", .caseFact, "建设单位", .duty, "按所缺面积在城市管理部门规定的地点、期限进行异地补绿"⟩
theorem rule_20e99a3c1324_13 (e : Evidence) :
    favorable (review check_20e99a3c1324_13 e) ↔ supported check_20e99a3c1324_13 e :=
  review_iff check_20e99a3c1324_13 e
example : tests check_20e99a3c1324_13 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
