import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《岳阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019449045ae90af2
原文节选
第二十三条（节选）　列入市人民代表大会常务委员会会议议程的地方性法规案，各方面意见比较一致的，可以经两次常务委员会会议审议后交付表决。
条件授权分支核对
-/
def check_0cdb35d78054_23 : Rule := ⟨"列入市人民代表大会常务委员会会议议程的地方性法规案，各方面意见比较一致的", .caseFact, "", .permission, "经两次常务委员会会议审议后交付表决"⟩
theorem rule_0cdb35d78054_23 (e : Evidence) :
    favorable (review check_0cdb35d78054_23 e) ↔ supported check_0cdb35d78054_23 e :=
  review_iff check_0cdb35d78054_23 e
example : tests check_0cdb35d78054_23 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《岳阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019449045ae90af2
原文节选
第三十条（节选）　拟提请市人民代表大会常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前，常务委员会法制工作委员会可以对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_0cdb35d78054_30 : Rule := ⟨"拟提请市人民代表大会常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前", .before, "常务委员会法制工作委员会", .permission, "对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_0cdb35d78054_30 (e : Evidence) :
    favorable (review check_0cdb35d78054_30 e) ↔ supported check_0cdb35d78054_30 e :=
  review_iff check_0cdb35d78054_30 e
example : tests check_0cdb35d78054_30 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《岳阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019449045ae90af2
原文节选
第四十八条（节选）　市人民代表大会及其常务委员会制定的地方性法规，在报请省人民代表大会常务委员会批准过程中，市人民代表大会常务委员会或者其授权的主任会议可以根据省人民代表大会常务委员会的审查意见，对地方性法规个别条文进行修改。
期间授权分支核对
-/
def check_0cdb35d78054_48 : Rule := ⟨"市人民代表大会及其常务委员会制定的地方性法规，在报请省人民代表大会常务委员会批准过程中", .during, "市人民代表大会常务委员会或者其授权的主任会议", .permission, "根据省人民代表大会常务委员会的审查意见，对地方性法规个别条文进行修改"⟩
theorem rule_0cdb35d78054_48 (e : Evidence) :
    favorable (review check_0cdb35d78054_48 e) ↔ supported check_0cdb35d78054_48 e :=
  review_iff check_0cdb35d78054_48 e
example : tests check_0cdb35d78054_48 =
    [.pending, .pending, .pending, .pending, .permitted, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《岳阳市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a963bec9e52cb
原文节选
第十七条（节选）　村民申请易地建房的，应当提供在新房建成后六个月内处置原有建筑物并退出原有宅基地的承诺书，再按照本条例第十六条规定办理村民住房建设审批手续。
条件履责分支核对
-/
def check_381442d90b91_17 : Rule := ⟨"村民申请易地建房的", .caseFact, "", .duty, "提供在新房建成后六个月内处置原有建筑物并退出原有宅基地的承诺书，再按照本条例第十六条规定办理村民住房建设审批手续"⟩
theorem rule_381442d90b91_17 (e : Evidence) :
    favorable (review check_381442d90b91_17 e) ↔ supported check_381442d90b91_17 e :=
  review_iff check_381442d90b91_17 e
example : tests check_381442d90b91_17 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《岳阳市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d66ed102131dc
原文节选
第十六条（节选）　地下管线工程需要迁移、变更既有地下管线的，建设单位应当征得地下管线权属单位或者管理维护单位同意，并依法办理相关手续。
条件履责分支核对
-/
def check_3e4fb5724ef6_16 : Rule := ⟨"地下管线工程需要迁移、变更既有地下管线的", .caseFact, "建设单位", .duty, "征得地下管线权属单位或者管理维护单位同意，并依法办理相关手续"⟩
theorem rule_3e4fb5724ef6_16 (e : Evidence) :
    favorable (review check_3e4fb5724ef6_16 e) ↔ supported check_3e4fb5724ef6_16 e :=
  review_iff check_3e4fb5724ef6_16 e
example : tests check_3e4fb5724ef6_16 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
