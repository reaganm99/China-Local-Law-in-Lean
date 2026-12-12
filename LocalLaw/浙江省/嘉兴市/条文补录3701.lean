import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《嘉兴市儿童友好城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f3ba4db0936d3
原文节选
第八条（节选）　市、县（市、区）人民政府及其有关部门在编制国土空间总体规划、详细规划以及相关专项规划时，应当融入儿童友好理念，推动城市建设适应儿童成长，满足儿童发展需求。
当时履责分支核对
-/
def check_7c267787f2b9_8 : Rule := ⟨"市、县（市、区）人民政府及其有关部门在编制国土空间总体规划、详细规划以及相关专项规划时", .atEvent, "", .duty, "融入儿童友好理念，推动城市建设适应儿童成长，满足儿童发展需求"⟩
theorem rule_7c267787f2b9_8 (e : Evidence) :
    favorable (review check_7c267787f2b9_8 e) ↔ supported check_7c267787f2b9_8 e :=
  review_iff check_7c267787f2b9_8 e
example : tests check_7c267787f2b9_8 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《嘉兴市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905dfe16f35b58
原文节选
第三十九条（节选）　拟提请常务委员会审议通过的地方性法规案，在法制委员会提出审议结果报告前，常务委员会法制工作委员会可以对法规草案中主要制度规范的可行性、地方性法规出台时机、地方性法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_75f964af02f9_39 : Rule := ⟨"拟提请常务委员会审议通过的地方性法规案，在法制委员会提出审议结果报告前", .before, "常务委员会法制工作委员会", .permission, "对法规草案中主要制度规范的可行性、地方性法规出台时机、地方性法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_75f964af02f9_39 (e : Evidence) :
    favorable (review check_75f964af02f9_39 e) ↔ supported check_75f964af02f9_39 e :=
  review_iff check_75f964af02f9_39 e
example : tests check_75f964af02f9_39 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《嘉兴市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905dfe16f35b58
原文节选
第五十八条（节选）　国家机关、社会团体、企业事业组织以及公民发现地方性法规的内容与宪法、法律、行政法规和浙江省人民代表大会及其常务委员会制定的地方性法规相抵触，或者与本市其他地方性法规不协调，或者不适应新的形势要求的，可以向市人民代表大会常务委员会提出修改和废止的意见、建议。
条件授权分支核对
-/
def check_75f964af02f9_58 : Rule := ⟨"国家机关、社会团体、企业事业组织以及公民发现地方性法规的内容与宪法、法律、行政法规和浙江省人民代表大会及其常务委员会制定的地方性法规相抵触，或者与本市其他地方性法规不协调，或者不适应新的形势要求的", .caseFact, "", .permission, "向市人民代表大会常务委员会提出修改和废止的意见、建议"⟩
theorem rule_75f964af02f9_58 (e : Evidence) :
    favorable (review check_75f964af02f9_58 e) ↔ supported check_75f964af02f9_58 e :=
  review_iff check_75f964af02f9_58 e
example : tests check_75f964af02f9_58 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
