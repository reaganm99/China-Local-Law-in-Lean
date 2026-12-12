import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《绍兴市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281080bb50e2
原文节选
第三十七条（节选）　拟提请常务委员会审议通过的地方性法规案，在法制委员会提出审议结果报告前，常务委员会法制工作委员会可以对地方性法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_1d643f0b43b8_37 : Rule := ⟨"拟提请常务委员会审议通过的地方性法规案，在法制委员会提出审议结果报告前", .before, "常务委员会法制工作委员会", .permission, "对地方性法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_1d643f0b43b8_37 (e : Evidence) :
    favorable (review check_1d643f0b43b8_37 e) ↔ supported check_1d643f0b43b8_37 e :=
  review_iff check_1d643f0b43b8_37 e
example : tests check_1d643f0b43b8_37 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《绍兴市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281080bb50e2
原文节选
第五十三条（节选）　国家机关、社会团体、企业事业组织以及公民认为本市地方性法规的内容与宪法、法律、行政法规和省的地方性法规相抵触，或者与相关地方性法规不协调，或者不适应新的形势要求的，可以向市人民代表大会常务委员会书面提出修改和废止的意见、建议。
条件授权分支核对
-/
def check_1d643f0b43b8_53 : Rule := ⟨"国家机关、社会团体、企业事业组织以及公民认为本市地方性法规的内容与宪法、法律、行政法规和省的地方性法规相抵触，或者与相关地方性法规不协调，或者不适应新的形势要求的", .caseFact, "", .permission, "向市人民代表大会常务委员会书面提出修改和废止的意见、建议"⟩
theorem rule_1d643f0b43b8_53 (e : Evidence) :
    favorable (review check_1d643f0b43b8_53 e) ↔ supported check_1d643f0b43b8_53 e :=
  review_iff check_1d643f0b43b8_53 e
example : tests check_1d643f0b43b8_53 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《绍兴市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de1783ca80f51
原文节选
第十一条（节选）　因地质条件、施工作业等客观原因，城市轨道交通工程与其相邻拟建物业的地下基础设施需要整体施工的，可以由建设单位作为统一的实施主体先行建设；
条件授权分支核对
-/
def check_1cd8e404c84f_11 : Rule := ⟨"因地质条件、施工作业等客观原因，城市轨道交通工程与其相邻拟建物业的地下基础设施需要整体施工的", .caseFact, "", .permission, "由建设单位作为统一的实施主体先行建设"⟩
theorem rule_1cd8e404c84f_11 (e : Evidence) :
    favorable (review check_1cd8e404c84f_11 e) ↔ supported check_1cd8e404c84f_11 e :=
  review_iff check_1cd8e404c84f_11 e
example : tests check_1cd8e404c84f_11 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《绍兴市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce087dc63bfa
原文节选
第四十六条（节选）　物业管理区域内的规划车位、车库，满足业主需要后仍有空余的，可以临时按月出租给物业管理区域外的其他单位和个人。
条件授权分支核对
-/
def check_c234ef54cf3c_46 : Rule := ⟨"物业管理区域内的规划车位、车库，满足业主需要后仍有空余的", .caseFact, "", .permission, "临时按月出租给物业管理区域外的其他单位和个人"⟩
theorem rule_c234ef54cf3c_46 (e : Evidence) :
    favorable (review check_c234ef54cf3c_46 e) ↔ supported check_c234ef54cf3c_46 e :=
  review_iff check_c234ef54cf3c_46 e
example : tests check_c234ef54cf3c_46 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
